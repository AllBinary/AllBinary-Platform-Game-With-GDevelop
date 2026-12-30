// Generated Code Do Not Modify
package org.allbinary.game.layer;

import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;
using StringTools;
using jre.lang.JavaStringMethods;

// Screen-space speech bubble with a multiline label and optional name tag. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDChatBubble {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NONE = new GDChatBubble("255;255;255", "");
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NONE : GDChatBubble;
    private static function get_NONE() : GDChatBubble { ensureJavaStaticFields(); return jvalue_NONE; }
    public static var NONE(get, never) : GDChatBubble
    #else
    public static final NONE : GDChatBubble = new GDChatBubble("255;255;255", "")
    #end
    ;
    private final background : Int;
    private final tag : Int;
    private var message : String = "";
    private var title : String = "";
    private var lines : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private var x : Int = 0;
    private var y : Int = 0;
    private var width : Int = 0;
    private var height : Int = 0;
    public function new(background : String, tag : String) {
        this.background = GDRichText.rgb(background);
        this.tag = ((tag.length == 0) ? this.background : GDRichText.rgb(tag));
    }

    public function update(x : Int, y : Int, message : String, title : String) : Void {
        this.x = x;
        this.y = y;
        this.title = title;
        if (!(this.message == message)) {
            this.message = message;
            this.lines = jre.lang.JavaString.split(message, "\n", -1);
        }
    }

    private final style : GDRichText = new GDRichText();
    private final nameStyle : GDRichText = new GDRichText();
    private var nameLayers : haxe.ds.Vector<GDGameLayer> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    public function nameLayer(layer : GDGameLayer) : Void {
        if (this.nameLayers.length == 0 || this.nameLayers[0] != layer) {
            this.nameLayers = haxe.ds.Vector.fromArrayCopy(([layer] : Array<GDGameLayer>));
        }
    }

    private var pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var heading : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    public function paint(graphics : Graphics, layer : GDGameLayer) : Void {
        this.style.size = (this.lines.length > 4 ? 16 : 20);
        this.style.color = 0;
        final w : Int = jre.lang.JavaMath.max(100, layer.gdObject.width + 48);
        final h : Int = jre.lang.JavaMath.max(60, layer.gdObject.height + 36);
        final px : Int = this.x - 32;
        final py : Int = this.y - 24 - h;
        if (w != this.width || h != this.height) {
            this.width = w;
            this.height = h;
            this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...w * (h + 24)) 0]);
            for (row in 0...Std.int(h + 24)) {
                final radius : Int = jre.lang.JavaMath.max(0, cast (10 - jre.lang.JavaMath.imin(row, h - 1 - row)));
                final inset : Int = (row < h ? 10 - jre.lang.JavaMath.d2i(Math.sqrt(100 - radius * radius)) : 0);
                final start : Int = (row < h ? inset : 32);
                final end : Int = (row < h ? w - inset : 32 + h + 24 - row);
                for (col in start...end) {
                    this.pixels[row * w + col] = 0xff000000 | this.background;
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, w, px, py, w, h + 24, true);
        if (!(this.title.length == 0)) {
            final labelWidth : Int = 15 + this.title.length * 10;
            if (this.heading.length != labelWidth * 24) {
                this.heading = haxe.ds.Vector.fromArrayCopy([for (index in 0...labelWidth * 24) 0]);
                for (i in 0...this.heading.length) {
                    this.heading[i] = 0xff000000 | this.tag;
                }
            }
            graphics.drawRGB(this.heading, 0, labelWidth, px - 3, py - 15, labelWidth, 24, true);
            if (this.nameLayers.length != 0) {
                this.nameStyle.size = 15;
                this.nameStyle.color = 0xffffff;
                this.nameStyle.paint(graphics, this.nameLayers[0], px + 4, py - 12);
            }
        }
        if (!this.style.paint(graphics, layer, px + 24, py + 18)) {
            this.fallback(graphics);
        }
    }

    private function fallback(graphics : Graphics) : Void {
        final font : Font = graphics.getFont();
        final row : Int = font.getHeight();
        var longest : Int = font.stringWidth(this.title);
        for (jforeachN69238 in jre.lang.JavaIterable.of(this.lines)) {
            var line : String = jforeachN69238;
            longest = jre.lang.JavaMath.max(longest, font.stringWidth(line));
        }
        final left : Int = this.x - 32;
        final top : Int = this.y - 24 - this.height;
        final previous : Int = graphics.getColor();
        graphics.setColor(this.background);
        graphics.fillRoundRect(left, top, longest + 48, row * this.lines.length + 36, 20, 20);
        for (index in 0...25) {
            graphics.drawLine(this.x, this.y - index, this.x + index, this.y - index);
        }
        graphics.setColor(0);
        for (index in 0...this.lines.length) {
            graphics.drawString(this.lines[index], left + 24, top + 18 + index * row, Graphics.LEFT | Graphics.TOP);
        }
        if (!(this.title.length == 0)) {
            graphics.setColor(this.tag);
            graphics.fillRoundRect(left - 3, top - Std.int(row / 2), font.stringWidth(this.title) + 16, row + 6, 10, 10);
            graphics.setColor(0xffffff);
            graphics.drawString(this.title, left + 4, top - Std.int(row / 2) + 3, Graphics.LEFT | Graphics.TOP);
        }
        graphics.setColor(previous);
    }

}

