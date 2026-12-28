package org.allbinary.game.scene3d;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import org.allbinary.game.scene3d.GDJoglScene.Piece;
import org.junit.Assert;
import org.junit.Assume;
import org.junit.Test;

/** Run a generated controller scene without creating an OpenGL context. */
public final class GDJoltControllerIntegrationTest {
    @Test
    public void generatedControllerUsesAuthoredContacts() throws Exception {
        Assume.assumeTrue(Boolean.getBoolean("gd.test.generatedController"));
        final Class<?> generated = Class.forName("org.allbinary.game.scene3d.GDScene3DProject");
        final GDJoglScene scene = GDJoglScene.class.cast(generated.getConstructor().newInstance());
        for (final Piece p : scene.pieces) {
            if (p.model && !scene.meshes.containsKey(p.asset)) {
                scene.meshes.put(p.asset,new GDGlbMesh(p.asset));
            }
        }
        final Method prepare = GDJoglScene.class.getDeclaredMethod("prepareScene");
        prepare.setAccessible(true);
        prepare.invoke(scene);
        final Method motion = GDJoglScene.class.getDeclaredMethod("motion",double.class);
        motion.setAccessible(true);
        final double dt = 1.0 / 60;
        // Probe the interior of a heightfield cell when an authored spawn lies on a grid line.
        if (!scene.terrains.isEmpty() || !scene.fields.empty()) {
            for (final Piece p : scene.pieces) {
                if (p.characterBody || !p.carControllers.isEmpty()) {
                    p.x += 0.25;
                    p.y += 0.25;
                }
            }
        }
        for (int i = 0; i < 90; i++) {
            for (final Piece p : scene.pieces) {
                for (final GDSceneCar3D car : p.carControllers) { car.simulate(true,1); }
            }
            scene.elapsed += dt;
            motion.invoke(scene,dt);
        }
        for (final Piece actor : scene.pieces) {
            if (!actor.characterBody && actor.carControllers.isEmpty()) { continue; }
            Assert.assertTrue(actor.controllerShape instanceof GDJoltShape);
            Assert.assertTrue(Double.isFinite(actor.x + actor.y + actor.z));
            final GDJoltShape shape = (GDJoltShape) actor.controllerShape;
            for (final Piece wall : scene.pieces) {
                if (actor == wall || !wall.collider || wall.pushable || wall.rotationY != 0
                        || !(wall.controllerShape instanceof GDJoltShape) || wall.depth < actor.depth
                        || (actor.layers & wall.masks) == 0 || (wall.layers & actor.masks) == 0) { continue; }
                actor.x += wall.centerX() - actor.centerX();
                actor.y += wall.centerY() - actor.centerY();
                actor.z += wall.centerZ() - actor.centerZ();
                final int queries = shape.controllerQueries;
                final int contacts = scene.contacts;
                motion.invoke(scene,dt);
                System.out.println("Controller " + actor.name + " against " + wall.name
                        + " queries=" + shape.controllerQueries + " contacts=" + scene.contacts);
                Assert.assertTrue(shape.controllerQueries > queries);
                Assert.assertTrue(scene.contacts > contacts);
                return;
            }
            if (shape.controllerQueries == 0) {
                final GDJoltBodies.Terrain terrain = (GDJoltBodies.Terrain) scene.spheres.terrain;
                boolean grounded = false;
                for (final GDSceneCharacter3D<Piece> controller : scene.controllers) {
                    if (controller.actor == actor) { grounded = controller.grounded(); }
                }
                for (final GDSceneCar3D car : actor.carControllers) {
                    final Field support = GDSceneCar3D.class.getDeclaredField("grounded");
                    support.setAccessible(true);
                    grounded |= support.getBoolean(car);
                }
                System.out.println("Terrain " + actor.name + " projections=" + terrain.projections + " grounded=" + grounded);
                Assert.assertTrue("No Jolt heightfield queries in 90 frames",terrain.projections > 0);
                Assert.assertTrue("No controller ground contact",grounded);
                return;
            }
            System.out.println("Controller " + actor.name + " queries=" + shape.controllerQueries);
            return;
        }
        Assert.fail("No active controller in this layout");
    }
}
