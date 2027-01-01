// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/HashMap.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';
import 'package:allbinary/org/allbinary/game/layer/GDWorldImage.dart';

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
class GDBitmapText {
    static final GDBitmapText EMPTY = GDBitmapText();
    late HashMap glyphs;
    int lineHeight = 0;
    int wrap = 0;
    int atlasWidth = 0;
    double scale = 0.0;
    late List<int> atlas;
    dynamic pixels;
    late List<int> mask;
    int width_jfield = 0;
    int height_jfield = 0;
    int tint_jfield = 0;
    dynamic text_jfield;
    bool recolor = false;
    late String outlined;
    int buttonThickness = 0;
    int buttonColor = 0;
    late List<int> buttonPixels;

    // Java field initializers run after the base constructor
    void initFieldsGDBitmapText() {
    this.glyphs = HashMap();
    
    
    
    
    this.atlas = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.pixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.mask = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.width_jfield = 0;
    this.height_jfield = 0;
    
    this.text_jfield = "";
    this.recolor = true;
    this.outlined = "";
    this.buttonThickness = 0;
    this.buttonColor = 0;
    this.buttonPixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    }
    

    void buttonOutline(int thickness, String color) {
        if (identical(this, GDBitmapText.EMPTY)) {
            return;
        }
        final int edge = (thickness > 0 && !color.isEmpty ? GDRichText.rgb(color) : 0);
        if (this.buttonThickness == thickness && this.buttonColor == edge) {
            return;
        }
        this.buttonThickness = thickness;
        this.buttonColor = edge;
        this.recolor = true;
    }
    

    GDBitmapText() {
        this.initFieldsGDBitmapText();
    }
    

