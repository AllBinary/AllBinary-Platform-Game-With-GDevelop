package org.allbinary.game.scene3d;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import jolt.math.FVec3;
import jolt.math.Quat;
import jolt.physics.collision.shape.CapsuleShape;
import jolt.physics.collision.shape.MeshShape;
import jolt.physics.collision.shape.TriangleShape;
import org.allbinary.game.scene3d.GDJoglScene.Piece;
import org.junit.Assert;
import org.junit.Assume;
import org.junit.Test;

/** Opt in only when the generated JOGL library contains the Babyfoot project. No window or GL context is opened. */
public final class GDJoltBabyfootIntegrationTest {
    @Test
    public void generatedPlaySceneUsesJoltForKickoffAndGoalContact() throws Exception {
        Assume.assumeTrue(Boolean.getBoolean("gd.test.generatedBabyfoot"));
        final Class<?> generated = Class.forName("org.allbinary.game.scene3d.GDScene3DProject");
        final GDJoglScene initial = GDJoglScene.class.cast(generated.getConstructor().newInstance());
        final GDJoglScene scene = initial.nextScene(1);
        final Field provider = GDJoglScene.class.getDeclaredField("rigidBodies");
        provider.setAccessible(true);
        Assert.assertTrue(provider.get(scene) instanceof GDJoltSceneBodies);
        for (final Piece piece : scene.pieces) {
            if (piece.model && !scene.meshes.containsKey(piece.asset)) {
                scene.meshes.put(piece.asset,new GDGlbMesh(piece.asset));
            }
        }
        final Method prepare = GDJoglScene.class.getDeclaredMethod("prepareScene");
        prepare.setAccessible(true);
        prepare.invoke(scene);
        final Piece ball = scene.first("Ball");
        final Piece keeper = scene.first("Player1");
        final Piece goal = scene.first("Goal");
        final GDJoltShape capsule = GDJoltShape.fromScene(keeper,scene.spheres);
        final GDJoltShape mesh = GDJoltShape.fromScene(goal,scene.spheres);
        Assert.assertTrue(capsule.shape instanceof CapsuleShape);
        Assert.assertTrue(mesh.shape instanceof MeshShape);
        final MeshShape goalShape = (MeshShape) mesh.shape;
        Assert.assertTrue(goalShape.getTriangleCount() > 0);
        final Method motion = GDJoglScene.class.getDeclaredMethod("motion",double.class);
        motion.setAccessible(true);
        final double dt = 1.0 / 60.0;
        final double startY = ball.y;
        for (int index = 0; index < 255; index++) {
            scene.selection.clear();
            scene.elapsed += dt;
            motion.invoke(scene,dt);
            scene.events.update();
            scene.frame(dt);
        }
        System.out.println("Babyfoot kickoff y=" + startY + " to " + ball.y + " z=" + ball.z
                + " goal triangles=" + goalShape.getTriangleCount());
        Assert.assertTrue(ball.y < startY - 5);
        Assert.assertTrue(ball.z > 0);
        // Place the ball against the keeper to check contact selection without depending on the random kick angle.
        ball.x = keeper.centerX();
        ball.y = keeper.centerY() - keeper.width / 2;
        ball.z = keeper.centerZ();
        ball.vx = 0;
        ball.vy = 100;
        ball.falling = 0;
        motion.invoke(scene,dt);
        Assert.assertTrue(scene.spheres.collision("Ball","Player1"));
        Assert.assertTrue(scene.sphereStrikes() > 0);

        // Probe an actual goal face, independent of the kick direction and the asset dimensions.
        float largest = 0;
        FVec3 contact = FVec3.zero();
        for (int index = 0; index < goalShape.getTriangleCount(); index++) {
            final TriangleShape face = goalShape.getTriangle(index);
            final FVec3 a = face.getV1();
            final FVec3 b = face.getV2();
            final FVec3 c = face.getV3();
            final FVec3 normal = b.sub(a).cross(c.sub(a));
            if (normal.lengthSq() > largest) {
                largest = normal.lengthSq();
                contact = a.add(b).add(c).mul(1f / 3f).add(normal.normalized().mul(0.1f));
            }
        }
        Assert.assertTrue(largest > 0);
        final Quat pose = GDJoltShape.rotation(goal);
        final FVec3 world = mesh.position(goal,pose).add(pose.rotate(contact));
        ball.x += world.getX() * ball.worldScale - ball.centerX();
        ball.y += -world.getZ() * ball.worldScale - ball.centerY();
        ball.z += world.getY() * ball.worldScale - ball.centerZ();
        ball.vx = 0;
        ball.vy = 0;
        ball.falling = 0;
        scene.selection.clear();
        motion.invoke(scene,dt);
        Assert.assertTrue(scene.spheres.collision("Ball","Goal"));
    }
}
