// Generated Code Do Not Modify

using System;
using System.Linq;
using java.util;
using Graphics = javax.microedition.lcdui.Graphics;
using Image = javax.microedition.lcdui.Image;

namespace org.allbinary.game.layer;

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
public class GDBitmapText
{
    public static readonly GDBitmapText EMPTY = new GDBitmapText();
    private readonly HashMap<int?, int[]> glyphs = new HashMap<int?, int[]>();
    private int lineHeight;
    private int wrap;
    private int atlasWidth;
    private double scale;
    private int[] atlas = new int[0];
    private int[] pixels = new int[0];
    private int[] mask = new int[0];
    private int widthField = 0;
    private int heightField = 0;
    private int tintField;
    private string textField = "";
    private bool recolor = true;
    private string outlined = "";
    private int buttonThickness = 0;
    private int buttonColor = 0;
    private int[] buttonPixels = new int[0];
    public virtual void buttonOutline(int thickness, string color)
    {
        if (this == GDBitmapText.EMPTY) {
            return;
        }
        int edge = (thickness > 0 && !(color.Length == 0) ? GDRichText.rgb(color) : 0);
        if (this.buttonThickness == thickness && this.buttonColor == edge) {
            return;
        }
        this.buttonThickness = thickness;
        this.buttonColor = edge;
        this.recolor = true;
    }

    private GDBitmapText()
    {
    }

