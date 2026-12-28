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
        if (Boolean.getBoolean("gd.test.wallSlide")) {
            this.wallSlide(scene,motion,dt);
        }
        for (int i = 0; i < 90; i++) {
            for (final Piece p : scene.pieces) {
                for (final GDSceneCar3D car : p.carControllers) { car.simulate(true,1); }
            }
            scene.elapsed += dt;
            motion.invoke(scene,dt);
        }
        this.probe(scene);
    }

    private void wallSlide(final GDJoglScene scene, final Method motion, final double dt) throws Exception {
        final Piece player=scene.first("Player");
        final Piece wall=scene.first("Wall");
        final GDSceneCharacter3D<Piece> controller=scene.controller(player);
        Assert.assertEquals(player.z+200,scene.cameraZ,0.001);
        player.x+=wall.centerX()-player.centerX();
        player.y+=wall.centerY()+wall.height/2+player.height/2+2-player.centerY();
        player.z+=wall.centerZ()-player.centerZ();
        player.angle=0;
        motion.invoke(scene,dt);
        final Field input=GDJoglScene.class.getDeclaredField("keys");
        input.setAccessible(true);
        final Object keys=input.get(scene);
        final Method press=keys.getClass().getMethod("add",Object.class);
        press.invoke(keys,"LShift");
        press.invoke(keys,"Space");
        final double fov=scene.fov;
        scene.frame(dt);
        Assert.assertEquals(1,player.variables.get("IsWallSlidingLeft"),0);
        Assert.assertEquals(1240,controller.forwardMax,0);
        Assert.assertEquals(200,controller.fallLimit,0);
        Assert.assertEquals(fov+0.05*(100-fov),scene.fov,0.0001);
        final double before=player.z;
        motion.invoke(scene,dt);
        Assert.assertTrue(player.z>before);
        keys.getClass().getMethod("clear").invoke(keys);
        System.out.println("Wall slide ray hits="+scene.rayHits+" speed="+controller.forwardMax+" fall limit="+controller.fallLimit
                +" wall jump rise="+(player.z-before)+" fov="+scene.fov);
        final Piece pad=scene.first("JumpPad");
        player.x+=pad.centerX()-player.centerX();
        player.y+=pad.centerY()-player.centerY();
        player.z=pad.z+pad.depth;
        controller.reset();
        motion.invoke(scene,dt);
        Assert.assertTrue(scene.spheres.collision("Player","JumpPad"));
        scene.frame(dt);
        Assert.assertEquals(1700,controller.jumpSpeed,0);
        final double start=player.z;
        motion.invoke(scene,dt);
        Assert.assertTrue(player.z>start);
        System.out.println("JumpPad speed="+controller.jumpSpeed+" rise="+(player.z-start));
    }

    public void probe(final GDJoglScene scene) throws Exception {
        final Method motion = GDJoglScene.class.getDeclaredMethod("motion",double.class);
        motion.setAccessible(true);
        final double dt = 1.0 / 60;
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
            if (!actor.carControllers.isEmpty()) {
                for (final Piece obstacle : scene.pieces) {
                    if (actor == obstacle || !obstacle.collider || !obstacle.pushable
                            || !(obstacle.controllerShape instanceof GDJoltShape)
                            || (actor.layers & obstacle.masks) == 0 || (obstacle.layers & actor.masks) == 0) { continue; }
                    obstacle.x += actor.centerX() - obstacle.centerX();
                    obstacle.y += actor.centerY() - obstacle.centerY();
                    obstacle.z += actor.centerZ() - obstacle.centerZ();
                    obstacle.vx = 0;
                    obstacle.vy = 0;
                    final int queries = shape.controllerQueries;
                    final int contacts = scene.contacts;
                    for (int step = 0; step < 6 && scene.contacts == contacts; step++) {
                        for (final GDSceneCar3D car : actor.carControllers) { car.simulate(true,1); }
                        motion.invoke(scene,dt);
                    }
                    System.out.println("Vehicle " + actor.name + " against " + obstacle.name + " queries="
                            + shape.controllerQueries + " contacts=" + scene.contacts + " speed=" + Math.hypot(obstacle.vx,obstacle.vy));
                    Assert.assertTrue(shape.controllerQueries > queries);
                    Assert.assertTrue(scene.contacts > contacts);
                    Assert.assertTrue(Math.hypot(obstacle.vx,obstacle.vy) > 0);
                    return;
                }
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
            Assert.fail("No eligible contact target for " + actor.name);
        }
        Assert.fail("No active controller in this layout");
    }
}
