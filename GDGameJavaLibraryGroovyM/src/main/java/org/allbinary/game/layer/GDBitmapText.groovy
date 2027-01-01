/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.HashMap;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

/** Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. */
@groovy.transform.CompileStatic
public final class GDBitmapText {
    public static final GDBitmapText EMPTY = new GDBitmapText();

    private final HashMap<Integer, int[]> glyphs = new HashMap<>();

    private int lineHeight;

    private int wrap;

    private int atlasWidth;

    private double scale;

    private int[] atlas = new int[0];

    private int[] pixels = new int[0];

    private int[] mask = new int[0];

    private int width;

    private int height;

    private int tint;

    private String text = '';

    private boolean recolor = true;

    private String outlined = '';

    private int buttonThickness;

    private int buttonColor;

    private int[] buttonPixels = new int[0];

    public void buttonOutline(final int thickness, final String color) {
        if (this === GDBitmapText.EMPTY) {
            return;
        }
        final int edge = thickness > 0 && !color.isEmpty() ? GDRichText.rgb(color) : 0;
        if (this.buttonThickness == thickness && this.buttonColor == edge) {
            return;
        }
        this.@buttonThickness = thickness;
        this.@buttonColor = edge;
        this.@recolor = true;
    }

    private GDBitmapText() {
    }