    GDBitmapText.with6(String asset, String metrics, double scale, int wrap, int tint, String initial) {
        this.initFieldsGDBitmapText();
        final Image image = GDWorldImage.load(asset);
        this.atlasWidth = image.getWidth();
        this.atlas = jTagJavaArray('INT', List<int>.filled(jint(this.atlasWidth * (image.getHeight() as int)), 0));
        image.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image.getHeight());
        this.scale = scale;
        this.wrap = wrap;
        this.tint_jfield = tint;
        final List<String?> fields = JString.split(metrics, ",");
        this.lineHeight = Integer.parseInt((fields[0] as dynamic));
        for (int i = 1; jint(i + 7) < fields.length; i = jint(i + 8)) {
            final List<int> glyph = jTagJavaArray('INT', List<int>.filled(7, 0));
            for (int k = 0; k < 7; k++) {
                glyph[k] = Integer.parseInt((fields[i + k + 1] as dynamic));
            }
            this.glyphs.put(Integer.parseInt((fields[i] as dynamic)), glyph);
        }
        final StringBuilder value = StringBuilder();
        if (!initial.isEmpty) {
            for (String code in jiterate<String>(JString.split(initial, ","))) {
                value.appendChar(((Integer.parseInt(code)) & 0xFFFF));
            }
        }
        this.setText(value.toString());
    }
    

    dynamic text() {
        return this.text_jfield;
    }
    

    int tint() {
        return this.tint_jfield;
    }
    

    int width() {
        return this.width_jfield;
    }
    

    int height() {
        return this.height_jfield;
    }
    

    void setTint(int color) {
        if (!identical(this, GDBitmapText.EMPTY) && this.tint_jfield != color) {
            this.tint_jfield = color;
            this.recolor = true;
        }
    }
    

    int wordWidth(int start) {
        int length = 0;
        for (int i = start; i < this.text_jfield.length && !Character.isWhitespace(this.text_jfield.codeUnitAt(i)); i = jint(i + 1)) {
            final dynamic glyph = this.glyphs.get(this.text_jfield.codeUnitAt(i));
            if (glyph != null) {
                length = jint(length + (glyph[6] as int));
            }
        }
        return length;
    }
    

    void colorGlyphs(String symbols, int rgb) {
        this.outlined = ((rgb & 0xffffff) == 0xffffff ? symbols : "");
        for (int i = 0; i < symbols.length; i++) {
            final dynamic glyph = this.glyphs.get(symbols.codeUnitAt(i));
            if (glyph == null) {
                continue;
            }
            for (int y = 0; y < glyph[3]; y++) {
                final int start = jint((glyph[1] + y) * this.atlasWidth + (glyph[0] as int));
                for (int x = 0; x < glyph[2]; x++) {
                    this.atlas[start + x] = (this.atlas[start + x] & -16777216) | (rgb & 0xffffff);
                }
            }
        }
    }
    

    void setText(dynamic value) {
        if (identical(this, GDBitmapText.EMPTY) || (this.text_jfield == value)) {
            return;
        }
        this.text_jfield = value;
        int maxWidth = 0;
        for (int pass = 0; pass < 2; pass++) {
            int x = 0;
            int y = 0;
            for (int i = 0; i < value.length; i++) {
                final int letter = value.codeUnitAt(i);
                if (letter == 10) {
                    x = 0;
                    y = jint(y + this.lineHeight);
                    continue;
                }
                final dynamic glyph = this.glyphs.get(letter);
                if (glyph == null) {
                    continue;
                }
                if (this.wrap > 0 && x > 0 && i > 0 && Character.isWhitespace(value.codeUnitAt(i - 1)) && (jint((x + (this.wordWidth(i) as int)))).toDouble() * this.scale > (this.wrap).toDouble()) {
                    x = 0;
                    y = jint(y + this.lineHeight);
                }
                if (pass == 1) {
                    if (JString.indexOf(this.outlined, letter) >= 0) {
                        this.outline(glyph, jint(x + (glyph[4] as int)), jint(y + (glyph[5] as int)));
                    }
                    this.drawGlyph(glyph, jint(x + (glyph[4] as int)), jint(y + (glyph[5] as int)));
                }
                maxWidth = JMath.maxInt(maxWidth, jint(x + (glyph[4] as int) + (glyph[2] as int)));
                x = jint(x + (glyph[6] as int));
            }
            if (pass == 0) {
                this.width_jfield = JMath.maxInt(1, JMath.toInt32(JMath.ceil((maxWidth).toDouble() * this.scale)));
                this.height_jfield = JMath.maxInt(1, JMath.toInt32(JMath.ceil((jint((y + this.lineHeight))).toDouble() * this.scale)));
                this.mask = jTagJavaArray('INT', List<int>.filled(jint(this.width_jfield * this.height_jfield), 0));
                this.pixels = jTagJavaArray('INT', List<int>.filled(this.mask.length, 0));
            }
        }
        this.recolor = true;
    }
    

    void drawGlyph(List<int> glyph, int dx, int dy) {
        final int left = jint(JMath.round((dx).toDouble() * this.scale));
        final int top = jint(JMath.round((dy).toDouble() * this.scale));
        for (int y = 0; (y).toDouble() < (glyph[3]).toDouble() * this.scale && jint(top + y) < this.height_jfield; y = jint(y + 1)) {
            if (jint(top + y) < 0) {
                continue;
            }
            for (int x = 0; (x).toDouble() < (glyph[2]).toDouble() * this.scale && jint(left + x) < this.width_jfield; x = jint(x + 1)) {
                if (jint(left + x) < 0) {
                    continue;
                }
                final int pixel = this.atlas[(glyph[1] + JMath.toInt32(((y).toDouble() / this.scale))) * this.atlasWidth + (glyph[0] as int) + JMath.toInt32(((x).toDouble() / this.scale))];
                if ((((pixel) & 0xFFFFFFFF) >> 24) != 0) {
                    this.mask[(top + y) * this.width_jfield + left + x] = pixel;
                }
            }
        }
    }
    

    void outline(List<int> glyph, int dx, int dy) {
        final int left = JMath.toInt32(((dx).toDouble() * this.scale));
        final int top = JMath.toInt32(((dy).toDouble() * this.scale));
        for (int y = 0; (y).toDouble() < (glyph[3]).toDouble() * this.scale; y++) {
            for (int x = 0; (x).toDouble() < (glyph[2]).toDouble() * this.scale; x++) {
                final int pixel = this.atlas[(glyph[1] + JMath.toInt32(((y).toDouble() / this.scale))) * this.atlasWidth + (glyph[0] as int) + JMath.toInt32(((x).toDouble() / this.scale))];
                if ((((pixel) & 0xFFFFFFFF) >> 24) < 128) {
                    continue;
                }
                for (int row = JMath.maxInt(0, jint(top + y - 1)); row <= JMath.minInt(jint(this.height_jfield - 1), jint(top + y + 1)); row = jint(row + 1)) {
                    for (int col = JMath.maxInt(0, jint(left + x - 1)); col <= JMath.minInt(jint(this.width_jfield - 1), jint(left + x + 1)); col = jint(col + 1)) {
                        final int index = jint(row * this.width_jfield + col);
                        if (this.mask[index] == 0) {
                            this.mask[index] = -14671840;
                        }
                    }
                }
            }
        }
    }
    

    void paint(dynamic graphics, int x, int y) {
        if (this.pixels.length == 0) {
            return;
        }
        if (this.recolor) {
            if (this.buttonThickness > 0 && this.buttonPixels.length != this.mask.length) {
                this.buttonPixels = jTagJavaArray('INT', List<int>.filled(this.mask.length, 0));
            }
            for (int i = 0; i < this.mask.length; i++) {
                final int pixel = this.mask[i];
                if (this.buttonThickness > 0) {
                    this.buttonPixels[i] = (pixel & -16777216) | (this.buttonColor & 0xffffff);
                }
                final int red = ((((pixel) & 0xFFFFFFFF) >> 16) & 255) * ((((this.tint_jfield) & 0xFFFFFFFF) >> 16) & 255) ~/ 255;
                final int green = ((((pixel) & 0xFFFFFFFF) >> 8) & 255) * ((((this.tint_jfield) & 0xFFFFFFFF) >> 8) & 255) ~/ 255;
                final int blue = (pixel & 255) * (this.tint_jfield & 255) ~/ 255;
                this.pixels[i] = (pixel & -16777216) | (red << 16) | (green << 8) | blue;
            }
            this.recolor = false;
        }
        if (this.buttonThickness > 0) {
            for (int step = 0; step < 16; step++) {
                final int dx = jint(JMath.round((this.buttonThickness).toDouble() * JMath.cos((step).toDouble() * JMath.PI / 8.0)));
                final int dy = jint(JMath.round((this.buttonThickness).toDouble() * JMath.sin((step).toDouble() * JMath.PI / 8.0)));
                graphics.drawRGB(this.buttonPixels, 0, this.width_jfield, jint(x + dx), jint(y + dy), this.width_jfield, this.height_jfield, true);
            }
        }
        graphics.drawRGB(this.pixels, 0, this.width_jfield, x, y, this.width_jfield, this.height_jfield, true);
    }
}

