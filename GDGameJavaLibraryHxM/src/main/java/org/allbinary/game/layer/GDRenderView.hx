// Generated Code Do Not Modify
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import org.allbinary.game.canvas.GDProjectEditor;

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDRenderView {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDRenderView();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDRenderView;
    private static function get_EMPTY() : GDRenderView { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDRenderView
    #else
    public static final EMPTY : GDRenderView = new GDRenderView()
    #end
    ;
    private var layers : AllBinaryGameLayerManager = AllBinaryGameLayerManager.getNullInstance();
    public var left : Int = 0;
    public var top : Int = 0;
    private var width : Int = 0;
    private var height : Int = 0;
    private var excluded : String = "";
    private var projectPart : String = "";
    public function showProject(part : String, width : Int, height : Int) : Void {
        this.width = width;
        this.height = height;
        this.projectPart = part;
    }

    public function capture(layers : AllBinaryGameLayerManager, left : Int, top : Int, width : Int, height : Int, excluded : String) : Void {
        this.layers = layers;
        this.left = left;
        this.top = top;
        this.width = width;
        this.height = height;
        this.excluded = excluded;
    }

    // throws Exception
    public function paint(graphics : Graphics, x : Int, y : Int, width : Int, height : Int) : Bool {
        if (this.projectPart.length > 0) {
            final color : Int = graphics.getColor();
            GDProjectEditor.getInstance().paintPart(graphics, this.projectPart, x, y, this.width, this.height);
            graphics.setColor(color);
            return true;
        }
        if (this.width <= 0 || this.height <= 0 || width <= 0 || height <= 0) {
            return false;
        }
        final clipX : Int = graphics.getClipX();
        final clipY : Int = graphics.getClipY();
        final clipW : Int = graphics.getClipWidth();
        final clipH : Int = graphics.getClipHeight();
        if (x >= clipX + clipW || y >= clipY + clipH || x + width <= clipX || y + height <= clipY) {
            return true;
        }
        final projection : GDCameraProjection = GDCameraProjection.getInstance();
        final saved : Int = projection.clipViewport(graphics, x, y, width, height);
        var mapped : Bool = false;
        var jfin_N67258 : Int = 0; var jfinExc_N67258 : Dynamic = null; var jfinRet_N67258 : Bool = false;
        do {
            try {
            {
            mapped = projection.viewport(graphics, x, y, width / this.width, height / this.height);
            if (!mapped) {
                { jfinRet_N67258 = false; jfin_N67258 = 2; break; }
            }
            {
                var i : Int = jre.lang.JavaNumber.toInt(this.layers.getSize() - 1);
                while (i >= 0) {
                    // continue skips the update below
                if (!(Std.isOfType(this.layers.getLayerAt(i), GDGameLayer))) {
                    { i--; continue; }
                }
                final item : GDGameLayer = (cast this.layers.getLayerAt(i) : GDGameLayer);
                if (!item.isVisible() || item.isDestroyed() || item.renderView != GDRenderView.EMPTY || (this.excluded == item.gdObject.name)) {
                    { i--; continue; }
                }
                item.paintView(graphics, this.left, this.top, true);
                    i--;
                }
            }
        }
            } catch (jfinx_N67258 : Dynamic) { jfin_N67258 = 1; jfinExc_N67258 = jfinx_N67258; }
        } while (false);
        {
            if (mapped) {
                projection.transform(graphics, 1.0);
            }
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH);
        }
        if (jfin_N67258 == 1) throw jfinExc_N67258;
        if (jfin_N67258 == 2) return jfinRet_N67258;
        return true;
    }

    public function new() {
    }
}

