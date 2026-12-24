package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;

/** Text properties used by BBText and label-effect events. */
public final class GDRichText {
    public static class Renderer {
        public boolean paint(final GDRichText style, final Graphics graphics, final GDGameLayer layer,
                final int x, final int y) { return false; }
    }

    public static final GDRichText NONE = new GDRichText();
    private static Renderer renderer = new Renderer();

    public static void install(final Renderer renderer) {
        GDRichText.renderer = renderer;
    }

    public boolean markup;
    public String family = "Arial";
    public String align = "left";
    public int size = 24;
    public int wrap;
    public int color = 0xffffff;
    public int outline;
    public int outlineWidth;
    public boolean shadow;
    public int shadowColor;
    public int distance;
    public double direction;
    public int drawnLines;
    public int drawnStyles;

    public void configure(final String font, final String alignment, final int fontSize,
            final int color, final int width) {
        this.markup = true;
        this.family = font;
        this.align = alignment;
        this.size = fontSize;
        this.color = color;
        this.wrap = width;
    }

    public static int rgb(final String value) {
        if (value.startsWith("#")) { return Integer.parseInt(value.substring(1),16); }
        final int first = value.indexOf(';');
        final int last = value.lastIndexOf(';');
        if (first <= 0 || first == last) { throw new IllegalArgumentException(value); }
        return (Integer.parseInt(value.substring(0,first)) << 16)
                | (Integer.parseInt(value.substring(first+1,last)) << 8)
                | Integer.parseInt(value.substring(last+1));
    }

    public boolean paint(final Graphics graphics, final GDGameLayer layer, final int x, final int y) {
        return GDRichText.renderer.paint(this,graphics,layer,x,y);
    }
}