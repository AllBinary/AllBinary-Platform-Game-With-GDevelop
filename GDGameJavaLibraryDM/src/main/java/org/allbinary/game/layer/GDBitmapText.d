// Generated Code Do Not Modify
module org_allbinary_game_layer_GDBitmapText;

import jall;
static import java_util_HashMap;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDRichText;
static import org_allbinary_game_layer_GDWorldImage;

//Single-page bitmap fonts. Layout uses BMFont advance and offset metrics.
final class GDBitmapText : JObjectBase
{
    alias HashMap = java_util_HashMap.HashMap;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    private HashMap glyphs; alias glyphs_jfield = glyphs;
    private int lineHeight; alias lineHeight_jfield = lineHeight;
    private int wrap; alias wrap_jfield = wrap;
    private int atlasWidth; alias atlasWidth_jfield = atlasWidth;
    private double scale = 0; alias scale_jfield = scale;
    private int[] atlas; alias atlas_jfield = atlas;
    private int[] pixels; alias pixels_jfield = pixels;
    private int[] mask; alias mask_jfield = mask;
    private int width_jfield;
    private int height_jfield;
    private int tint_jfield;
    private string text_jfield = "";
    private bool recolor = true; alias recolor_jfield = recolor;
    private string outlined = ""; alias outlined_jfield = outlined;
    private int buttonThickness; alias buttonThickness_jfield = buttonThickness;
    private int buttonColor; alias buttonColor_jfield = buttonColor;
    private int[] buttonPixels; alias buttonPixels_jfield = buttonPixels;
    private static __gshared GDBitmapText jcell_EMPTY;
    static ref GDBitmapText EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDBitmapText();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDBitmapText()
{
    this.glyphs = new HashMap();
    this.atlas = jnewArray!(int[])(0);
    this.pixels = jnewArray!(int[])(0);
    this.mask = jnewArray!(int[])(0);
    this.buttonPixels = jnewArray!(int[])(0);
}
    

    void buttonOutline(int thickness, string color)
    {
        if (this is GDBitmapText.EMPTY) {
            return;
        }
        int edge = (thickness > 0 && !jstring_isEmpty(color) ? GDRichText.rgb(color) : 0);
        if (this.buttonThickness == thickness && this.buttonColor == edge) {
            return;
        }
        this.buttonThickness = thickness;
        this.buttonColor = edge;
        this.recolor = true;
    }
    

    this()
    {
        this.jfields_GDBitmapText();
    }
    

