// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

// Text properties used by BBText and label-effect events. 
class GDRichText {
    static final GDRichText NONE = GDRichText();
    static dynamic renderer = Renderer();
    bool markup = false;
    late String family;
    late String align;
    int size = 0;
    double fontScale = 0.0;
    double fontPixels = 0.0;
    double naturalWrap = 0.0;
    int wrap = 0;
    int color = 0;
    int outline = 0;
    int outlineWidth = 0;
    bool shadow = false;
    int shadowColor = 0;
    int distance = 0;
    double direction = 0.0;
    int drawnLines = 0;
    int drawnStyles = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDRichText() {
    this.markup = false;
    this.family = "Arial";
    this.align = "left";
    this.size = 24;
    this.fontScale = 1.0;
    this.fontPixels = 24.0;
    this.naturalWrap = 0.0;
    this.wrap = 0;
    this.color = 0xffffff;
    this.outline = 0;
    this.outlineWidth = 0;
    this.shadow = false;
    this.shadowColor = 0;
    this.distance = 0;
    this.direction = 0.0;
    this.drawnLines = 0;
    this.drawnStyles = 0;
    }

    GDRichText() {
        this.initFieldsGDRichText();
    }
    

    static void install(Renderer renderer) {
        GDRichText.renderer = renderer;
    }
    

    void refreshDimensions() {
        this.size = JMath.maxInt(1, jint(JMath.round(this.fontPixels * this.fontScale)));
        this.wrap = JMath.maxInt(0, jint(JMath.round(this.naturalWrap * this.fontScale)));
    }
    

    void configure(String font, String alignment, int fontSize, int color, int width) {
        this.markup = true;
        this.family = font;
        this.align = alignment;
        this.size = fontSize;
        this.fontPixels = (fontSize).toDouble();
        this.naturalWrap = (width).toDouble();
        this.color = color;
        this.wrap = width;
    }
    

    void configureOutlined(String alignment, int fontSize, int color, int width, String strokeColor, int strokeWidth) {
        this.configure(this.family, alignment, fontSize, color, width);
        this.markup = false;
        this.outline = GDRichText.rgb(strokeColor);
        this.outlineWidth = strokeWidth;
    }
    

    static int rgb(dynamic value) {
        if (value.startsWith("#")) {
            return Integer.parseInt(value.substring(1), 16);
        }
        final int first = JString.indexOf(value, 59);
        final int last = JString.lastIndexOf(value, 59);
        if (first <= 0 || first == last) {
            throw JException('IllegalArgumentException', value);
        }
        return jint((Integer.parseInt(value.substring(0, first)) << 16) | (Integer.parseInt(value.substring(jint(first + 1), last)) << 8) | Integer.parseInt(value.substring(jint(last + 1))));
    }
    

    bool paint(dynamic graphics, dynamic layer, int x, int y) {
        return GDRichText.renderer.paint(this, graphics, layer, x, y);
    }
}

class Renderer {
        

        bool paint(dynamic style, dynamic graphics, dynamic layer, int x, int y) {
            return false;
        }
}

