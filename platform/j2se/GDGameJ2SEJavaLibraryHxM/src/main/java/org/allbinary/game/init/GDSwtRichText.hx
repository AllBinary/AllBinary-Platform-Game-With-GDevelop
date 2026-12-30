// Generated Code Do Not Modify
package org.allbinary.game.init;

//import java.awt.BasicStroke;
//import java.awt.Color;
//import java.awt.Font;
//import java.awt.Graphics2D;
//import java.awt.RenderingHints;
//import java.awt.Shape;
//import java.awt.font.FontRenderContext;
//import java.awt.font.LineBreakMeasurer;
//import java.awt.font.TextAttribute;
//import java.awt.font.TextLayout;
//import java.awt.geom.AffineTransform;
//import java.awt.image.BufferedImage;
//import java.awt.image.DataBufferInt;
//import java.text.AttributedString;
import jre.util.ArrayList;
import jre.util.Locale;
//import java.util.Objects;
import jre.util.WeakHashMap;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layer.GDRichText_Renderer;
using StringTools;
using jre.lang.JavaStringMethods;

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.init) class GDSwtRichText extends GDRichText_Renderer {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_CONTEXT = new FontRenderContext(new AffineTransform(), true, true);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_CONTEXT : FontRenderContext;
    private static function get_CONTEXT() : FontRenderContext { ensureJavaStaticFields(); return jvalue_CONTEXT; }
    private static var CONTEXT(get, never) : FontRenderContext
    #else
    private static final CONTEXT : FontRenderContext = new FontRenderContext(new AffineTransform(), true, true)
    #end
    ;
    private final cache : WeakHashMap<GDRichText, GDSwtRichText_Frame>;
    private static function parse(source : String, base : GDRichText, spans : ArrayList<GDSwtRichText_Span>) : String {
        final stack : ArrayList<GDSwtRichText_Span> = new ArrayList();
        final plain : jre.lang.StringBuilder = new jre.lang.StringBuilder();
        var current : GDSwtRichText_Span = new GDSwtRichText_Span(base);
        {
            var i : Int = 0;
            while (i < source.length) {
                // continue skips the update below
            final ch : Int = source.charCodeAt(i);
            if (base.markup && ch == "[".code) {
                final end : Int = source.indexOf(String.fromCharCode("]".code), i + 1);
                if (end > i) {
                    final tag : String = source.substring(i + 1, end);
                    final close : Bool = StringTools.startsWith(tag, "/") && !stack.isEmpty();
                    final next : GDSwtRichText_Span = (close ? new GDSwtRichText_Span(stack.get(stack.size() - 1)) : new GDSwtRichText_Span(current));
                    if (close || next.apply(tag)) {
                        current.end = plain.length();
                        if (current.end > current.begin) {
                            spans.add(current);
                        }
                        if (close) {
                            stack.remove(stack.size() - 1);
                        } else {
                            stack.add(current);
                        }
                        current = next;
                        current.begin = plain.length();
                        i = end;
                        { i++; continue; }
                    }
                }
            }
            if (ch != "\r".code) {
                plain.appendChar(ch);
            }
                i++;
            }
        }
        current.end = plain.length();
        if (current.end > current.begin) {
            spans.add(current);
        }
        return Std.string(plain);
    }

    public override function paint(style : GDRichText, graphics : Graphics, layer : GDGameLayer, x : Int, y : Int) : Bool {
        final content : String = layer.Text();
        final signature : Int = Objects.hash(style.family, style.align, style.size, style.color, style.wrap, style.shadow, style.shadowColor, style.outline, style.outlineWidth, style.distance, style.direction);
        var frame : GDSwtRichText_Frame = this.cache.get(style);
        if (frame == null || frame.signature != signature || !jre.lang.JavaObject.equals(frame.source, content)) {
            frame = new GDSwtRichText_Frame(style, content, signature);
            this.cache.put(style, frame);
            layer.setTextGeometry(frame.width, frame.height);
        }
        final alpha : Int = jre.lang.JavaMath.min(255, jre.lang.JavaMath.imax(0, jre.lang.JavaNumber.toInt(layer.gdObject.opacity)));
        if (alpha > 0) {
            var pixels : haxe.ds.Vector<Int> = null;
            if (alpha == 255) {
                pixels = frame.pixels;
            } else {
                pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...frame.pixels.length) 0]);
                for (i in 0...pixels.length) {
                    final rgba : Int = frame.pixels[i];
                    pixels[i] = ((Std.int(((rgba >>> 24) * alpha) / 255)) << 24) | (rgba & 0xffffff);
                }
            }
            graphics.drawRGB(pixels, 0, frame.width, x, y, frame.width, frame.height, true);
        }
        return true;
    }

    public function new() {
        super();
        this.cache = new WeakHashMap();
    }
}

