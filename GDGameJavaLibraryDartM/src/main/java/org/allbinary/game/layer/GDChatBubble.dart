// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/layer/GDRichText.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

// Screen-space speech bubble with a multiline label and optional name tag. 
class GDChatBubble {
    static final GDChatBubble NONE = GDChatBubble("255;255;255", "");
    int background = 0;
    int tag = 0;
    dynamic message;
    dynamic title;
    dynamic lines;
    int x = 0;
    int y = 0;
    int width = 0;
    int height = 0;
    late GDRichText style;
    late GDRichText nameStyle;
    late List<GDGameLayer?> nameLayers;
    dynamic pixels;
    late List<int> heading;

    // Java field initializers run after the base constructor
    void initFieldsGDChatBubble() {
    
    
    this.message = "";
    this.title = "";
    this.lines = List<String?>.filled(0, null);
    this.x = 0;
    this.y = 0;
    this.width = 0;
    this.height = 0;
    this.style = GDRichText();
    this.nameStyle = GDRichText();
    this.nameLayers = List<GDGameLayer?>.filled(0, null);
    this.pixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.heading = jTagJavaArray('INT', List<int>.filled(0, 0));
    }
    

    GDChatBubble(String background, String tag) {
        this.initFieldsGDChatBubble();
        this.background = GDRichText.rgb(background);
        this.tag = (tag.isEmpty ? this.background : GDRichText.rgb(tag));
    }
    

    void update(int x, int y, dynamic message, dynamic title) {
        this.x = x;
        this.y = y;
        this.title = title;
        if (!(this.message == message)) {
            this.message = message;
            this.lines = JString.split(message, "\n", -1);
        }
    }
    

    void nameLayer(GDGameLayer layer) {
        if (this.nameLayers.length == 0 || !identical(this.nameLayers[0], layer)) {
            this.nameLayers = <GDGameLayer?>[layer];
        }
    }
    

    void paint(dynamic graphics, dynamic layer) {
        this.style.size = (this.lines.length > 4 ? 16 : 20);
        this.style.color = 0;
        final int w = JMath.maxInt(100, jint(layer.gdObject.width + 48));
        final int h = JMath.maxInt(60, jint(layer.gdObject.height + 36));
        final int px = jint(this.x - 32);
        final int py = jint(this.y - 24 - h);
        if (w != this.width || h != this.height) {
            this.width = w;
            this.height = h;
            this.pixels = jTagJavaArray('INT', List<int>.filled(jint(w * (h + 24)), 0));
            for (int row = 0; row < jint(h + 24); row++) {
                final int radius = JMath.maxInt(0, jint(10 - (JMath.minInt(row, jint(h - 1 - row)) as int)));
                final int inset = (row < h ? jint(10 - JMath.toInt32(JMath.sqrt((jint(100 - radius * radius)).toDouble()))) : 0);
                final int start = (row < h ? inset : 32);
                final int end = (row < h ? jint(w - inset) : jint(32 + h + 24 - row));
                for (int col = start; col < end; col++) {
                    this.pixels[row * w + col] = -16777216 | this.background;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, w, px, py, w, jint(h + 24), true);
        if (!this.title.isEmpty) {
            final int labelWidth = jint(15 + (this.title.length * 10 as int));
            if (this.heading.length != jint(labelWidth * 24)) {
                this.heading = jTagJavaArray('INT', List<int>.filled(jint(labelWidth * 24), 0));
                for (int i = 0; i < this.heading.length; i++) {
                    this.heading[i] = -16777216 | this.tag;
                }
            }
            graphics.drawRGB(this.heading, 0, labelWidth, jint(px - 3), jint(py - 15), labelWidth, 24, true);
            if (this.nameLayers.length != 0) {
                this.nameStyle.size = 15;
                this.nameStyle.color = 0xffffff;
                this.nameStyle.paint(graphics, (this.nameLayers[0] as dynamic), jint(px + 4), jint(py - 12));
            }
        }
        if (!this.style.paint(graphics, layer, jint(px + 24), jint(py + 18))) {
            this.fallback(graphics);
        }
    }
    

    void fallback(dynamic graphics) {
        final dynamic font = graphics.getFont();
        final int row = font.getHeight();
        int longest = font.stringWidth(this.title);
        for (String line in jiterate<String>(this.lines)) {
            longest = JMath.maxInt(longest, font.stringWidth(line));
        }
        final int left = jint(this.x - 32);
        final int top = jint(this.y - 24 - this.height);
        final int previous = graphics.getColor();
        graphics.setColor(this.background);
        graphics.fillRoundRect(left, top, jint(longest + 48), jint(row * (this.lines.length as int) + 36), 20, 20);
        for (int index = 0; index < 25; index++) {
            graphics.drawLine(this.x, jint(this.y - index), jint(this.x + index), jint(this.y - index));
        }
        graphics.setColor(0);
        for (int index = 0; index < this.lines.length; index++) {
            graphics.drawString((this.lines[index] as dynamic), jint(left + 24), jint(top + 18 + index * row), Graphics.LEFT | Graphics.TOP);
        }
        if (!this.title.isEmpty) {
            graphics.setColor(this.tag);
            graphics.fillRoundRect(jint(left - 3), jint(top - row ~/ 2), jint(font.stringWidth(this.title) + 16), jint(row + 6), 10, 10);
            graphics.setColor(0xffffff);
            graphics.drawString(this.title, jint(left + 4), jint(top - row ~/ 2 + 3), Graphics.LEFT | Graphics.TOP);
        }
        graphics.setColor(previous);
    }
}

