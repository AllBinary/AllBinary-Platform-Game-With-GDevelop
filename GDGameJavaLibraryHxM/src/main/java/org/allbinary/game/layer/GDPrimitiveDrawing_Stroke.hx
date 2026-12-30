/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.ArrayList;
import jre.util.Arrays;
import javax.microedition.lcdui.Graphics;
import org.allbinary.animation.Animation;
import org.allbinary.animation.vector.ARectangleFilledAnimation;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.CircularIndexUtil;

@:allow(org.allbinary.game.layer) class GDPrimitiveDrawing_Stroke extends Animation {
    public var x1 : Int = 0;
    public var y1 : Int = 0;
    public var x2 : Int = 0;
    public var y2 : Int = 0;
    public var size : Int = 0;
    public var fill : Int = 0;
    public var outline : Int = 0;
    public var thickness : Int = 0;
    public var opacity : Int = 0;
    public var circle : Bool = false;
    public var rectangle : Bool = false;
    public var outlineAlpha : Int = 0;
    private function paintWithOutline(graphics : Graphics, ax : Int, ay : Int, bx : Int, by : Int) : Void {
        final sizeRadius : Float = (this.rectangle ? 0 : ((this.circle ? this.size : this.size * 0.5)));
        final extent : Int = jre.lang.JavaMath.d2i(Math.fceil(sizeRadius)) + this.thickness;
        final minX : Int = jre.lang.JavaMath.imin(ax, bx);
        final minY : Int = jre.lang.JavaMath.imin(ay, by);
        final maxX : Int = jre.lang.JavaMath.imax(ax, bx);
        final maxY : Int = jre.lang.JavaMath.imax(ay, by);
        final left : Int = jre.lang.JavaMath.max(graphics.getClipX(), minX - extent);
        final top : Int = jre.lang.JavaMath.max(graphics.getClipY(), minY - extent);
        final right : Int = jre.lang.JavaMath.min(graphics.getClipX() + graphics.getClipWidth(), maxX + extent + 1);
        final bottom : Int = jre.lang.JavaMath.min(graphics.getClipY() + graphics.getClipHeight(), maxY + extent + 1);
        final width : Int = right - left;
        final height : Int = bottom - top;
        if (width <= 0 || height <= 0) {
            return;
        }
        if (this.pixels.length < width * height) {
            this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
        }
        final inside : Int = (this.fill < 0 ? 0 : (this.opacity << 24) | (this.fill & 0xffffff));
        final outside : Int = (this.outline < 0 ? 0 : (this.outlineAlpha << 24) | (this.outline & 0xffffff));
        final dx : Float = bx - ax;
        final dy : Float = by - ay;
        final length : Float = dx * dx + dy * dy;
        final edge : Float = sizeRadius + this.thickness;
        var index : Int = 0;
        for (row in top...bottom) {
            for (col in left...right) {
                if (this.rectangle) {
                    final distance : Int = jre.lang.JavaMath.max(jre.lang.JavaMath.imax(minX - col, col - maxX + 1), jre.lang.JavaMath.imax(minY - row, row - maxY + 1));
                    this.pixels[index++] = (distance <= 0 ? inside : (distance <= this.thickness ? outside : 0));
                } else {
                    final s : Float = (length == 0.0 ? 0 : jre.lang.JavaMath.dmin(1, jre.lang.JavaMath.dmax(0, ((col - ax) * dx + (row - ay) * dy) / length)));
                    final x : Float = col - ax - s * dx;
                    final y : Float = row - ay - s * dy;
                    final square : Float = x * x + y * y;
                    this.pixels[index++] = (square <= sizeRadius * sizeRadius ? inside : (square <= edge * edge ? outside : 0));
                }
            }
        }
        graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
    }

    private var pixels : haxe.ds.Vector<Int>;
    private function paintFill(graphics : Graphics, ax : Int, ay : Int, bx : Int, by : Int) : Void {
        if (this.opacity == 0 || this.fill < 0) {
            return;
        }
        final radius : Int = (this.circle ? this.size : Std.int((this.size + 1) / 2));
        final left : Int = jre.lang.JavaMath.max(graphics.getClipX(), cast (jre.lang.JavaMath.imin(ax, bx) - radius));
        final top : Int = jre.lang.JavaMath.max(graphics.getClipY(), cast (jre.lang.JavaMath.imin(ay, by) - radius));
        final right : Int = jre.lang.JavaMath.min(graphics.getClipX() + graphics.getClipWidth(), jre.lang.JavaMath.imax(ax, bx) + radius + 1);
        final bottom : Int = jre.lang.JavaMath.min(graphics.getClipY() + graphics.getClipHeight(), jre.lang.JavaMath.imax(ay, by) + radius + 1);
        final width : Int = right - left;
        final height : Int = bottom - top;
        if (width <= 0 || height <= 0) {
            return;
        }
        if (this.pixels.length < width * height) {
            this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
        }
        Arrays.fill(this.pixels, 0, width * height, 0);
        this.raster(this.pixels, left, top, width, height, ax - this.x1, ay - this.y1);
        graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
    }

    private function raster(buffer : haxe.ds.Vector<Int>, minX : Int, minY : Int, width : Int, height : Int, originX : Int, originY : Int) : Void {
        if (this.opacity == 0 || this.fill < 0) {
            return;
        }
        final ax : Int = originX + this.x1;
        final ay : Int = originY + this.y1;
        final bx : Int = (this.circle ? ax : originX + this.x2);
        final by : Int = (this.circle ? ay : originY + this.y2);
        final radius : Int = (this.circle ? this.size : Std.int((this.size + 1) / 2));
        final left : Int = jre.lang.JavaMath.max(minX, cast (jre.lang.JavaMath.imin(ax, bx) - radius));
        final top : Int = jre.lang.JavaMath.max(minY, cast (jre.lang.JavaMath.imin(ay, by) - radius));
        final right : Int = jre.lang.JavaMath.min(minX + width, jre.lang.JavaMath.imax(ax, bx) + radius + 1);
        final bottom : Int = jre.lang.JavaMath.min(minY + height, jre.lang.JavaMath.imax(ay, by) + radius + 1);
        final color : Int = (this.opacity << 24) | (this.fill & 0xffffff);
        final dx : Float = bx - ax;
        final dy : Float = by - ay;
        final length : Float = dx * dx + dy * dy;
        final extent : Float = (this.circle ? this.size : this.size * 0.5);
        for (row in top...bottom) {
            var index : Int = (row - minY) * width + left - minX;
            for (col in left...right) {
                final t : Float = (length == 0.0 ? 0 : jre.lang.JavaMath.dmax(0, jre.lang.JavaMath.dmin(1, ((col - ax) * dx + (row - ay) * dy) / length)));
                final x : Float = col - ax - t * dx;
                final y : Float = row - ay - t * dy;
                if (x * x + y * y <= extent * extent) {
                    buffer[index] = GDPrimitiveDrawing.over(color, buffer[index]);
                }
                index++;
            }
        }
    }

    public override function paintXY(graphics : Graphics, x : Int, y : Int) : Void {
        final ax : Int = x + this.x1;
        final ay : Int = y + this.y1;
        if (this.rectangle || this.outlineAlpha < 255) {
            this.paintWithOutline(graphics, ax, ay, (this.circle ? ax : x + this.x2), (this.circle ? ay : y + this.y2));
            return;
        }
        if (this.opacity < 255) {
            this.paintFill(graphics, ax, ay, (this.circle ? ax : x + this.x2), (this.circle ? ay : y + this.y2));
        }
        if (this.circle) {
            if (this.fill >= 0 && this.opacity == 255) {
                graphics.setColor(0xff000000 | this.fill);
                graphics.fillArc(ax - this.size, ay - this.size, 2 * this.size, 2 * this.size, 0, 360);
            }
            if (this.outline >= 0) {
                graphics.setColor(0xff000000 | this.outline);
                for (i in 0...this.thickness) {
                    final radius : Int = this.size + i;
                    graphics.drawArc(ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360);
                }
            }
            return;
        }
        final bx : Int = x + this.x2;
        final by : Int = y + this.y2;
        final horizontal : Bool = jre.lang.JavaMath.iabs(bx - ax) >= jre.lang.JavaMath.iabs(by - ay);
        final first : Int = -(Std.int(this.size / 2));
        for (index in -this.thickness...Std.int(this.size + this.thickness)) {
            if (index >= 0 && index < this.size && this.opacity < 255) {
                continue;
            }
            final color : Int = (index < 0 || index >= this.size ? this.outline : this.fill);
            if (color < 0) {
                continue;
            }
            graphics.setColor(0xff000000 | color);
            final dx : Int = (horizontal ? 0 : first + index);
            final dy : Int = (horizontal ? first + index : 0);
            graphics.drawLine(ax + dx, ay + dy, bx + dx, by + dy);
        }
    }

    public function new() {
        super();
        this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
    }
}

