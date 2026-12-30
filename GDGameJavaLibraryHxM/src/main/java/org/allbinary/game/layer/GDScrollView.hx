// Generated Code Do Not Modify
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;

// A vertical ScrollableText surface with a fixed track and a draggable thumb. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
class GDScrollView {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDScrollView();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDScrollView;
    private static function get_EMPTY() : GDScrollView { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDScrollView
    #else
    public static final EMPTY : GDScrollView = new GDScrollView()
    #end
    ;
    private var width : Int;
    private var height : Int;
    private var track : Int;
    private var thumb : Int;
    private var stride : Int;
    private var limit : Int;
    private var pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var view : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var pointer : Int = -1;
    private var start : Int = 0;
    private var initial : Int = 0;
    private var thumbDrag : Bool = false;
    private var page : Bool = false;
    private var offset : Int = 0;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDScrollView);
        if (args.length == 0) {
            this._newGDScrollView0();
        }
        else if (args.length == 5) {
            final asset : String = args[0];
            final width : Int = args[1];
            final height : Int = args[2];
            final track : Int = args[3];
            final thumb : Int = args[4];
            this._newGDScrollView1(asset, width, height, track, thumb);
        }
    }

    private function _newGDScrollView0() : Void {
    }

    private function _newGDScrollView1(asset : String, width : Int, height : Int, track : Int, thumb : Int) : Void {
        final atlas : Image = GDWorldImage.load(asset);
        this.width = width;
        this.height = height;
        this.track = track;
        this.thumb = thumb;
        this.stride = atlas.getWidth();
        this.limit = jre.lang.JavaNumber.toInt(atlas.getHeight() - height);
        if (this.limit < 0 || this.stride < width + track || thumb > height) {
            throw new IllegalArgumentException(asset);
        }
        this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.stride * atlas.getHeight()) 0]);
        this.view = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
        atlas.getRGB(this.pixels, 0, this.stride, 0, 0, this.stride, atlas.getHeight());
    }

    public function position() : Int {
        return this.offset;
    }

    public function range() : Int {
        return this.limit;
    }

    private function thumbY(position : Int) : Int {
        return (this.limit == 0 ? 0 : jre.lang.JavaMath.roundF(position * (this.height - this.thumb) / this.limit));
    }

    public function drag(id : Int, x : Int, y : Int, currentY : Int, released : Bool) : Void {
        if (this.limit == 0 || x < 0 || y < 0 || x >= this.width || y >= this.height) {
            return;
        }
        if (this.pointer == -1) {
            this.pointer = id;
            this.initial = this.offset;
            this.start = y;
            this.thumbDrag = this.track > 0 && x >= this.width - this.track;
            final top : Int = this.thumbY(this.offset);
            this.page = this.thumbDrag && (y < top || y >= top + this.thumb);
        }
        if (this.pointer != id) {
            return;
        }
        if (this.page) {
            if (released) {
                this.offset = (currentY < this.thumbY(this.initial) ? 0 : this.limit);
            }
        } else {
            final delta : Int = currentY - this.start;
            final change : Int = (this.thumbDrag ? jre.lang.JavaMath.roundF(delta * this.limit/ jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.imax(1, this.height - this.thumb))) : -delta);
            this.offset = jre.lang.JavaMath.max(0, jre.lang.JavaMath.imin(this.limit, this.initial + change));
        }
        if (released) {
            this.pointer = -1;
        }
    }

    public function end() : Void {
        this.pointer = -1;
    }

    public function paint(graphics : Graphics, x : Int, y : Int) : Void {
        final position : Int = this.offset;
        final top : Int = this.thumbY(position);
        final textWidth : Int = this.width - this.track;
        for (row in 0...this.height) {
            final dest : Int = row * this.width;
            haxe.ds.Vector.blit(this.pixels, (position + row) * this.stride, this.view, dest, textWidth);
            if (this.track == 0) {
                continue;
            }
            haxe.ds.Vector.blit(this.pixels, row * this.stride + textWidth, this.view, dest + textWidth, this.track);
            if (row >= top && row < top + this.thumb) {
                final start : Int = (row - top) * this.stride + this.width;
                for (col in 0...this.track) {
                    final color : Int = this.pixels[start + col];
                    if ((color >>> 24) > 127) {
                        this.view[dest + textWidth + col] = color;
                    }
                }
            }
        }
        graphics.drawRGB(this.view, 0, this.width, x, y, this.width, this.height, true);
    }

}

