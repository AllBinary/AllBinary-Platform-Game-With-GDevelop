// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
class GDBitmapText : JObjectBase
{
    HashMap@ glyphs_GDBitmapText;
    int lineHeight_GDBitmapText;
    int wrap_GDBitmapText;
    int atlasWidth_GDBitmapText;
    double scale_GDBitmapText;
    int[]@ atlas_GDBitmapText;
    int[]@ pixels_GDBitmapText;
    int[]@ mask_GDBitmapText;
    int width_GDBitmapText;
    int height_GDBitmapText;
    int tint_GDBitmapText;
    string text_GDBitmapText;
    bool recolor_GDBitmapText;
    string outlined_GDBitmapText;
    int buttonThickness_GDBitmapText;
    int buttonColor_GDBitmapText;
    int[]@ buttonPixels_GDBitmapText;

    // Java field initializers run after the super constructor
    void jfields_GDBitmapText()
    {
    @this.glyphs_GDBitmapText = HashMap().jinit_HashMap();
    
    
    
    
    @this.atlas_GDBitmapText = array<int>(0);
    @this.pixels_GDBitmapText = array<int>(0);
    @this.mask_GDBitmapText = array<int>(0);
    
    
    
    this.text_GDBitmapText = "";
    this.recolor_GDBitmapText = true;
    this.outlined_GDBitmapText = "";
    
    
    @this.buttonPixels_GDBitmapText = array<int>(0);
    }
    

    void buttonOutline(int thickness, string color)
    {
        if (this is GDBitmapText::EMPTY) {
            return;
        }
        int edge = (thickness > 0 && !color.isEmpty() ? GDRichText::rgb(color) : 0);
        if (this.buttonThickness_GDBitmapText == thickness && this.buttonColor_GDBitmapText == edge) {
            return;
        }
        this.buttonThickness_GDBitmapText = thickness;
        this.buttonColor_GDBitmapText = edge;
        this.recolor_GDBitmapText = true;
    }
    

    GDBitmapText@ jinit_GDBitmapText()
    {
        this.jfields_GDBitmapText();
        return this;
    }
    

    GDBitmapText@ jinit_GDBitmapText(string asset, string metrics, double scale, int wrap, int tint, string initial)
    {
        this.jfields_GDBitmapText();
        Image@ image = GDWorldImage::load(asset);
        this.atlasWidth_GDBitmapText = image.getWidth();
        @this.atlas_GDBitmapText = array<int>(this.atlasWidth_GDBitmapText * image.getHeight());
        auto jo1 = this.atlas_GDBitmapText; image.getRGB(jo1, 0, this.atlasWidth_GDBitmapText, 0, 0, this.atlasWidth_GDBitmapText, image.getHeight());
        this.scale_GDBitmapText = scale;
        this.wrap_GDBitmapText = wrap;
        this.tint_GDBitmapText = tint;
        string[]@ fields = String::split(metrics, ",");
        this.lineHeight_GDBitmapText = Integer::parseInt(fields[0]);
        for (int i = 1; i + 7 < int(fields.length()); i += 8) {
            int[]@ glyph = array<int>(7);
            for (int k = 0; k < 7; k++) {
                glyph[k] = Integer::parseInt(fields[i + k + 1]);
            }
            this.glyphs_GDBitmapText.put(Integer::valueOf(Integer::parseInt(fields[i])), jbox(glyph));
        }
        StringBuilder@ value = StringBuilder().jinit_StringBuilder();
        if (!initial.isEmpty()) {
            { auto@ jeach0 = String::split(initial, ","); for (uint jindex0 = 0; jindex0 < jeach0.length(); jindex0++) {
                string code = jeach0[jindex0];
                value.append(uint16(Integer::parseInt(code)));
            } }
        }
        this.setText(value.toString());
        return this;
    }
    

    string text()
    {
        return this.text_GDBitmapText;
    }
    

    int tint()
    {
        return this.tint_GDBitmapText;
    }
    

    int width()
    {
        return this.width_GDBitmapText;
    }
    

    int height()
    {
        return this.height_GDBitmapText;
    }
    

    void setTint(int color)
    {
        if (this !is GDBitmapText::EMPTY && this.tint_GDBitmapText != color) {
            this.tint_GDBitmapText = color;
            this.recolor_GDBitmapText = true;
        }
    }
    

