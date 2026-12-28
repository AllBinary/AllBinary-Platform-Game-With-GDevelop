package org.allbinary.game.scene3d;

import java.util.ArrayList;
import java.util.ServiceLoader;
import org.junit.Assert;
import org.junit.Test;

public final class GDRecast4jSceneNavigationTest {
    private static GDRecast4jSceneNavigation service() {
        for (final GDSceneGridPath.Navigation solver : ServiceLoader.load(GDSceneGridPath.Navigation.class)) {
            if ("Recast4j".equals(solver.library())) { return (GDRecast4jSceneNavigation) solver; }
        }
        throw new AssertionError("Missing Recast4j service registration");
    }

    private static GDSceneBody box(final String name, final int left, final int top, final int z,
            final int width, final int height, final int depth, final boolean obstacle) {
        final GDSceneBody shape = new GDSceneBody(name, false, 0);
        shape.move(left, top);
        shape.resize(width, height);
        shape.z = z;
        shape.depth = depth;
        shape.navSurface = true;
        shape.navObstacleOnly = obstacle;
        return shape;
    }

    @Test
    public void obstacleChangesInvalidateSharedMeshAndPreserveMovement() {
        final GDRecast4jSceneNavigation solver = GDRecast4jSceneNavigationTest.service();
        final ArrayList<GDSceneBody> pieces = new ArrayList<>();
        pieces.add(GDRecast4jSceneNavigationTest.box("Ground", 0, 0, -1, 400, 240, 1, false));
        final GDSceneBody wall = GDRecast4jSceneNavigationTest.box("Wall", 180, 45, 0, 40, 150, 60, true);
        pieces.add(wall);
        final GDSceneBody actor = new GDSceneBody("Actor", true, 0);
        actor.move(50, 120);
        pieces.add(actor);
        final int[] successes = new int[1];
        final GDSceneGridPath path = new GDSceneGridPath(pieces, actor, (x, y) -> 0, () -> false, () -> successes[0]++);
        path.provider(solver);
        path.configure(4, 4, 200, 80, 90, true, true);
        path.meshSettings(1, 3);
        path.surface(45, 5, 30);
        path.destination(350, 120, 0);
        Assert.assertTrue(path.found);
        Assert.assertEquals(1, successes[0]);
        double detour = 0;
        for (int i = 0; i < 400 && !path.arrived(); i++) {
            path.move(1.0 / 60);
            Assert.assertFalse(actor.x > 180 && actor.x < 220 && actor.y > 45 && actor.y < 195);
            detour = Math.max(detour, Math.abs(actor.y - 120));
        }
        Assert.assertTrue(path.arrived());
        Assert.assertTrue(detour >= 75);
        Assert.assertEquals(350, actor.x, 0.001);
        path.destination(50, 120, 0);
        Assert.assertEquals(1, solver.getBuildCount());
        Assert.assertTrue(path.found);
        wall.move(180, 0);
        wall.resize(40, 240);
        path.destination(50, 120, 0);
        Assert.assertFalse(path.found);
        Assert.assertEquals(2, solver.getBuildCount());
        Assert.assertEquals(2, successes[0]);
        path.destination(2000, 2000, 0);
        Assert.assertFalse(path.found);
    }

    @Test
    public void furnitureCentersProjectToReachableFloorAndTerrainHeightFollowsTheSurface() {
        final GDRecast4jSceneNavigation solver = GDRecast4jSceneNavigationTest.service();
        final ArrayList<GDSceneBody> pieces = new ArrayList<>();
        pieces.add(GDRecast4jSceneNavigationTest.box("Ground", 0, 0, -1, 400, 240, 1, false));
        pieces.add(GDRecast4jSceneNavigationTest.box("Fridge", 235, 80, 0, 80, 80, 120, true));
        final GDSceneBody actor = new GDSceneBody("Actor", true, 0);
        actor.move(50, 120);
        final GDSceneGridPath path = new GDSceneGridPath(pieces, actor, (x, y) -> 0.25, () -> true, () -> { });
        path.provider(solver);
        path.configure(5, 5, 500, 150, 180, true, false);
        path.surface(45, 5, 30);
        path.meshSettings(1, 5);
        path.destination(275, 120, 0);
        Assert.assertTrue(path.found);
        for (int i = 0; i < 400 && !path.arrived(); i++) {
            path.move(1.0 / 60);
            Assert.assertEquals(0.25, actor.z, 0.001);
        }
        Assert.assertTrue(path.arrived());
        Assert.assertTrue(Math.hypot(actor.x - 275, actor.y - 120) <= 100);
        Assert.assertFalse(actor.x > 235 && actor.x < 315 && actor.y > 80 && actor.y < 160);
    }

    @Test
    public void regularGridRequestsDoNotBuildANavMesh() {
        final GDRecast4jSceneNavigation solver = GDRecast4jSceneNavigationTest.service();
        final ArrayList<GDSceneBody> pieces = new ArrayList<>();
        final GDSceneBody actor = new GDSceneBody("Actor", true, 0);
        final GDSceneGridPath grid = new GDSceneGridPath(pieces, actor, (x, y) -> 0, () -> false, () -> { });
        grid.provider(solver);
        grid.configure(10, 10, 300, 100, 90, true, false);
        grid.destination(45, 35);
        Assert.assertTrue(grid.found);
        Assert.assertEquals(0, solver.getBuildCount());
    }
}
