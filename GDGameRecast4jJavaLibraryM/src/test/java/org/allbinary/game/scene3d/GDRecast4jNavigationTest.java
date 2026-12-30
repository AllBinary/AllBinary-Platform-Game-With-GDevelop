package org.allbinary.game.scene3d;

import org.junit.Assert;
import org.junit.Test;

public final class GDRecast4jNavigationTest {
    @Test
    public void recastDetourRoutesAroundMissingFloor() {
        final GDRecast4jNavigation navigation = GDRecast4jNavigation.fromGrid(
                "0000000" + "0001000" + "0001000" + "0001000" + "0000000", 7, 5, 10);
        final float[] route = navigation.findPath(15, 25, 55, 25);
        Assert.assertTrue(route.length >= 12);
        Assert.assertEquals(15, route[0], 0.001f);
        Assert.assertEquals(25, route[1], 0.001f);
        Assert.assertEquals(55, route[route.length - 3], 0.001f);
        Assert.assertEquals(25, route[route.length - 2], 0.001f);
        boolean detour = false;
        for (int i = 1; i < route.length; i += 3) {
            if (route[i] <= 10 || route[i] >= 40) { detour = true; }
            Assert.assertEquals(0, route[i + 1], 0.001f);
        }
        Assert.assertTrue(detour);
        Assert.assertEquals(0, navigation.findPath(15, 25, 35, 25).length);
    }

    @Test
    public void disconnectedIslandsDoNotReturnPartialPaths() {
        final GDRecast4jNavigation navigation = GDRecast4jNavigation.fromGrid(
                "00100" + "00100" + "00100", 5, 3, 10);
        Assert.assertEquals(0, navigation.findPath(5, 15, 45, 15).length);
        Assert.assertEquals(0, navigation.findPath(5, 15, -50, 15).length);
    }

    @Test
    public void flatElevatedFloorPreservesXYZAndWinding() {
        final float[] vertices = {0, 0, 17, 60, 0, 17, 60, 32, 17, 0, 32, 17};
        final int[] triangles = {0, 1, 2, 0, 2, 3};
        final GDRecast4jNavigation navigation = GDRecast4jNavigation.fromTriangles(
                vertices, triangles, 1, 0.25f, 4, 1, 1, 40);
        Assert.assertArrayEquals(new float[]{6, 9, 17, 53, 22, 17},
                navigation.findPath3D(6, 9, 17, 53, 22, 17), 0.001f);
        Assert.assertEquals(0, navigation.findPath3D(6, 9, 0, 53, 22, 17).length);
    }
}