    int wordWidth(int start)
    {
        int length = 0;
        for (int i = start; i < int(this.text_GDBitmapText.length()) && !Character::isWhitespace(String::charAt(this.text_GDBitmapText, i)); i++) {
            int[]@ glyph = jarrayOf_Int(this.glyphs_GDBitmapText.get(Integer::valueOf(int(String::charAt(this.text_GDBitmapText, i)))));
            if (glyph !is null) {
                length += glyph[6];
            }
        }
        return length;
    }
    

    void colorGlyphs(string symbols, int rgb)
    {
        this.outlined_GDBitmapText = ((rgb & int(0xffffff)) == int(0xffffff) ? symbols : "");
        for (int i = 0; i < int(symbols.length()); i++) {
            int[]@ glyph = jarrayOf_Int(this.glyphs_GDBitmapText.get(Integer::valueOf(int(String::charAt(symbols, i)))));
            if (glyph is null) {
                continue;
            }
            for (int y = 0; y < glyph[3]; y++) {
                int start = (glyph[1] + y) * this.atlasWidth_GDBitmapText + glyph[0];
                for (int x = 0; x < glyph[2]; x++) {
                    this.atlas_GDBitmapText[start + x] = (this.atlas_GDBitmapText[start + x] & int(0xff000000)) | (rgb & int(0xffffff));
                }
            }
        }
    }
    

    void setText(string value)
    {
        if (this is GDBitmapText::EMPTY || (this.text_GDBitmapText == value)) {
            return;
        }
        this.text_GDBitmapText = value;
        int maxWidth = 0;
        for (int pass = 0; pass < 2; pass++) {
            int x = 0;
            int y = 0;
            for (int i = 0; i < int(value.length()); i++) {
                uint16 letter = String::charAt(value, i);
                if (letter == uint16('\n')) {
                    x = 0;
                    y += this.lineHeight_GDBitmapText;
                    continue;
                }
                int[]@ glyph = jarrayOf_Int(this.glyphs_GDBitmapText.get(Integer::valueOf(int(letter))));
                if (glyph is null) {
                    continue;
                }
                if (this.wrap_GDBitmapText > 0 && x > 0 && i > 0 && Character::isWhitespace(String::charAt(value, i - 1)) && double(this.wrap_GDBitmapText) < double((x + this.wordWidth(i))) * this.scale_GDBitmapText) {
                    x = 0;
                    y += this.lineHeight_GDBitmapText;
                }
                if (pass == 1) {
                    if (String::indexOf(this.outlined_GDBitmapText, letter) >= 0) {
                        this.outline(glyph, x + glyph[4], y + glyph[5]);
                    }
                    this.drawGlyph(glyph, x + glyph[4], y + glyph[5]);
                }
                maxWidth = Math::max(maxWidth, x + glyph[4] + glyph[2]);
                x += glyph[6];
            }
            if (pass == 0) {
                this.width_GDBitmapText = Math::max(1, int(jdoubleToInt(Math::ceil(double(maxWidth) * this.scale_GDBitmapText))));
                this.height_GDBitmapText = Math::max(1, int(jdoubleToInt(Math::ceil(double((y + this.lineHeight_GDBitmapText)) * this.scale_GDBitmapText))));
                @this.mask_GDBitmapText = array<int>(this.width_GDBitmapText * this.height_GDBitmapText);
                @this.pixels_GDBitmapText = array<int>(int(this.mask_GDBitmapText.length()));
            }
        }
        this.recolor_GDBitmapText = true;
    }
    

    void drawGlyph(int[]@ glyph, int dx, int dy)
    {
        int left = int(Math::round(double(dx) * this.scale_GDBitmapText));
        int top = int(Math::round(double(dy) * this.scale_GDBitmapText));
        for (int y = 0; double(y) < double(glyph[3]) * this.scale_GDBitmapText && top + y < this.height_GDBitmapText; y++) {
            if (top + y < 0) {
                continue;
            }
            for (int x = 0; double(x) < double(glyph[2]) * this.scale_GDBitmapText && left + x < this.width_GDBitmapText; x++) {
                if (left + x < 0) {
                    continue;
                }
                int pixel = this.atlas_GDBitmapText[(glyph[1] + int(jdoubleToInt(((this.scale_GDBitmapText == 0 ? jdiv(this.scale_GDBitmapText, double(y)) : double(y) / this.scale_GDBitmapText))))) * this.atlasWidth_GDBitmapText + glyph[0] + int(jdoubleToInt(((this.scale_GDBitmapText == 0 ? jdiv(this.scale_GDBitmapText, double(x)) : double(x) / this.scale_GDBitmapText))))];
                if ((pixel >> 24) != 0) {
                    this.mask_GDBitmapText[(top + y) * this.width_GDBitmapText + left + x] = pixel;
                }
            }
        }
    }
    

