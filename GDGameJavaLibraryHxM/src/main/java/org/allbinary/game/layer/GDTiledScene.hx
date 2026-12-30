// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.HashMap;
import jre.util.Arrays;
import javax.microedition.lcdui.Image;

// Projects the imported Tiled layers and per-cell animation sequences. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.layer) class GDTiledScene {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_EMPTY = new GDTiledScene();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_EMPTY : GDTiledScene;
    private static function get_EMPTY() : GDTiledScene { ensureJavaStaticFields(); return jvalue_EMPTY; }
    public static var EMPTY(get, never) : GDTiledScene
    #else
    public static final EMPTY : GDTiledScene = new GDTiledScene()
    #end
    ;
    private var maps : HashMap<String, GDTiledScene_MapData> = new HashMap();
    private var atlas : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var frame : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var stride : Int = 0;
    private var width : Int = 0;
    private var height : Int = 0;
    private var fps : Float;
    private var elapsed : Float = 0.0;
    private var lastIndex : Int = -1;
    private var lastMode : String = "";
    private var lastFile : String = "";
    private var lastFrame : Int = -1;
    public var tick : Int = 0;
    public var file : String = "";
    public var mode : String = "";
    public var index : Int;
    public var speed : Float;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GDTiledScene);
        if (args.length == 0) {
            this._newGDTiledScene0();
        }
        else if (args.length == 5) {
            final file : String = args[0];
            final mode : String = args[1];
            final index : Int = args[2];
            final fps : Float = args[3];
            final speed : Float = args[4];
            this._newGDTiledScene1(file, mode, index, fps, speed);
        }
    }

    private function _newGDTiledScene0() : Void {
    }

    private function _newGDTiledScene1(file : String, mode : String, index : Int, fps : Float, speed : Float) : Void {
        this.file = file;
        this.mode = mode;
        this.index = index;
        this.fps = fps;
        this.speed = speed;
    }

    // throws Exception
    public function add(file : String, texture : String, w : Int, h : Int, tileSize : Int, animated : Bool, layers : haxe.ds.Vector<String>) : Void {
        if (this.atlas.length == 0) {
            final source : Image = GDWorldImage.load(texture);
            this.stride = source.getWidth();
            this.atlas = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.stride * source.getHeight()) 0]);
            source.getRGB(this.atlas, 0, this.stride, 0, 0, this.stride, source.getHeight());
            this.width = w;
            this.height = h;
            this.frame = haxe.ds.Vector.fromArrayCopy([for (index in 0...w * h) 0]);
        }
        if (this.width != w || this.height != h) {
            throw new IllegalArgumentException("Inconsistent map size " + file);
        }
        this.maps.put(file, new GDTiledScene_MapData(tileSize, animated, layers));
    }

    public function update(image : GDWorldImage, milliseconds : haxe.Int64) : Void {
        final map : GDTiledScene_MapData = this.maps.get(this.file);
        if (map == null) {
            throw new IllegalArgumentException("Unknown Tiled map " + this.file);
        }
        if (map.animated && this.speed > 0.0 && this.fps > 0.0) {
            this.elapsed += jre.lang.JavaNumber.toFloat(jre.lang.JavaNumber.toFloat(milliseconds)) *0.001 * this.fps * this.speed;
            final frames : Int = jre.lang.JavaMath.d2i(this.elapsed);
            this.tick += frames;
            this.elapsed -= frames;
        }
        if (this.tick == this.lastFrame && this.index == this.lastIndex && (this.mode == this.lastMode) && (this.file == this.lastFile)) {
            return;
        }
        Arrays.fill(this.frame, 0);
        for (i in 0...map.layers.length) {
            final layer : haxe.ds.Vector<Int> = map.layers[i];
            if ((("index" == this.mode) ? i != this.index : ("visible" == this.mode) && layer[0] == 0)) {
                continue;
            }
            final size : Int = map.tileSize;
            var offset : Int = 1;
            while (offset < layer.length) {
                final x : Int = layer[offset++];
                final y : Int = layer[offset++];
                final flags : Int = layer[offset++];
                final count : Int = layer[offset++];
                final sample : Int = jre.lang.JavaNumber.toInt(offset + jre.lang.JavaMath.floorMod(this.tick, count)
             * 2);
                final u : Int = layer[sample];
                final v : Int = layer[sample + 1];
                offset += count * 2;
                for (dy in 0...size) {
                    if (y + dy < 0 || y + dy >= this.height) {
                        continue;
                    }
                    final iy : Int = ((flags & 2) == 0 ? dy : size - 1 - dy);
                    for (dx in 0...size) {
                        if (x + dx < 0 || x + dx >= this.width) {
                            continue;
                        }
                        final ix : Int = ((flags & 4) == 0 ? dx : size - 1 - dx);
                        final pixel : Int = ((flags & 1) == 0 ? this.atlas[(v + iy) * this.stride + u + ix] : this.atlas[(v + ix) * this.stride + u + iy]);
                        if (pixel >>> 24 != 0) {
                            this.frame[(y + dy) * this.width + x + dx] = pixel;
                        }
                    }
                }
            }
        }
        this.lastFrame = this.tick;
        this.lastIndex = this.index;
        this.lastMode = this.mode;
        this.lastFile = this.file;
        image.setFrame(this.frame);
    }

}

