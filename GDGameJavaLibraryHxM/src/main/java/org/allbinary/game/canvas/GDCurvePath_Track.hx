// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.util.ArrayList;
import jre.util.HashMap;
import jre.util.WeakHashMap;
import org.allbinary.game.layer.GDGameLayer;
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.canvas) class GDCurvePath_Track {
    public final points : ArrayList<haxe.ds.Vector<Float>> = new ArrayList();
    public var length : Float = 0.0;
    public var x : Float = 0.0;
    public var y : Float = 0.0;
    public var cx : Float = 0.0;
    public var cy : Float = 0.0;
    public function add(x : Float, y : Float) : Void {
        if (!this.points.isEmpty()) {
            this.length += jre.lang.JavaNumber.toInt(jre.lang.JavaMath.hypot(x - this.x, y - this.y)
            );
        }
        this.x = x;
        this.y = y;
        this.points.add(haxe.ds.Vector.fromArrayCopy(([x, y, this.length] : Array<Float>)));
    }

    public function cubic(a : Float, b : Float, c : Float, d : Float, e : Float, f : Float) : Void {
        final startX : Float = this.x;
        final startY : Float = this.y;
        for (i in 1...48 + 1) {
            final t : Float = i / 48.0;
            final u : Float = 1.0 - t;
            this.add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f);
        }
        this.cx = c;
        this.cy = d;
    }

    public function parse(svg : String) : Void {
        var index : Int = 0;
        var mode : Int = "M".code;
        final values : haxe.ds.Vector<Float> = haxe.ds.Vector.fromArrayCopy([for (index in 0...6) 0.0]);
        var count : Int = 0;
        while (index < svg.length) {
            final first : Int = svg.charCodeAt(index);
            if (StringTools.isSpace(String.fromCharCode(first), 0) || first == ",".code) {
                index++;
                continue;
            }
            if (Character.isLetter(first)) {
                mode = first;
                index++;
                if (mode == "z".code || mode == "Z".code) {
                    this.add(this.points.get(0)[0], this.points.get(0)[1]);
                }
                continue;
            }
            final start : Int = index;
            if (first == "-".code || first == "+".code) {
                index++;
            }
            while (index < svg.length && (svg.charCodeAt(index) >= "0".code && svg.charCodeAt(index) <= "9".code)) {
                index++;
            }
            if (index < svg.length && svg.charCodeAt(index) == ".".code) {
                index++;
                while (index < svg.length && (svg.charCodeAt(index) >= "0".code && svg.charCodeAt(index) <= "9".code)) {
                    index++;
                }
            }
            final base : Float = (Character.isLowerCase(mode) ? ((count % 2 == 0 ? this.x : this.y)) : 0);
            { var jta_N68086 = values; var jti_N68086 : Int = count++; jta_N68086[jti_N68086] = base + Std.parseFloat(svg.substring(start, index)); };
            switch (String.fromCharCode(mode).toUpperCase().charCodeAt(0)) {
                case switchValue if (switchValue == "M".code || switchValue == "L".code):
                    if (count == 2) {
                        this.add(values[0], values[1]);
                        count = 0;
                    }
                    
                case switchValue if (switchValue == "C".code):
                    if (count == 6) {
                        this.cubic(values[0], values[1], values[2], values[3], values[4], values[5]);
                        count = 0;
                    }
                    
                case switchValue if (switchValue == "S".code):
                    if (count == 4) {
                        this.cubic(2.0 * this.x - this.cx, 2.0 * this.y - this.cy, values[0], values[1], values[2], values[3]);
                        count = 0;
                    }
                    
                default:
                    throw new IllegalArgumentException("Unsupported SVG command " + String.fromCharCode(mode));
            }
        }
        if (count != 0 || this.length == 0) {
            throw new IllegalArgumentException("Incomplete SVG path");
        }
    }

    public function new() {
    }
}