    public GDBitmapText(string asset, string metrics, double scale, int wrap, int tint, string initial)
    {
        Image image = GDWorldImage.load(asset);
        this.atlasWidth = image.getWidth();
        this.atlas = new int[this.atlasWidth * image.getHeight()];
        image.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image.getHeight());
        this.scale = scale;
        this.wrap = wrap;
        this.tintField = tint;
        string[] fields = metrics.split(",");
        this.lineHeight = JavaOps.parseInt(fields[0]);
        for (int i = 1; i + 7 < fields.Length; i += 8) {
            int[] glyph = new int[7];
            for (int k = 0; k < 7; k++) {
                glyph[k] = JavaOps.parseInt(fields[i + k + 1]);
            }
            this.glyphs.put(JavaOps.parseInt(fields[i]), glyph);
        }
        System.Text.StringBuilder value = new System.Text.StringBuilder();
        if (!(initial.Length == 0)) {
            foreach (string code in initial.split(",")) {
                value.append(((char) JavaOps.parseInt(code)));
            }
        }
        this.setText(value.ToString());
    }

    public virtual string text()
    {
        return this.textField;
    }

    public virtual int tint()
    {
        return this.tintField;
    }

    public virtual int width()
    {
        return this.widthField;
    }

    public virtual int height()
    {
        return this.heightField;
    }

    public virtual void setTint(int color)
    {
        if (this != GDBitmapText.EMPTY && this.tintField != color) {
            this.tintField = color;
            this.recolor = true;
        }
    }

    private int wordWidth(int start)
    {
        int length = 0;
        for (int i = start; i < this.textField.Length && !global::java.lang.JavaCharacter.isWhitespace(this.textField[i]); i++) {
            int[] glyph = this.glyphs.get(((int) this.textField[i]));
            if (glyph != null) {
                length += glyph[6];
            }
        }
        return length;
    }

    public virtual void colorGlyphs(string symbols, int rgb)
    {
        this.outlined = ((rgb & 0xffffff) == 0xffffff ? symbols : "");
        for (int i = 0; i < symbols.Length; i++) {
            int[] glyph = this.glyphs.get(((int) symbols[i]));
            if (glyph == null) {
                continue;
            }
            for (int y = 0; y < glyph[3]; y++) {
                int start = (glyph[1] + y) * this.atlasWidth + glyph[0];
                for (int x = 0; x < glyph[2]; x++) {
                    this.atlas[start + x] = (this.atlas[start + x] & unchecked((int) 0xff000000)) | (rgb & 0xffffff);
                }
            }
        }
    }

    public virtual void setText(string value)
    {
        if (this == GDBitmapText.EMPTY || this.textField.Equals(value)) {
            return;
        }
        this.textField = value;
        int maxWidth = 0;
        for (int pass = 0; pass < 2; pass++) {
            int x = 0;
            int y = 0;
            for (int i = 0; i < value.Length; i++) {
                char letter = value[i];
                if (letter == '\n') {
                    x = 0;
                    y += this.lineHeight;
                    continue;
                }
                int[] glyph = this.glyphs.get(unchecked(((int) letter)));
                if (glyph == null) {
                    continue;
                }
                if (this.wrap > 0 && x > 0 && i > 0 && global::java.lang.JavaCharacter.isWhitespace(value[i - 1]) && ((double) (x + this.wordWidth(i))) * this.scale > ((double) this.wrap)) {
                    x = 0;
                    y += this.lineHeight;
                }
                if (pass == 1) {
                    if (this.outlined.indexOf(letter) >= 0) {
                        this.outline(glyph, x + glyph[4], y + glyph[5]);
                    }
                    this.drawGlyph(glyph, x + glyph[4], y + glyph[5]);
                }
                maxWidth = Math.Max(maxWidth, x + glyph[4] + glyph[2]);
                x += glyph[6];
            }
            if (pass == 0) {
                this.widthField = Math.Max(1, ((int) Math.Ceiling(((double) maxWidth) * this.scale)));
                this.heightField = Math.Max(1, ((int) Math.Ceiling(((double) (y + this.lineHeight)) * this.scale)));
                this.mask = new int[this.widthField * this.heightField];
                this.pixels = new int[this.mask.Length];
            }
        }
        this.recolor = true;
    }

    private void drawGlyph(int[] glyph, int dx, int dy)
    {
        int left = ((int) global::java.lang.JavaMath.round(((double) dx) * this.scale));
        int top = ((int) global::java.lang.JavaMath.round(((double) dy) * this.scale));
        for (int y = 0; ((double) y) < ((double) glyph[3]) * this.scale && top + y < this.heightField; y++) {
            if (top + y < 0) {
                continue;
            }
            for (int x = 0; ((double) x) < ((double) glyph[2]) * this.scale && left + x < this.widthField; x++) {
                if (left + x < 0) {
                    continue;
                }
                int pixel = this.atlas[(glyph[1] + ((int) (((double) y) / this.scale))) * this.atlasWidth + glyph[0] + ((int) (((double) x) / this.scale))];
                if ((pixel >>> 24) != 0) {
                    this.mask[(top + y) * this.widthField + left + x] = pixel;
                }
            }
        }
    }

    private void outline(int[] glyph, int dx, int dy)
    {
        int left = ((int) (((double) dx) * this.scale));
        int top = ((int) (((double) dy) * this.scale));
        for (int y = 0; ((double) y) < ((double) glyph[3]) * this.scale; y++) {
            for (int x = 0; ((double) x) < ((double) glyph[2]) * this.scale; x++) {
                int pixel = this.atlas[(glyph[1] + ((int) (((double) y) / this.scale))) * this.atlasWidth + glyph[0] + ((int) (((double) x) / this.scale))];
                if ((pixel >>> 24) < 128) {
                    continue;
                }
                for (int row = Math.Max(0, top + y - 1); row <= Math.Min(this.heightField - 1, top + y + 1); row++) {
                    for (int col = Math.Max(0, left + x - 1); col <= Math.Min(this.widthField - 1, left + x + 1); col++) {
                        int index = row * this.widthField + col;
                        if (this.mask[index] == 0) {
                            this.mask[index] = unchecked((int) 0xff202020);
                        }
                    }
                }
            }
        }
    }

    public virtual void paint(Graphics graphics, int x, int y)
    {
        if (this.pixels.Length == 0) {
            return;
        }
        if (this.recolor) {
            if (this.buttonThickness > 0 && this.buttonPixels.Length != this.mask.Length) {
                this.buttonPixels = new int[this.mask.Length];
            }
            for (int i = 0; i < this.mask.Length; i++) {
                int pixel = this.mask[i];
                if (this.buttonThickness > 0) {
                    this.buttonPixels[i] = (pixel & unchecked((int) 0xff000000)) | (this.buttonColor & 0xffffff);
                }
                int red = ((pixel >>> 16) & 255) * ((this.tintField >>> 16) & 255) / 255;
                int green = ((pixel >>> 8) & 255) * ((this.tintField >>> 8) & 255) / 255;
                int blue = (pixel & 255) * (this.tintField & 255) / 255;
                this.pixels[i] = (pixel & unchecked((int) 0xff000000)) | (red << 16) | (green << 8) | blue;
            }
            this.recolor = false;
        }
        if (this.buttonThickness > 0) {
            for (int step = 0; step < 16; step++) {
                int dx = ((int) global::java.lang.JavaMath.round(this.buttonThickness * Math.Cos(step * Math.PI / 8)));
                int dy = ((int) global::java.lang.JavaMath.round(this.buttonThickness * Math.Sin(step * Math.PI / 8)));
                graphics.drawRGB(this.buttonPixels, 0, this.widthField, x + dx, y + dy, this.widthField, this.heightField, true);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.widthField, x, y, this.widthField, this.heightField, true);
    }

}