    public GDBitmapText(final String asset, final String metrics, final double scale, final int wrap, final int tint, final String initial) throws Exception {
        final Image image = GDWorldImage.load(asset);
        this.@atlasWidth = image.getWidth();
        this.@atlas = new int[this.atlasWidth * image.getHeight()];
        image.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image.getHeight());
        this.@scale = scale;
        this.@wrap = wrap;
        this.@tint = tint;
        final String[] fields = metrics.split(',');
        this.@lineHeight = Integer.parseInt(fields[0]);
        for (int i = 1; i + 7 < fields.length; i += 8) {
            final int[] glyph = new int[7];
            for (int k = 0; k < 7; k++) {
                glyph[k] = Integer.parseInt(fields[i + k + 1]);
            }
            this.glyphs.put(Integer.parseInt(fields[i]), glyph);
        }
        final StringBuilder value = new StringBuilder();
        if (!initial.isEmpty()) {
            for (final String code : initial.split(',')) {
                value.append(((char) Integer.parseInt(code)));
            }
        }
        this.setText(value.toString());
    }

    public String text() {
        return this.text;
    }

    public int tint() {
        return this.tint;
    }

    public int width() {
        return this.width;
    }

    public int height() {
        return this.height;
    }

    public void setTint(final int color) {
        if (this !== GDBitmapText.EMPTY && this.tint != color) {
            this.@tint = color;
            this.@recolor = true;
        }
    }

    private int wordWidth(final int start) {
        int length = 0;
        for (int i = start; i < this.text.length() && !Character.isWhitespace(this.text.charAt(i)); i++) {
            final int[] glyph = this.glyphs.get(((int) this.text.charAt(i)));
            if (glyph != null) {
                length += glyph[6];
            }
        }
        return length;
    }

    /** Restore the authored font color after the device palette converts white glyphs to its background. */
    public void colorGlyphs(final String symbols, final int rgb) {
        // A white score can sit over transparent artwork on a white scene.
        this.@outlined = (rgb & 0xffffff) == 0xffffff ? symbols : '';
        for (int i = 0; i < symbols.length(); i++) {
            final int[] glyph = this.glyphs.get(((int) symbols.charAt(i)));
            if (glyph == null) {
                continue;
            }
            for (int y = 0; y < glyph[3]; y++) {
                final int start = (glyph[1] + y) * this.atlasWidth + glyph[0];
                for (int x = 0; x < glyph[2]; x++) {
                    this.atlas[start + x] = (this.atlas[start + x] & ((int) 0xff000000L)) | (rgb & 0xffffff);
                }
            }
        }
    }

    public void setText(final String value) {
        if (this === GDBitmapText.EMPTY || this.text.equals(value)) {
            return;
        }
        this.@text = value;
        int maxWidth = 0;
        for (int pass = 0; pass < 2; pass++) {
            int x = 0;
            int y = 0;
            for (int i = 0; i < value.length(); i++) {
                final char letter = value.charAt(i);
                if (letter == ('\n' as char)) {
                    x = 0;
                    y += this.lineHeight;
                    continue;
                }
                final int[] glyph = this.glyphs.get(((int) letter));
                if (glyph == null) {
                    continue;
                }
                if (this.wrap > 0 && x > 0 && i > 0 && Character.isWhitespace(value.charAt(i - 1)) && (x + this.wordWidth(i)) * this.scale > this.wrap) {
                    x = 0;
                    y += this.lineHeight;
                }
                if (pass == 1) {
                    if (this.outlined.indexOf(((int) letter)) >= 0) {
                        this.outline(glyph, x + glyph[4], y + glyph[5]);
                    }
                    this.drawGlyph(glyph, x + glyph[4], y + glyph[5]);
                }
                maxWidth = Math.max(maxWidth, x + glyph[4] + glyph[2]);
                x += glyph[6];
            }
            if (pass == 0) {
                this.@width = Math.max(1, ((int) Math.ceil(maxWidth * this.scale)));
                this.@height = Math.max(1, ((int) Math.ceil((y + this.lineHeight) * this.scale)));
                this.@mask = new int[this.width * this.height];
                this.@pixels = new int[this.mask.length];
            }
        }
        this.@recolor = true;
    }

    private void drawGlyph(final int[] glyph, final int dx, final int dy) {
        final int left = ((int) Math.round(dx * this.scale));
        final int top = ((int) Math.round(dy * this.scale));
        for (int y = 0; y < glyph[3] * this.scale && top + y < this.height; y++) {
            if (top + y < 0) {
                continue;
            }
            for (int x = 0; x < glyph[2] * this.scale && left + x < this.width; x++) {
                if (left + x < 0) {
                    continue;
                }
                final int pixel = this.atlas[(glyph[1] + ((int) (y / this.scale))) * this.atlasWidth + glyph[0] + ((int) (x / this.scale))];
                if ((pixel >>> 24) != 0) {
                    this.mask[(top + y) * this.width + left + x] = pixel;
                }
            }
        }
    }

    private void outline(final int[] glyph, final int dx, final int dy) {
        final int left = ((int) (dx * this.scale));
        final int top = ((int) (dy * this.scale));
        for (int y = 0; y < glyph[3] * this.scale; y++) {
            for (int x = 0; x < glyph[2] * this.scale; x++) {
                final int pixel = this.atlas[(glyph[1] + ((int) (y / this.scale))) * this.atlasWidth + glyph[0] + ((int) (x / this.scale))];
                if ((pixel >>> 24) < 128) {
                    continue;
                }
                for (int row = Math.max(0, top + y - 1); row <= Math.min(this.height - 1, top + y + 1); row++) {
                    for (int col = Math.max(0, left + x - 1); col <= Math.min(this.width - 1, left + x + 1); col++) {
                        final int index = row * this.width + col;
                        if (this.mask[index] == 0) {
                            this.mask[index] = ((int) 0xff202020L);
                        }
                    }
                }
            }
        }
    }

    public void paint(final Graphics graphics, final int x, final int y) {
        if (this.pixels.length == 0) {
            return;
        }
        if (this.recolor) {
            if (this.buttonThickness > 0 && this.buttonPixels.length != this.mask.length) {
                this.@buttonPixels = new int[this.mask.length];
            }
            for (int i = 0; i < this.mask.length; i++) {
                final int pixel = this.mask[i];
                if (this.buttonThickness > 0) {
                    this.buttonPixels[i] = (pixel & ((int) 0xff000000L)) | (this.buttonColor & 0xffffff);
                }
                final int red = Math.divideExact(((pixel >>> 16) & 255) * ((this.tint >>> 16) & 255), 255);
                final int green = Math.divideExact(((pixel >>> 8) & 255) * ((this.tint >>> 8) & 255), 255);
                final int blue = Math.divideExact((pixel & 255) * (this.tint & 255), 255);
                this.pixels[i] = (pixel & ((int) 0xff000000L)) | (red << 16) | (green << 8) | blue;
            }
            this.@recolor = false;
        }
        if (this.buttonThickness > 0) {
            for (int step = 0; step < 16; step++) {
                final int dx = ((int) Math.round(this.buttonThickness * Math.cos(step * Math.PI / 8)));
                final int dy = ((int) Math.round(this.buttonThickness * Math.sin(step * Math.PI / 8)));
                graphics.drawRGB(this.buttonPixels, 0, this.width, x + dx, y + dy, this.width, this.height, true);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width, x, y, this.width, this.height, true);
    }

}