    void outline(int[]@ glyph, int dx, int dy)
    {
        int left = int(jdoubleToInt((double(dx) * this.scale_GDBitmapText)));
        int top = int(jdoubleToInt((double(dy) * this.scale_GDBitmapText)));
        for (int y = 0; double(y) < double(glyph[3]) * this.scale_GDBitmapText; y++) {
            for (int x = 0; double(x) < double(glyph[2]) * this.scale_GDBitmapText; x++) {
                int pixel = this.atlas_GDBitmapText[(glyph[1] + int(jdoubleToInt(((this.scale_GDBitmapText == 0 ? jdiv(this.scale_GDBitmapText, double(y)) : double(y) / this.scale_GDBitmapText))))) * this.atlasWidth_GDBitmapText + glyph[0] + int(jdoubleToInt(((this.scale_GDBitmapText == 0 ? jdiv(this.scale_GDBitmapText, double(x)) : double(x) / this.scale_GDBitmapText))))];
                if ((pixel >> 24) < 128) {
                    continue;
                }
                for (int row = Math::max(0, top + y - 1); row <= Math::min(this.height_GDBitmapText - 1, top + y + 1); row++) {
                    for (int col = Math::max(0, left + x - 1); col <= Math::min(this.width_GDBitmapText - 1, left + x + 1); col++) {
                        int index = row * this.width_GDBitmapText + col;
                        if (this.mask_GDBitmapText[index] == 0) {
                            this.mask_GDBitmapText[index] = int(0xff202020);
                        }
                    }
                }
            }
        }
    }
    

    void paint(Graphics@ graphics, int x, int y)
    {
        if (int(this.pixels_GDBitmapText.length()) == 0) {
            return;
        }
        if (this.recolor_GDBitmapText) {
            if (this.buttonThickness_GDBitmapText > 0 && int(this.buttonPixels_GDBitmapText.length()) != int(this.mask_GDBitmapText.length())) {
                @this.buttonPixels_GDBitmapText = array<int>(int(this.mask_GDBitmapText.length()));
            }
            for (int i = 0; i < int(this.mask_GDBitmapText.length()); i++) {
                int pixel = this.mask_GDBitmapText[i];
                if (this.buttonThickness_GDBitmapText > 0) {
                    this.buttonPixels_GDBitmapText[i] = (pixel & int(0xff000000)) | (this.buttonColor_GDBitmapText & int(0xffffff));
                }
                int red = ((pixel >> 16) & 255) * ((this.tint_GDBitmapText >> 16) & 255) / 255;
                int green = ((pixel >> 8) & 255) * ((this.tint_GDBitmapText >> 8) & 255) / 255;
                int blue = (pixel & 255) * (this.tint_GDBitmapText & 255) / 255;
                this.pixels_GDBitmapText[i] = (pixel & int(0xff000000)) | (red << 16) | (green << 8) | blue;
            }
            this.recolor_GDBitmapText = false;
        }
        if (this.buttonThickness_GDBitmapText > 0) {
            for (int step = 0; step < 16; step++) {
                int dx = int(Math::round(double(this.buttonThickness_GDBitmapText) * Math::cos(double(step) * Math::PI / 8.0)));
                int dy = int(Math::round(double(this.buttonThickness_GDBitmapText) * Math::sin(double(step) * Math::PI / 8.0)));
                graphics.drawRGB(this.buttonPixels_GDBitmapText, 0, this.width_GDBitmapText, x + dx, y + dy, this.width_GDBitmapText, this.height_GDBitmapText, true);
            }
        }
        graphics.drawRGB(this.pixels_GDBitmapText, 0, this.width_GDBitmapText, x, y, this.width_GDBitmapText, this.height_GDBitmapText, true);
    }
}

namespace GDBitmapText
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDBitmapText().jinit_GDBitmapText();
    }

    GDBitmapText@ jcell_EMPTY;
    GDBitmapText@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDBitmapText@ value) property { jclinit(); @jcell_EMPTY = value; }
}

