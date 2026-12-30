// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.ArrayList;
import jre.util.Arrays;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

// Additive colored lights with a polar depth buffer for polygon shadows. 
#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.layer) class GDLightMap {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NONE = new GDLightMap();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NONE : GDLightMap;
    private static function get_NONE() : GDLightMap { ensureJavaStaticFields(); return jvalue_NONE; }
    public static var NONE(get, never) : GDLightMap
    #else
    public static final NONE : GDLightMap = new GDLightMap()
    #end
    ;
    private static final RAYS : Int = 1024;
    private static final ANGLE : Float = jre.lang.JavaNumber.divide(2 * Math.PI, GDLightMap.RAYS);
    private final lights : ArrayList<GDLightMap_Light> = new ArrayList();
    private final obstacles : ArrayList<GDLightMap_Obstacle> = new ArrayList();
    private var pixels : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var colors : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    private var width : Int;
    private var height : Int;
    private var ambient : Int = 0;
    private var ready : Bool = false;
    // synchronized
    public function reset() : Void {
        this.ready = false;
        this.lights.clear();
        this.obstacles.clear();
        this.width = 0;
    }

    public function initialized() : Bool {
        return this.width > 0;
    }

    public function begin(width : Int, height : Int, red : Int, green : Int, blue : Int) : Void {
        this.width = width;
        this.height = height;
        this.ambient = (red << 16) | (green << 8) | blue;
        this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
        this.colors = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
    }

    // throws Exception
    public function addLight(layers : BasicArrayList, radius : Int, red : Int, green : Int, blue : Int, texture : String) : Void {
        for (i in 0...layers.size()) {
            final layer : GDGameLayer = (cast layers.get(i) : GDGameLayer);
            if (this.lights.isEmpty()) {
                layer.lightMap = this;
            }
            this.lights.add(new GDLightMap_Light(layer, radius, red, green, blue, texture));
        }
    }

    public function addObstacle(layers : BasicArrayList, width : Float, height : Float, points : haxe.ds.Vector<Float>) : Void {
        for (i in 0...layers.size()) {
            this.obstacles.add(new GDLightMap_Obstacle((cast layers.get(i) : GDGameLayer), width, height, points));
        }
    }

    public function finish() : Void {
        this.ready = true;
    }

    // synchronized
    public function paint(graphics : Graphics) : Void {
        if (!this.ready || this.width == 0 || !GDCameraProjection.getInstance().readFrame(graphics, this.pixels, this.width, this.height)) {
            return;
        }
        Arrays.fill(this.colors, this.ambient);
        for (jforeachN67748 in jre.lang.JavaIterable.of(this.obstacles)) {
            var obstacle : GDLightMap_Obstacle = jforeachN67748;
            obstacle.update();
        }
        for (jforeachN67820 in jre.lang.JavaIterable.of(this.lights)) {
            var light : GDLightMap_Light = jforeachN67820;
            if (!light.layer.isVisible() || !light.layer.sceneLayerVisible) {
                continue;
            }
            final radius : Int = light.radius;
            Arrays.fill(light.reach, radius * radius);
            for (jforeachN68011 in jre.lang.JavaIterable.of(this.obstacles)) {
                var obstacle : GDLightMap_Obstacle = jforeachN68011;
                if (obstacle.layer.isVisible() && obstacle.layer.sceneLayerVisible) {
                    light.shadow(obstacle.world);
                }
            }
            final cx : Int = light.layer.getXP();
            final cy : Int = light.layer.getYP();
            final angle : Int = (light.textured ? light.layer.gdObject.Angle() : 0);
            final cos : Float = Math.cos(((angle) * Math.PI / 180));
            final sin : Float = Math.sin(((angle) * Math.PI / 180));
            final right : Int = jre.lang.JavaMath.min(cx + radius, this.width);
            final bottom : Int = jre.lang.JavaMath.min(cy + radius, this.height);
            final left : Int = jre.lang.JavaMath.imax(0, cx - radius);
            for (y in jre.lang.JavaMath.imax(0, cy - radius)...bottom) {
                final dy : Int = y - cy;
                var index : Int = y * this.width + left;
                var sample : Int = (dy + radius) * radius * 2 + left - cx + radius;
                {
                    var x : Int = left;
                    while (x < right) {
                        // continue skips the update below
                    final dx : Int = x - cx;
                    var rgb : Int = 0;
                    if (angle == 0) {
                        rgb = light.tint[sample];
                    } else {
                        final u : Int = radius + (jre.lang.JavaMath.roundD(dx * cos + dy * sin)).low;
                        final v : Int = radius + (jre.lang.JavaMath.roundD(dy * cos - dx * sin)).low;
                        if (u < 0 || v < 0 || u >= radius * 2 || v >= radius * 2) {
                            { x++; index++; sample++; continue; }
                        }
                        rgb = light.tint[v * radius * 2 + u];
                    }
                    if (rgb == 0 || dx * dx + dy * dy > light.reach[light.ray[sample]]) {
                        { x++; index++; sample++; continue; }
                    }
                    final old : Int = this.colors[index];
                    this.colors[index] = jre.lang.JavaNumber.toInt((jre.lang.JavaMath.imin(255, (old >> 16) + (rgb >> 16)) << 16) | (jre.lang.JavaMath.imin(255, ((old >> 8) & 255) + ((rgb >> 8) & 255)) << 8) | jre.lang.JavaMath.imin(255, (old & 255) + (rgb & 255)));
                        x++;
                        index++;
                        sample++;
                    }
                }
            }
        }
        for (index in 0...this.pixels.length) {
            final pixel : Int = this.pixels[index];
            final color : Int = this.colors[index];
            this.pixels[index] = 0xff000000 | ((Std.int((pixel >> 16 & 255) * (color >> 16) / 255)) << 16) | ((Std.int((pixel >> 8 & 255) * (color >> 8 & 255) / 255)) << 8) | Std.int((pixel & 255) * (color & 255) / 255);
        }
        graphics.drawRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height, false);
    }

    public function new() {
    }
}

