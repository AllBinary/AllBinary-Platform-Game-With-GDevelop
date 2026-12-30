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

@:allow(org.allbinary.game.layer) class GDPrimitiveDrawing extends Animation {
    public final logUtil : LogUtil;
    public final animationListArray : haxe.ds.Vector<BasicArrayList>;
    private final circularIndexUtil : CircularIndexUtil;
    public final colorAnimationInUseList : BasicArrayList;
    public final colorAnimationCacheList : BasicArrayList;
    public final aRetangleFilledAnimationInUseList : BasicArrayList;
    public final aRetangleFilledAnimationCacheList : BasicArrayList;
    public var animationList : BasicArrayList;
    private var composite : haxe.ds.Vector<Int>;
    private static function over(foreground : Int, background : Int) : Int {
        final front : Int = foreground >>> 24;
        final back : Int = Std.int((background >>> 24) * (255 - front) / 255);
        if (back == 0) {
            return foreground;
        }
        final alpha : Int = front + back;
        var result : Int = alpha << 24;
        {
            var shift : Int = 0;
            while (shift <= 16) {
            final channel : Int = jre.lang.JavaMath.idiv(((foreground >> shift & 255) * front + (background >> shift & 255) * back), alpha);
            result |= channel << shift;
                shift += 8;
            }
        }
        return result;
    }

    private function paintStrokes(graphics : Graphics, list : BasicArrayList, start : Int, x : Int, y : Int) : Int {
        var end : Int = start;
        var left : Int = Integer.MAX_VALUE;
        var top : Int = Integer.MAX_VALUE;
        var right : Int = Integer.MIN_VALUE;
        var bottom : Int = Integer.MIN_VALUE;
        while (end < list.size() && Std.isOfType(list.get(end), GDPrimitiveDrawing_Stroke)) {
            final stroke : GDPrimitiveDrawing_Stroke = (cast list.get(end) : GDPrimitiveDrawing_Stroke);
            if (stroke.rectangle || stroke.outlineAlpha < 255 || (stroke.opacity == 255 && this.clearBetweenFrames) || stroke.thickness > 0 || stroke.fill < 0) {
                break;
            }
            final radius : Int = jre.lang.JavaNumber.toInt((stroke.circle ? stroke.size : jre.lang.JavaNumber.divide((stroke.size + 1), 2)));
            final bx : Int = (stroke.circle ? stroke.x1 : stroke.x2);
            final by : Int = (stroke.circle ? stroke.y1 : stroke.y2);
            left = jre.lang.JavaMath.min(left, cast (x + jre.lang.JavaMath.min(stroke.x1, bx) - radius));
            right = jre.lang.JavaMath.max(right, x + jre.lang.JavaMath.max(stroke.x1, bx) + radius + 1);
            top = jre.lang.JavaMath.min(top, cast (y + jre.lang.JavaMath.min(stroke.y1, by) - radius));
            bottom = jre.lang.JavaMath.max(bottom, y + jre.lang.JavaMath.max(stroke.y1, by) + radius + 1);
            end++;
        }
        if (end <= start + 1) {
            return start;
        }
        left = jre.lang.JavaMath.max(left, graphics.getClipX());
        top = jre.lang.JavaMath.max(top, graphics.getClipY());
        right = jre.lang.JavaMath.min(right, graphics.getClipX() + graphics.getClipWidth());
        bottom = jre.lang.JavaMath.min(bottom, graphics.getClipY() + graphics.getClipHeight());
        final width : Int = right - left;
        final height : Int = bottom - top;
        if (width <= 0 || height <= 0) {
            return end;
        }
        if (this.composite.length < width * height) {
            this.composite = haxe.ds.Vector.fromArrayCopy([for (index in 0...width * height) 0]);
        }
        Arrays.fill(this.composite, 0, width * height, 0);
        for (i in start...end) {
            final stroke : GDPrimitiveDrawing_Stroke = (cast list.get(i) : GDPrimitiveDrawing_Stroke);
            stroke.raster(this.composite, left, top, width, height, x, y);
        }
        graphics.drawRGB(this.composite, 0, width, left, top, width, height, true);
        return end;
    }

    private var fill : Int;
    private var outline : Int;
    public var clearBetweenFrames : Bool;
    private final strokes : ArrayList<GDPrimitiveDrawing_Stroke>;
    private var strokeIndex : Int = 0;
    private var nextStroke : Int = 0;
    public var absolute : Bool = false;
    public var filled : Bool;
    public var fillOpacity : Int;
    public var outlineSize : Int;
    public var outlineOpacity : Int;
    public function drawBand(x : haxe.ds.Vector<Int>, upper : haxe.ds.Vector<Int>, lower : haxe.ds.Vector<Int>) : Void {
        if (x.length < 2 || x.length != upper.length || x.length != lower.length) {
            return;
        }
        this.animationListArray[this.circularIndexUtil.getIndex()].add(new GDPrimitiveDrawing_Band(x, upper, lower, this));
    }

    public function clearShapes() : Void {
        this.animationListArray[this.circularIndexUtil.getIndex()].clear();
        this.strokeIndex = this.nextStroke;
    }

    public function rectangle(x : Int, y : Int, x2 : Int, y2 : Int) : Void {
        this.draw(false, x, y, x2, y2, 1);
        this.strokes.get(this.strokeIndex - 2).rectangle = true;
    }

    public function color(changeFill : Bool, value : Int) : Void {
        if (changeFill) {
            this.fill = value;
        } else {
            this.outline = value;
        }
    }

    public function draw(circle : Bool, x : Int, y : Int, endX : Int, endY : Int, size : Int) : Void {
        while (this.strokes.size() <= this.strokeIndex) {
            this.strokes.add(new GDPrimitiveDrawing_Stroke());
        }
        final stroke : GDPrimitiveDrawing_Stroke = this.strokes.get(this.strokeIndex);
        this.strokeIndex += 2;
        stroke.circle = circle;
        stroke.rectangle = false;
        stroke.outlineAlpha = this.outlineOpacity;
        stroke.x1 = x;
        stroke.y1 = y;
        stroke.x2 = endX;
        stroke.y2 = endY;
        stroke.size = jre.lang.JavaMath.imax(1, size);
        stroke.fill = (this.filled ? this.fill : -1);
        stroke.opacity = this.fillOpacity;
        stroke.outline = this.outline;
        stroke.thickness = this.outlineSize;
        this.animationListArray[this.circularIndexUtil.getIndex()].add(stroke);
    }

    public override function nextFrame() : Void {
        if (!this.clearBetweenFrames) {
            this.animationList = this.animationListArray[this.circularIndexUtil.getIndex()];
            return;
        }
        this.nextStroke ^= 1;
        this.strokeIndex = this.nextStroke;
        this.animationList = this.animationListArray[this.circularIndexUtil.getIndex()];
        this.circularIndexUtil.next();
        this.animationListArray[this.circularIndexUtil.getIndex()].clear();
        this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList);
        this.colorAnimationInUseList.clear();
        this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList);
        this.aRetangleFilledAnimationInUseList.clear();
    }

    public function addFillColor(basicColor : BasicColor) : Void {
        if (this.colorAnimationCacheList.size() == 0) {
            final colorAnimation : Animation = new Animation();
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        } else {
            final colorAnimation : Animation = (cast this.colorAnimationCacheList.removeAt(this.colorAnimationCacheList.size() - 1) : Animation);
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        }
    }

    public function addFillRectangle(x : Int, y : Int, x2 : Int, y2 : Int) : Void {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            final rectangleFilledAnimation : ARectangleFilledAnimation = new ARectangleFilledAnimation();
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        } else {
            final rectangleFilledAnimation : ARectangleFilledAnimation = (cast this.aRetangleFilledAnimationCacheList.removeAt(this.aRetangleFilledAnimationCacheList.size() - 1) : ARectangleFilledAnimation);
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        }
    }

    public override function paintXY(graphics : Graphics, x : Int, y : Int) : Void {
        final animationList : BasicArrayList = this.animationList;
        final size : Int = animationList.size();
        {
            var index : Int = 0;
            while (index < size) {
                // continue skips the update below
            if (Std.isOfType(animationList.get(index), GDPrimitiveDrawing_Stroke)) {
                final end : Int = this.paintStrokes(graphics, animationList, index, x, y);
                if (end > index) {
                    index = end - 1;
                    { index++; continue; }
                }
            }
            ((cast animationList.get(index) : Animation)).paintXY(graphics, x, y);
                index++;
            }
        }
    }

    public override function paintThreedXYZ(graphics : Graphics, x : Int, y : Int, z : Int) : Void {
        final animationList : BasicArrayList = this.animationList;
        final size : Int = animationList.size();
        var animation : Animation = null;
        for (index in 0...size) {
            animation = (cast animationList.get(index) : Animation);
            animation.paintThreedXYZ(graphics, x, y, z);
        }
    }

    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.animationListArray = haxe.ds.Vector.fromArrayCopy(([new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD()] : Array<BasicArrayList>));
        this.circularIndexUtil = CircularIndexUtil.createInstance(this.animationListArray.length);
        this.colorAnimationInUseList = new BasicArrayListD();
        this.colorAnimationCacheList = new BasicArrayListD();
        this.aRetangleFilledAnimationInUseList = new BasicArrayListD();
        this.aRetangleFilledAnimationCacheList = new BasicArrayListD();
        this.animationList = this.animationListArray[this.animationListArray.length - 1];
        this.composite = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) 0]);
        this.fill = 0xffffff;
        this.clearBetweenFrames = true;
        this.strokes = new ArrayList();
        this.filled = true;
        this.fillOpacity = 255;
        this.outlineSize = 1;
        this.outlineOpacity = 255;
    }
}

