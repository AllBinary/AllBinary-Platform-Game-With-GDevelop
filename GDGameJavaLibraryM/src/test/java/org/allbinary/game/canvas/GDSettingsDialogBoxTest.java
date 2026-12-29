package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import junit.framework.TestCase;

public final class GDSettingsDialogBoxTest extends TestCase {
    private static final class PanelGraphics extends Graphics {
        private final int[][] pixels = new int[32][40];
        private int foreground;

        @Override
        public void setColor(final int color) {
            this.foreground = color;
        }

        @Override
        public void fillRect(final int x, final int y, final int width, final int height) {
            for (int row = y; row < y + height; row++) {
                for (int column = x; column < x + width; column++) {
                    this.pixels[row][column] = this.foreground;
                }
            }
        }
    }

    public void testPanelAndInnerCardRetainTheirColors() {
        final PanelGraphics graphics = new PanelGraphics();
        GDSettingsDialog.box(graphics, 0, 0, 40, 32, 0x141a30);
        GDSettingsDialog.box(graphics, 4, 4, 32, 24, 0x394575);
        for (int y = 0; y < 32; y++) {
            assertEquals(y < 4 || y >= 28 ? 0xff141a30 : 0xff394575, graphics.pixels[y][20]);
        }
        assertEquals(0, graphics.pixels[0][0]);
        assertEquals(0xff141a30, graphics.pixels[4][4]);
        assertEquals(0xff394575, graphics.pixels[16][4]);
        assertEquals(0xff141a30, graphics.pixels[16][36]);
    }
}
