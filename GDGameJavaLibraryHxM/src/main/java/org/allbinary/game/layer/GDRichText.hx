// Generated Code Do Not Modify
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;

// Text properties used by BBText and label-effect events. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.layer) class GDRichText {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NONE = new GDRichText();
            jvalue_renderer = new GDRichText_Renderer();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NONE : GDRichText;
    private static function get_NONE() : GDRichText { ensureJavaStaticFields(); return jvalue_NONE; }
    public static var NONE(get, never) : GDRichText
    #else
    public static final NONE : GDRichText = new GDRichText()
    #end
    ;
    #if cpp
    private static var jvalue_renderer : GDRichText_Renderer;
    private static function get_renderer() : GDRichText_Renderer { ensureJavaStaticFields(); return jvalue_renderer; }
    private static function set_renderer(v : GDRichText_Renderer) : GDRichText_Renderer { ensureJavaStaticFields(); return jvalue_renderer = v; }
    private static var renderer(get, set) : GDRichText_Renderer
    #else
    private static var renderer : GDRichText_Renderer = new GDRichText_Renderer()
    #end
    ;
    public static function install(renderer : GDRichText_Renderer) : Void {
        GDRichText.renderer = renderer;
    }

    public var markup : Bool = false;
    public var family : String = "Arial";
    public var align : String = "left";
    public var size : Int = 24;
    public var fontScale : Float = 1.0;
    public var fontPixels : Float = 24.0;
    public var naturalWrap : Float = 0.0;
    public function refreshDimensions() : Void {
        this.size = jre.lang.JavaMath.imax(1, (jre.lang.JavaMath.roundD(this.fontPixels * this.fontScale)).low);
        this.wrap = jre.lang.JavaMath.imax(0, (jre.lang.JavaMath.roundD(this.naturalWrap * this.fontScale)).low);
    }

    public var wrap : Int = 0;
    public var color : Int = 0xffffff;
    public var outline : Int = 0;
    public var outlineWidth : Int = 0;
    public var shadow : Bool = false;
    public var shadowColor : Int = 0;
    public var distance : Int = 0;
    public var direction : Float = 0.0;
    public var drawnLines : Int = 0;
    public var drawnStyles : Int = 0;
    public function configure(font : String, alignment : String, fontSize : Int, color : Int, width : Int) : Void {
        this.markup = true;
        this.family = font;
        this.align = alignment;
        this.size = fontSize;
        this.fontPixels = fontSize;
        this.naturalWrap = width;
        this.color = color;
        this.wrap = width;
    }

    public function configureOutlined(alignment : String, fontSize : Int, color : Int, width : Int, strokeColor : String, strokeWidth : Int) : Void {
        this.configure(this.family, alignment, fontSize, color, width);
        this.markup = false;
        this.outline = GDRichText.rgb(strokeColor);
        this.outlineWidth = strokeWidth;
    }

    public static function rgb(value : String) : Int {
        if (StringTools.startsWith(value, "#")) {
            return jre.lang.Integer.parseInt(value.substring(1), 16);
        }
        final first : Int = value.indexOf(String.fromCharCode(";".code));
        final last : Int = value.lastIndexOf(String.fromCharCode(";".code));
        if (first <= 0 || first == last) {
            throw new IllegalArgumentException(value);
        }
        return (jre.lang.Integer.parseInt(value.substring(0, first)) << 16) | (jre.lang.Integer.parseInt(value.substring(first + 1, last)) << 8) | jre.lang.Integer.parseInt(value.substring(last + 1));
    }

    public function paint(graphics : Graphics, layer : GDGameLayer, x : Int, y : Int) : Bool {
        return GDRichText.renderer.paint(this, graphics, layer, x, y);
    }

    public function new() {
    }
}

