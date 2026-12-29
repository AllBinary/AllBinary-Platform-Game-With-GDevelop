package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import junit.framework.TestCase;
import org.allbinary.game.layer.GDButtonEffect;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;
import org.allbinary.graphics.PointFactory;
import org.allbinary.util.BasicArrayList;

public final class GDBitmapButtonTest extends TestCase {
    private static final class Atlas extends Image {
        @Override
        public int getWidth() { return 5; }

        @Override
        public int getHeight() { return 3; }

        @Override
        public void getRGB(final int[] pixels, final int offset, final int stride, final int x, final int y,
                final int width, final int height) {
            pixels[offset + stride + 1] = 0xffffffff;
            pixels[offset + stride + 4] = 0xff0000ff;
        }
    }

    private static final class Capture extends Graphics {
        int draws;
        int lastColor;

        @Override
        public void drawRGB(final int[] data, final int offset, final int stride, final int x, final int y,
                final int width, final int height, final boolean blend) {
            TestCase.assertEquals(10, width);
            TestCase.assertEquals(10, height);
            this.lastColor = data[offset];
            this.draws++;
        }
    }

    public void testEffectsUseGlyphAndNotWholeAtlas() throws Exception {
        final GDInstructionPickingTest fixture = new GDInstructionPickingTest();
        final GDGameLayer label = fixture.layer(0);
        label.setVisible(true);
        GDWorldImage.install(new GDWorldImage.Source() {
            @Override
            public Image load(final String resource) {
                return new Atlas();
            }
        });
        try {
            label.initBitmapText("atlas.png", "1,65,1,1,1,1,0,0,1", 10, 100, 0xffffff, "65");
            label.setTextGeometry(392, 83);
        } finally {
            GDWorldImage.install(new GDWorldImage.Source());
        }
        final Capture draw = new Capture();
        fixture.scene.instructions.updateButton(label, "ButtonStates::ButtonObjectEffects", "atlas.png",
                "", "Effect", "", "", "", 0, 0, 2, "255;0;0", 4, 4);
        assertSame(GDButtonEffect.EMPTY, label.buttonEffect);
        assertEquals(10, label.gdObject.width);
        assertEquals(10, label.gdObject.height);
        final PointFactory points = PointFactory.getInstance();
        final GDInstructionState state = fixture.scene.instructions;
        state.startTouch(1, points.createXY(80, 4));
        state.moveTouch(1, points.createXY(80, 4), true);
        assertFalse(state.clicked(label));
        state.startTouch(2, points.createXY(4, 4));
        state.moveTouch(2, points.createXY(4, 4), true);
        assertTrue(state.clicked(label));
        state.finishFrame();
        label.bitmapText.paint(draw, 0, 0);
        assertTrue(draw.draws > 1);
        assertEquals(0xffffffff, draw.lastColor);
        draw.draws = 0;
        fixture.scene.instructions.updateButton(label, "ButtonStates::ButtonObjectEffects", "atlas.png",
                "", "Effect", "", "", "", 0, 0, 2, "255;0;0", 40, 40);
        label.bitmapText.paint(draw, 0, 0);
        assertEquals(1, draw.draws);
    }

    public void testLevelUpCanIncreaseMeterRange() throws Exception {
        final GDInstructionPickingTest fixture = new GDInstructionPickingTest();
        final GDGameLayer bar = fixture.layer(0);
        bar.control().meter(768, 28, 10, 0);
        final GDGlobals game = new GDGlobals();
        fixture.scene.instructions.variables.set(fixture.scene, "Stats.MaxEXP", 15);
        fixture.scene.instructions.variables.set(fixture.scene, "Stats.CurrentEXP", 12);
        new GDInstruction(fixture.scene, game, new BasicArrayList[0],
                "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue", false,
                new String[]{"Target", "=", "Stats.MaxEXP", ""}).execute();
        new GDInstruction(fixture.scene, game, new BasicArrayList[0],
                "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue", false,
                new String[]{"Target", "=", "Stats.CurrentEXP", ""}).execute();
        assertEquals(15.0, bar.control().maximum(), 0.0001);
        assertEquals(12.0, bar.control().value(), 0.0001);
    }
}
