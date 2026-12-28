package org.allbinary.game.scene3d;

import org.junit.Assert;
import org.junit.Test;

public final class GDPartialRecastNavigationTest {
    @Test
    public void sceneGridDetoursThroughOnlyOpenCells() {
        final String cells = "000000" + "001100" + "001100" + "001100";
        final GDPartialRecastNavigation navigation = GDPartialRecastNavigation.fromGrid(cells, 6, 4, 10);
        final float[] path = navigation.findPath(6, 26, 53, 35);
        Assert.assertTrue(path.length >= 15);
        Assert.assertEquals(6, path[0], 0);
        Assert.assertEquals(26, path[1], 0);
        Assert.assertEquals(53, path[path.length - 3], 0);
        Assert.assertEquals(35, path[path.length - 2], 0);
        boolean reachedGap = false;
        for (int i = 0; i < path.length; i += 3) {
            final int row = (int) (path[i + 1] / 10);
            final int column = (int) (path[i] / 10);
            if (row == 0) { reachedGap = true; }
            Assert.assertEquals('0', cells.charAt(6 * row + column));
            Assert.assertEquals(0, path[i + 2], 0);
        }
        Assert.assertTrue(reachedGap);
    }

    @Test
    public void blockedCornersAndOutsideDestinationsStayUnreachable() {
        final GDPartialRecastNavigation navigation = GDPartialRecastNavigation.fromGrid("0110", 2, 2, 4);
        Assert.assertEquals(0, navigation.findPath(2, 2, 6, 6).length);
        Assert.assertEquals(0, navigation.findPath(2, 2, 2, 6).length);
        Assert.assertEquals(0, navigation.findPath(2, 2, 8, 6).length);
        Assert.assertArrayEquals(new float[]{2, 2, 0}, navigation.findPath(2, 2, 2, 2), 0);
    }
}
