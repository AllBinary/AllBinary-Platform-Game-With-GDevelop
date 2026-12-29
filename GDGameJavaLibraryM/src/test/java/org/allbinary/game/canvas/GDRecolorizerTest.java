package org.allbinary.game.canvas;

import junit.framework.TestCase;
import org.allbinary.util.BasicArrayList;

public final class GDRecolorizerTest extends TestCase {
    public void testCompositionPalettePreservesAlphaAndOtherHues() {
        final int[] pixels = {0x80aabd30, 0xffae703e, 0xff0000ff, 0x00aabd30};
        GDRecolorizer.apply(pixels, new GDRecolorizer.Rule[]{
            new GDRecolorizer.Rule(0xaabd30, 0x1b9bd6, 18, 100, 100),
            new GDRecolorizer.Rule(0xae703e, 0xe1e4c5, 25, 100, 100)
        });
        TestCase.assertEquals(0x801b9bd6, pixels[0]);
        TestCase.assertEquals(0xffe1e4c5, pixels[1]);
        TestCase.assertEquals(0xff0000ff, pixels[2]);
        TestCase.assertEquals(0x00aabd30, pixels[3]);
    }

    public void testRulesAlwaysMatchOriginalPixelsAndLastMatchWins() {
        final int[] pixels = {0xffff0000, 0xff00ff00, 0xffff0011};
        GDRecolorizer.apply(pixels, new GDRecolorizer.Rule[]{
            new GDRecolorizer.Rule(0xff0000, 0x00ff00, 8, 100, 100),
            new GDRecolorizer.Rule(0x00ff00, 0x0000ff, 8, 100, 100),
            new GDRecolorizer.Rule(0xff0000, 0xffff00, 1, 100, 100)
        });
        TestCase.assertEquals(0xffffff00, pixels[0]);
        TestCase.assertEquals(0xff0000ff, pixels[1]);
        TestCase.assertEquals(0xff11ff00, pixels[2]);
    }

    public void testWhiteAndLightnessScope() {
        final int[] pixels = {0xffffffff, 0xff222222};
        GDRecolorizer.apply(pixels, new GDRecolorizer.Rule[]{
            new GDRecolorizer.Rule(0xffffff, 0xff00ff, 180, 100, 20)
        });
        TestCase.assertEquals(0xffff00ff, pixels[0]);
        TestCase.assertEquals(0xff222222, pixels[1]);
    }

    public void testSliderInputConversions() throws Exception {
        final GDInstruction operand = new GDInstruction(new GDSceneGlobals(), new GDGlobals(), new BasicArrayList[0],
                "ColorConversion", false, new String[0]);
        TestCase.assertEquals(120.0, operand.number("ColorConversion::Hue(\"0;255;0\")"), 0.0001);
        TestCase.assertEquals(100.0, operand.number("ColorConversion::this.gdUtil.Saturation(\"#00ff00\")"), 0.0001);
        TestCase.assertEquals(50.0, operand.number("ColorConversion::Lightness(\"0;255;0\")"), 0.0001);
    }
}