    this(string asset, string metrics, double scale, int wrap, int tint, string initial)
    {
        this.jfields_GDBitmapText();
        Image image = GDWorldImage.load(asset);
        this.atlasWidth = image.getWidth();
        this.atlas = jnewArray!(int[])(this.atlasWidth * image.getHeight());
        image.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image.getHeight());
        this.scale = scale;
        this.wrap = wrap;
        this.tint_jfield = tint;
        string[] fields = jstring_split(metrics, ",");
        this.lineHeight = Integer.parseInt(fields[0]);
        for (int i = 1; i + 7 < cast(int) fields.length; i += 8) {
            int[] glyph = new int[](7);
            for (int k = 0; k < 7; k++) {
                glyph[k] = Integer.parseInt(fields[i + k + 1]);
            }
            this.glyphs.put(Integer.valueOf(Integer.parseInt(fields[i])), jboxAny(glyph));
        }
        StringBuilder value = new StringBuilder();
        if (!jstring_isEmpty(initial)) {
            foreach (string code; jiterableOf!(string)(jstring_split(initial, ","))) {
                value.append(jprim!(wchar)(Integer.parseInt(code)));
            }
        }
        this.setText(jstr(value));
    }
    

    string text()
    {
        return this.text_jfield;
    }
    

    int tint()
    {
        return this.tint_jfield;
    }
    

    int width()
    {
        return this.width_jfield;
    }
    

    int height()
    {
        return this.height_jfield;
    }
    

    void setTint(int color)
    {
        if (this !is GDBitmapText.EMPTY && this.tint_jfield != color) {
            this.tint_jfield = color;
            this.recolor = true;
        }
    }
    

    private int wordWidth(int start)
    {
        int length = 0;
        for (int i = start; i < jlength(this.text_jfield) && !Character.isWhitespace(jstring_charAt(this.text_jfield, i)); i++) {
            int[] glyph = jarrayOf!(int[])(this.glyphs.get(jboxAny(Integer.valueOf(jprim!(int)(jstring_charAt(this.text_jfield, i))))));
            if (glyph !is null) {
                length += glyph[6];
            }
        }
        return length;
    }
    

    void colorGlyphs(string symbols, int rgb)
    {
        this.outlined = ((rgb & 0xffffff) == 0xffffff ? symbols : "");
        for (int i = 0; i < jlength(symbols); i++) {
            int[] glyph = jarrayOf!(int[])(this.glyphs.get(jboxAny(Integer.valueOf(jprim!(int)(jstring_charAt(symbols, i))))));
            if (glyph is null) {
                continue;
            }
            for (int y = 0; y < glyph[3]; y++) {
                int start = (glyph[1] + y) * this.atlasWidth + glyph[0];
                for (int x = 0; x < glyph[2]; x++) {
                    this.atlas[start + x] = (this.atlas[start + x] & cast(int) 0xff000000) | (rgb & 0xffffff);
                }
            }
        }
    }
    

    void setText(string value)
    {
        if (this is GDBitmapText.EMPTY || jstring_equals(this.text_jfield, value)) {
            return;
        }
        this.text_jfield = value;
        int maxWidth = 0;
        for (int pass = 0; pass < 2; pass++) {
            int x = 0;
            int y = 0;
            for (int i = 0; i < jlength(value); i++) {
                wchar letter = jstring_charAt(value, i);
                if (letter == cast(wchar) '\n') {
                    x = 0;
                    y += this.lineHeight;
                    continue;
                }
                int[] glyph = jarrayOf!(int[])(this.glyphs.get(jboxAny(Integer.valueOf(cast(int) (letter)))));
                if (glyph is null) {
                    continue;
                }
                if (this.wrap > 0 && x > 0 && i > 0 && Character.isWhitespace(jstring_charAt(value, i - 1)) && cast(double) ((x + this.wordWidth(i))) * this.scale > cast(double) (this.wrap)) {
                    x = 0;
                    y += this.lineHeight;
                }
                if (pass == 1) {
                    if (jstring_indexOf(this.outlined, letter) >= 0) {
                        this.outline(glyph, x + glyph[4], y + glyph[5]);
                    }
                    this.drawGlyph(glyph, x + glyph[4], y + glyph[5]);
                }
                maxWidth = Math.max(maxWidth, x + glyph[4] + glyph[2]);
                x += glyph[6];
            }
            if (pass == 0) {
                this.width_jfield = Math.max(1, jdoubleToInt(Math.ceil(cast(double) (maxWidth) * this.scale)));
                this.height_jfield = Math.max(1, jdoubleToInt(Math.ceil(cast(double) ((y + this.lineHeight)) * this.scale)));
                this.mask = jnewArray!(int[])(this.width_jfield * this.height_jfield);
                this.pixels = jnewArray!(int[])(cast(int) this.mask.length);
            }
        }
        this.recolor = true;
    }
    

    private void drawGlyph(int[] glyph, int dx, int dy)
    {
        int left = jprim!(int)(Math.round(cast(double) (dx) * this.scale));
        int top = jprim!(int)(Math.round(cast(double) (dy) * this.scale));
        for (int y = 0; cast(double) (y) < cast(double) (glyph[3]) * this.scale && top + y < this.height_jfield; y++) {
            if (top + y < 0) {
                continue;
            }
            for (int x = 0; cast(double) (x) < cast(double) (glyph[2]) * this.scale && left + x < this.width_jfield; x++) {
                if (left + x < 0) {
                    continue;
                }
                int pixel = this.atlas[(glyph[1] + jdoubleToInt((cast(double) (y) / this.scale))) * this.atlasWidth + glyph[0] + jdoubleToInt((cast(double) (x) / this.scale))];
                if ((pixel >>> 24) != 0) {
                    this.mask[(top + y) * this.width_jfield + left + x] = pixel;
                }
            }
        }
    }
    

    private void outline(int[] glyph, int dx, int dy)
    {
        int left = jdoubleToInt((cast(double) (dx) * this.scale));
        int top = jdoubleToInt((cast(double) (dy) * this.scale));
        for (int y = 0; cast(double) (y) < cast(double) (glyph[3]) * this.scale; y++) {
            for (int x = 0; cast(double) (x) < cast(double) (glyph[2]) * this.scale; x++) {
                int pixel = this.atlas[(glyph[1] + jdoubleToInt((cast(double) (y) / this.scale))) * this.atlasWidth + glyph[0] + jdoubleToInt((cast(double) (x) / this.scale))];
                if ((pixel >>> 24) < 128) {
                    continue;
                }
                for (int row = Math.max(0, top + y - 1); row <= Math.min(this.height_jfield - 1, top + y + 1); row++) {
                    for (int col = Math.max(0, left + x - 1); col <= Math.min(this.width_jfield - 1, left + x + 1); col++) {
                        int index = row * this.width_jfield + col;
                        if (this.mask[index] == 0) {
                            this.mask[index] = cast(int) 0xff202020;
                        }
                    }
                }
            }
        }
    }
    

    void paint(Graphics graphics, int x, int y)
    {
        if (cast(int) this.pixels.length == 0) {
            return;
        }
        if (this.recolor) {
            if (this.buttonThickness > 0 && cast(int) this.buttonPixels.length != cast(int) this.mask.length) {
                this.buttonPixels = jnewArray!(int[])(cast(int) this.mask.length);
            }
            for (int i = 0; i < cast(int) this.mask.length; i++) {
                int pixel = this.mask[i];
                if (this.buttonThickness > 0) {
                    this.buttonPixels[i] = (pixel & cast(int) 0xff000000) | (this.buttonColor & 0xffffff);
                }
                int red = ((pixel >>> 16) & 255) * ((this.tint_jfield >>> 16) & 255) / 255;
                int green = ((pixel >>> 8) & 255) * ((this.tint_jfield >>> 8) & 255) / 255;
                int blue = (pixel & 255) * (this.tint_jfield & 255) / 255;
                this.pixels[i] = (pixel & cast(int) 0xff000000) | (red << 16) | (green << 8) | blue;
            }
            this.recolor = false;
        }
        if (this.buttonThickness > 0) {
            for (int step = 0; step < 16; step++) {
                int dx = jprim!(int)(Math.round(cast(double) (this.buttonThickness) * Math.cos(cast(double) (step) * Math.PI / 8.0)));
                int dy = jprim!(int)(Math.round(cast(double) (this.buttonThickness) * Math.sin(cast(double) (step) * Math.PI / 8.0)));
                graphics.drawRGB(this.buttonPixels, 0, this.width_jfield, x + dx, y + dy, this.width_jfield, this.height_jfield, true);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width_jfield, x, y, this.width_jfield, this.height_jfield, true);
    }
}

