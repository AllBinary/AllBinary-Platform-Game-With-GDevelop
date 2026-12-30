// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.ArrayList;
import jre.util.Arrays;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.allbinary.util.BasicArrayList;
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.layer) class GDLightMap_Light {
    public final layer : GDGameLayer;
    public final textured : Bool;
    public final radius : Int;
    public final tint : haxe.ds.Vector<Int>;
    public final ray : haxe.ds.Vector<Int>;
    public final reach : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...GDLightMap.RAYS) 0.0]);
    public final dx : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...GDLightMap.RAYS) 0.0]);
    public final dy : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...GDLightMap.RAYS) 0.0]);
    public function new(layer : GDGameLayer, radius : Int, red : Int, green : Int, blue : Int, texture : String) {
        this.layer = layer;
        this.textured = !(texture.length == 0);
        this.radius = radius;
        final side : Int = radius * 2;
        this.tint = haxe.ds.Vector.fromArrayCopy([for (index in 0...side * side) 0]);
        this.ray = haxe.ds.Vector.fromArrayCopy([for (index in 0...side * side) 0]);
        var width : Int = 1;
        var height : Int = 1;
        var source : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy(([-1] : Array<Int>));
        if (!(texture.length == 0)) {
            final image : Image = GDWorldImage.load(texture);
            width = image.getWidth();
            height = image.getHeight();
            source = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
            image.getRGB(source, 0, width, 0, 0, width, height);
        }
        for (i in 0...GDLightMap.RAYS) {
            this.dx[i] = Math.cos(i * GDLightMap.ANGLE);
            this.dy[i] = Math.sin(i * GDLightMap.ANGLE);
        }
        for (y in 0...side) {
            for (x in 0...side) {
                final index : Int = y * side + x;
                final distance : Float = jre.lang.JavaNumber.toFloat(jre.lang.JavaMath.hypot(x - radius, y - radius)
            );
                if (distance >= radius) {
                    continue;
                }
                final angle : Float = Math.atan2(y - radius, x - radius);
                this.ray[index] = (((jre.lang.JavaNumber.toInt(((jre.lang.JavaMath.roundD(angle/ jre.lang.JavaNumber.toFloat(GDLightMap.ANGLE))).low & (GDLightMap.RAYS - 1)))) << 16) >> 16);
                final pixel : Int = source[(jre.lang.JavaMath.idiv(y * height, side)) * width + jre.lang.JavaMath.idiv(x * width, side)];
                final strength : Float = (1.0 - distance / radius) * (pixel >>> 24) * (pixel & 255) / 65025.0;
                this.tint[index] = (jre.lang.JavaMath.d2i((red * strength)) << 16) | (jre.lang.JavaMath.d2i((green * strength)) << 8) | jre.lang.JavaMath.d2i((blue * strength));
            }
        }
    }

    public function shadow(points : haxe.ds.Vector<Float>) : Void {
        final x : Int = this.layer.getXP();
        final y : Int = this.layer.getYP();
        {
            var i : Int = 0;
            while (i < points.length) {
                // continue skips the update below
            final j : Int = jre.lang.JavaMath.irem((i + 2), points.length);
            final ax : Float = points[i] - x;
            final ay : Float = points[i + 1] - y;
            final ex : Float = points[j] - points[i];
            final ey : Float = points[j + 1] - points[i + 1];
            final cross : Float = ax * ey - ay * ex;
            for (rayIndex in 0...GDLightMap.RAYS) {
                final determinant : Float = this.dx[rayIndex] * ey - this.dy[rayIndex] * ex;
                if (jre.lang.JavaMath.dabs(determinant) < 0.000001) {
                    continue;
                }
                final distance : Float = cross / determinant;
                if (distance < 0.0 || distance * distance >= this.reach[rayIndex]) {
                    continue;
                }
                final position : Float = (ax * this.dy[rayIndex] - ay * this.dx[rayIndex]) / determinant;
                if (position >= 0.0 && position <= 1.0) {
                    this.reach[rayIndex] = distance * distance;
                }
            }
                i += 2;
            }
        }
    }

}

