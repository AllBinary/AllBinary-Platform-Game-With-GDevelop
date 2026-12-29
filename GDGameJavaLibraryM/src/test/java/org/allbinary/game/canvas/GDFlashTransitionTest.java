package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import junit.framework.TestCase;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

public final class GDFlashTransitionTest extends TestCase {
    private final GDInstructionPickingTest fixture = new GDInstructionPickingTest();
    private final GDInstructionState clock = this.fixture.scene.instructions;
    private final GDGlobals game = new GDGlobals();

    private static final class Capture extends Graphics {
        int diameter;
        int width;
        int height;
        int color;
        int rows;

        @Override
        public int getClipX() { return 0; }

        @Override
        public int getClipY() { return 0; }

        @Override
        public int getClipWidth() { return 80; }

        @Override
        public int getClipHeight() { return 60; }

        @Override
        public void setColor(final int color) { this.color = color; }

        @Override
        public int getColor() { return this.color; }

        @Override
        public void fillArc(final int x, final int y, final int width, final int height, final int start, final int arc) {
            TestCase.assertEquals(40, x + width / 2);
            TestCase.assertEquals(30, y + height / 2);
            TestCase.assertEquals(360, arc);
            this.diameter = width;
        }

        @Override
        public void fillRect(final int x, final int y, final int width, final int height) {
            this.width = width;
            this.height = height;
        }

        @Override
        public void drawRGB(final int[] pixels, final int offset, final int stride, final int x, final int y,
                final int width, final int height, final boolean alpha) {
            this.color = pixels[offset];
            this.rows++;
        }
    }

    private GDInstruction paint(final String direction) {
        return new GDInstruction(this.fixture.scene, this.game, new BasicArrayList[0],
                "FlashTransitionPainter::FlashTransitionPainter::PaintEffect", false,
                new String[]{"Target", "FlashTransitionPainter", "\"0;0;0\"", "1", "\"Circular\"", direction, "", ""});
    }

    public void testForwardTransitionAndReverseOnGlobalPainter() throws Exception {
        final GDGameLayer painter = this.fixture.layer(1056);
        this.fixture.scene.TargetGDGameLayerList.clear();
        final BasicArrayList globals = new BasicArrayListD();
        globals.add(painter);
        this.clock.variables.set(this.game, "TargetGDGameLayerList", globals);
        final GDInstruction done = new GDInstruction(this.fixture.scene, this.game, new BasicArrayList[0],
                "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd", false,
                new String[]{"Target", "FlashTransitionPainter", ""});
        assertFalse(done.execute());
        assertTrue(this.paint("\"Forward\"").execute());
        assertFalse(done.execute());
        this.clock.beginFrame(500);
        assertFalse(this.paint("\"Forward\"").execute());
        final Capture capture = new Capture();
        painter.transition[0].paint(capture);
        assertEquals(52, capture.diameter);
        this.clock.beginFrame(499);
        assertFalse(done.execute());
        this.clock.beginFrame(1);
        assertTrue(done.execute());
        painter.transition[0].paint(capture);
        assertEquals(80, capture.width);
        assertEquals(60, capture.height);
        assertTrue(this.paint("\"Backward\"").execute());
        assertFalse(done.execute());
        assertEquals(1, painter.transition[0].progress(), 0.001);
        this.clock.beginFrame(1000);
        assertTrue(done.execute());
        assertEquals(0, painter.transition[0].progress(), 0.001);
    }

    public void testFlashUsesSceneTimeAndOpacity() {
        final GDFlashTransition flash = new GDFlashTransition(this.clock, 0x123456, 1, "Flash", "Both", 128);
        this.clock.timeScale = 0.5;
        this.clock.beginFrame(500);
        final Capture capture = new Capture();
        flash.paint(capture);
        assertEquals(60, capture.rows);
        assertEquals(0x40123456, capture.color);
        this.clock.timeScale = 0;
        this.clock.beginFrame(1000);
        assertEquals(0.5, flash.progress(), 0.001);
        this.clock.timeScale = 1;
        this.clock.beginFrame(750);
        assertTrue(flash.ended());
        assertEquals(0, flash.progress(), 0.001);
    }
}
