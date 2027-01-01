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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/java/util/ArrayList.dart';
import 'package:allbinary/java/util/Arrays.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/animation/Animation.dart';
import 'package:allbinary/org/allbinary/animation/vector/ARectangleFilledAnimation.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColor.dart';
import 'package:allbinary/org/allbinary/logic/communication/log/LogUtil.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/util/CircularIndexUtil.dart';

class GDPrimitiveDrawing extends Animation {
    late LogUtil logUtil;
    late List<BasicArrayList?> animationListArray;
    late CircularIndexUtil circularIndexUtil;
    late BasicArrayList colorAnimationInUseList;
    late BasicArrayList colorAnimationCacheList;
    late BasicArrayList aRetangleFilledAnimationInUseList;
    late BasicArrayList aRetangleFilledAnimationCacheList;
    late BasicArrayList animationList;
    late List<int> composite;
    int fill = 0;
    int outline = 0;
    bool clearBetweenFrames = false;
    late ArrayList strokes;
    int strokeIndex = 0;
    int nextStroke = 0;
    bool absolute = false;
    bool filled = false;
    int fillOpacity = 0;
    int outlineSize = 0;
    int outlineOpacity = 0;

    // Java field initializers run after the base constructor
    void initFieldsGDPrimitiveDrawing() {
    this.logUtil = LogUtil.getInstance();
    this.animationListArray = <BasicArrayList?>[BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD(), BasicArrayListD()];
    this.circularIndexUtil = CircularIndexUtil.createInstance(this.animationListArray.length);
    this.colorAnimationInUseList = BasicArrayListD();
    this.colorAnimationCacheList = BasicArrayListD();
    this.aRetangleFilledAnimationInUseList = BasicArrayListD();
    this.aRetangleFilledAnimationCacheList = BasicArrayListD();
    this.animationList = this.animationListArray[this.animationListArray.length - 1]!;
    this.composite = jTagJavaArray('INT', List<int>.filled(0, 0));
    this.fill = 0xffffff;
    
    this.clearBetweenFrames = true;
    this.strokes = ArrayList();
    this.strokeIndex = 0;
    this.nextStroke = 0;
    this.absolute = false;
    this.filled = true;
    this.fillOpacity = 255;
    this.outlineSize = 1;
    this.outlineOpacity = 255;
    }

    GDPrimitiveDrawing() {
        this.initFieldsGDPrimitiveDrawing();
    }
    

    static int over(int foreground, int background) {
        final int front = ((foreground) & 0xFFFFFFFF) >> 24;
        final int back = (((background) & 0xFFFFFFFF) >> 24) * (255 - front) ~/ 255;
        if (back == 0) {
            return foreground;
        }
        final int alpha = front + back;
        int result = jint(alpha << 24);
        for (int shift = 0; shift <= 16; shift = jint(shift + 8)) {
            final int channel = ((foreground >> shift & 255) * front + (background >> shift & 255) * back) ~/ alpha;
            result |= jint(channel << shift);
        }
        return result;
    }
    

    int paintStrokes(dynamic graphics, BasicArrayList list, int start, int x, int y) {
        int end = start;
        int left = Integer.MAX_VALUE;
        int top = Integer.MAX_VALUE;
        int right = Integer.MIN_VALUE;
        int bottom = Integer.MIN_VALUE;
        while (end < list.size() && (list.get(end) is Stroke)) {
            final Stroke stroke = jJavaCast<Stroke>(list.get(end));
            if (stroke.rectangle || stroke.outlineAlpha < 255 || (stroke.opacity == 255 && this.clearBetweenFrames) || stroke.thickness > 0 || stroke.fill < 0) {
                break;
            }
            final int radius = (stroke.circle ? stroke.size : jint((stroke.size + 1)) ~/ 2);
            final int bx = (stroke.circle ? stroke.x1 : stroke.x2);
            final int by = (stroke.circle ? stroke.y1 : stroke.y2);
            left = JMath.minInt(left, jint(x + (JMath.minInt(stroke.x1, bx) as int) - radius));
            right = JMath.maxInt(right, jint(x + (JMath.maxInt(stroke.x1, bx) as int) + radius + 1));
            top = JMath.minInt(top, jint(y + (JMath.minInt(stroke.y1, by) as int) - radius));
            bottom = JMath.maxInt(bottom, jint(y + (JMath.maxInt(stroke.y1, by) as int) + radius + 1));
            end = jint(end + 1);
        }
        if (end <= jint(start + 1)) {
            return start;
        }
        left = JMath.maxInt(left, graphics.getClipX());
        top = JMath.maxInt(top, graphics.getClipY());
        right = JMath.minInt(right, jint(graphics.getClipX() + (graphics.getClipWidth() as int)));
        bottom = JMath.minInt(bottom, jint(graphics.getClipY() + (graphics.getClipHeight() as int)));
        final int width = jint(right - left);
        final int height = jint(bottom - top);
        if (width <= 0 || height <= 0) {
            return end;
        }
        if (this.composite.length < jint(width * height)) {
            this.composite = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
        }
        Arrays.fill(this.composite, 0, jint(width * height), 0);
        for (int i = start; i < end; i++) {
            final Stroke stroke = jJavaCast<Stroke>(list.get(i));
            stroke.raster(this.composite, left, top, width, height, x, y);
        }
        graphics.drawRGB(this.composite, 0, width, left, top, width, height, true);
        return end;
    }
    

    void drawBand(List<int> x, List<int> upper, List<int> lower) {
        if (x.length < 2 || x.length != upper.length || x.length != lower.length) {
            return;
        }
        this.animationListArray[this.circularIndexUtil.getIndex()]!.add(Band(x, upper, lower, this));
    }
    

    void clearShapes() {
        this.animationListArray[this.circularIndexUtil.getIndex()]!.clear();
        this.strokeIndex = this.nextStroke;
    }
    

    void rectangle(int x, int y, int x2, int y2) {
        this.draw(false, x, y, x2, y2, 1);
        this.strokes.get(jint(this.strokeIndex - 2)).rectangle = true;
    }
    

    void color(bool changeFill, int value) {
        if (changeFill) {
            this.fill = value;
        } else {
            this.outline = value;
        }
    }
    

    void draw(bool circle, int x, int y, int endX, int endY, int size) {
        while (this.strokes.size() <= this.strokeIndex) {
            this.strokes.add(Stroke());
        }
        final Stroke stroke = this.strokes.get(this.strokeIndex);
        this.strokeIndex = jint(this.strokeIndex + 2);
        stroke.circle = circle;
        stroke.rectangle = false;
        stroke.outlineAlpha = this.outlineOpacity;
        stroke.x1 = x;
        stroke.y1 = y;
        stroke.x2 = endX;
        stroke.y2 = endY;
        stroke.size = (1 > size ? 1 : size);
        stroke.fill = (this.filled ? this.fill : -1);
        stroke.opacity = this.fillOpacity;
        stroke.outline = this.outline;
        stroke.thickness = this.outlineSize;
        this.animationListArray[this.circularIndexUtil.getIndex()]!.add(stroke);
    }
    

    @override
    void nextFrame() {
        if (!this.clearBetweenFrames) {
            this.animationList = (this.animationListArray[this.circularIndexUtil.getIndex()] as dynamic);
            return;
        }
        this.nextStroke ^= 1;
        this.strokeIndex = this.nextStroke;
        this.animationList = (this.animationListArray[this.circularIndexUtil.getIndex()] as dynamic);
        this.circularIndexUtil.next();
        this.animationListArray[this.circularIndexUtil.getIndex()]!.clear();
        this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList);
        this.colorAnimationInUseList.clear();
        this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList);
        this.aRetangleFilledAnimationInUseList.clear();
    }
    

    void addFillColor(BasicColor basicColor) {
        if (this.colorAnimationCacheList.size() == 0) {
            final Animation colorAnimation = Animation();
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()]!.add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        } else {
            final Animation colorAnimation = jJavaCast<Animation>(this.colorAnimationCacheList.removeAt(jint(this.colorAnimationCacheList.size() - 1)));
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()]!.add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        }
    }
    

    void addFillRectangle(int x, int y, int x2, int y2) {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            final ARectangleFilledAnimation rectangleFilledAnimation = ARectangleFilledAnimation();
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(jint(x2 - x));
            rectangleFilledAnimation.setHeight(jint(y2 - y));
            this.animationListArray[this.circularIndexUtil.getIndex()]!.add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        } else {
            final ARectangleFilledAnimation rectangleFilledAnimation = jJavaCast<ARectangleFilledAnimation>(this.aRetangleFilledAnimationCacheList.removeAt(jint(this.aRetangleFilledAnimationCacheList.size() - 1)));
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(jint(x2 - x));
            rectangleFilledAnimation.setHeight(jint(y2 - y));
            this.animationListArray[this.circularIndexUtil.getIndex()]!.add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        }
    }
    

    @override
    void paintXY(dynamic graphics, int x, int y) {
        final BasicArrayList animationList = this.animationList;
        final int size = animationList.size();
        for (int index = 0; index < size; index++) {
            if ((animationList.get(index) is Stroke)) {
                final int end = this.paintStrokes(graphics, animationList, index, x, y);
                if (end > index) {
                    index = jint(end - 1);
                    continue;
                }
            }
            (jJavaCast<Animation>(animationList.get(index))).paintXY(graphics, x, y);
        }
    }
    

    @override
    void paintThreedXYZ(covariant Graphics graphics, int x, int y, int z) {
        final BasicArrayList animationList = this.animationList;
        final int size = animationList.size();
        late Animation animation;
        for (int index = 0; index < size; index++) {
            animation = jJavaCast<Animation>(animationList.get(index));
            animation.paintThreedXYZ(graphics, x, y, z);
        }
    }
}

class Stroke extends Animation {
    int x1 = 0;
    int y1 = 0;
    int x2 = 0;
    int y2 = 0;
    int size = 0;
    int fill = 0;
    int outline = 0;
    int thickness = 0;
    int opacity = 0;
    bool circle = false;
    bool rectangle = false;
    int outlineAlpha = 0;
    dynamic pixels;

    // Java field initializers run after the base constructor
    void initFieldsStroke() {
        this.x1 = 0;
        this.y1 = 0;
        this.x2 = 0;
        this.y2 = 0;
        this.size = 0;
        
        
        
        this.opacity = 0;
        this.circle = false;
        this.rectangle = false;
        this.outlineAlpha = 0;
        this.pixels = jTagJavaArray('INT', List<int>.filled(0, 0));
    }

    Stroke() {
        this.initFieldsStroke();
    }
        

        void paintWithOutline(dynamic graphics, int ax, int ay, int bx, int by) {
            final double sizeRadius = (this.rectangle ? 0.0 : ((this.circle ? (this.size).toDouble() : (this.size).toDouble() * 0.5)));
            final int extent = jint(JMath.toInt32(JMath.ceil(sizeRadius)) + this.thickness);
            final int minX = (ax < bx ? ax : bx);
            final int minY = (ay < by ? ay : by);
            final int maxX = (ax > bx ? ax : bx);
            final int maxY = (ay > by ? ay : by);
            final int left = JMath.maxInt(graphics.getClipX(), jint(minX - extent));
            final int top = JMath.maxInt(graphics.getClipY(), jint(minY - extent));
            final int right = JMath.minInt(jint(graphics.getClipX() + (graphics.getClipWidth() as int)), jint(maxX + extent + 1));
            final int bottom = JMath.minInt(jint(graphics.getClipY() + (graphics.getClipHeight() as int)), jint(maxY + extent + 1));
            final int width = jint(right - left);
            final int height = jint(bottom - top);
            if (width <= 0 || height <= 0) {
                return;
            }
            if (this.pixels.length < jint(width * height)) {
                this.pixels = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
            }
            final int inside = (this.fill < 0 ? 0 : jint((this.opacity << 24) | (this.fill & 0xffffff)));
            final int outside = (this.outline < 0 ? 0 : jint((this.outlineAlpha << 24) | (this.outline & 0xffffff)));
            final double dx = (jint(bx - ax)).toDouble();
            final double dy = (jint(by - ay)).toDouble();
            final double length = dx * dx + dy * dy;
            final double edge = sizeRadius + (this.thickness).toDouble();
            int index = 0;
            for (int row = top; row < bottom; row++) {
                for (int col = left; col < right; col++) {
                    if (this.rectangle) {
                        final int distance = JMath.maxInt(JMath.maxInt(jint(minX - col), jint(col - maxX + 1)), JMath.maxInt(jint(minY - row), jint(row - maxY + 1)));
                        this.pixels[index++] = (distance <= 0 ? inside : (distance <= this.thickness ? outside : 0));
                    } else {
                        final double s = (length == 0.0 ? 0.0 : JMath.minDouble(1.0, JMath.maxDouble(0.0, ((jint((col - ax))).toDouble() * dx + (jint((row - ay))).toDouble() * dy) / length)));
                        final double x = (jint(col - ax)).toDouble() - s * dx;
                        final double y = (jint(row - ay)).toDouble() - s * dy;
                        final double square = x * x + y * y;
                        this.pixels[index++] = (square <= sizeRadius * sizeRadius ? inside : (square <= edge * edge ? outside : 0));
                    }
                }
            }
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
        }
        

        void paintFill(dynamic graphics, int ax, int ay, int bx, int by) {
            if (this.opacity == 0 || this.fill < 0) {
                return;
            }
            final int radius = (this.circle ? this.size : jint((this.size + 1)) ~/ 2);
            final int left = JMath.maxInt(graphics.getClipX(), jint((ax < bx ? ax : bx) - radius));
            final int top = JMath.maxInt(graphics.getClipY(), jint((ay < by ? ay : by) - radius));
            final int right = JMath.minInt(jint(graphics.getClipX() + (graphics.getClipWidth() as int)), jint((ax > bx ? ax : bx) + radius + 1));
            final int bottom = JMath.minInt(jint(graphics.getClipY() + (graphics.getClipHeight() as int)), jint((ay > by ? ay : by) + radius + 1));
            final int width = jint(right - left);
            final int height = jint(bottom - top);
            if (width <= 0 || height <= 0) {
                return;
            }
            if (this.pixels.length < jint(width * height)) {
                this.pixels = jTagJavaArray('INT', List<int>.filled(jint(width * height), 0));
            }
            Arrays.fill(this.pixels, 0, jint(width * height), 0);
            this.raster(this.pixels, left, top, width, height, jint(ax - this.x1), jint(ay - this.y1));
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
        }
        

        void raster(List<int> buffer, int minX, int minY, int width, int height, int originX, int originY) {
            if (this.opacity == 0 || this.fill < 0) {
                return;
            }
            final int ax = jint(originX + this.x1);
            final int ay = jint(originY + this.y1);
            final int bx = (this.circle ? ax : jint(originX + this.x2));
            final int by = (this.circle ? ay : jint(originY + this.y2));
            final int radius = (this.circle ? this.size : jint((this.size + 1)) ~/ 2);
            final int left = JMath.maxInt(minX, jint((ax < bx ? ax : bx) - radius));
            final int top = JMath.maxInt(minY, jint((ay < by ? ay : by) - radius));
            final int right = JMath.minInt(jint(minX + width), jint((ax > bx ? ax : bx) + radius + 1));
            final int bottom = JMath.minInt(jint(minY + height), jint((ay > by ? ay : by) + radius + 1));
            final int color = jint((this.opacity << 24) | (this.fill & 0xffffff));
            final double dx = (jint(bx - ax)).toDouble();
            final double dy = (jint(by - ay)).toDouble();
            final double length = dx * dx + dy * dy;
            final double extent = (this.circle ? (this.size).toDouble() : (this.size).toDouble() * 0.5);
            for (int row = top; row < bottom; row++) {
                int index = jint((row - minY) * width + left - minX);
                for (int col = left; col < right; col++) {
                    final double t = (length == 0.0 ? 0.0 : JMath.maxDouble(0.0, JMath.minDouble(1.0, ((jint((col - ax))).toDouble() * dx + (jint((row - ay))).toDouble() * dy) / length)));
                    final double x = (jint(col - ax)).toDouble() - t * dx;
                    final double y = (jint(row - ay)).toDouble() - t * dy;
                    if (x * x + y * y <= extent * extent) {
                        buffer[index] = GDPrimitiveDrawing.over(color, buffer[index]);
                    }
                    index = jint(index + 1);
                }
            }
        }
        

        @override
        void paintXY(dynamic graphics, int x, int y) {
            final int ax = jint(x + this.x1);
            final int ay = jint(y + this.y1);
            if (this.rectangle || this.outlineAlpha < 255) {
                this.paintWithOutline(graphics, ax, ay, (this.circle ? ax : jint(x + this.x2)), (this.circle ? ay : jint(y + this.y2)));
                return;
            }
            if (this.opacity < 255) {
                this.paintFill(graphics, ax, ay, (this.circle ? ax : jint(x + this.x2)), (this.circle ? ay : jint(y + this.y2)));
            }
            if (this.circle) {
                if (this.fill >= 0 && this.opacity == 255) {
                    graphics.setColor(-16777216 | this.fill);
                    graphics.fillArc(jint(ax - this.size), jint(ay - this.size), jint(2 * this.size), jint(2 * this.size), 0, 360);
                }
                if (this.outline >= 0) {
                    graphics.setColor(-16777216 | this.outline);
                    for (int i = 0; i < this.thickness; i++) {
                        final int radius = jint(this.size + i);
                        graphics.drawArc(jint(ax - radius), jint(ay - radius), jint(2 * radius), jint(2 * radius), 0, 360);
                    }
                }
                return;
            }
            final int bx = jint(x + this.x2);
            final int by = jint(y + this.y2);
            final bool horizontal = jint((jint(bx - ax)).abs()) >= jint((jint(by - ay)).abs());
            final int first = -(this.size ~/ 2);
            for (int index = jint(-this.thickness); index < jint(this.size + this.thickness); index++) {
                if (index >= 0 && index < this.size && this.opacity < 255) {
                    continue;
                }
                final int color = (index < 0 || index >= this.size ? this.outline : this.fill);
                if (color < 0) {
                    continue;
                }
                graphics.setColor(-16777216 | color);
                final int dx = (horizontal ? 0 : jint(first + index));
                final int dy = (horizontal ? jint(first + index) : 0);
                graphics.drawLine(jint(ax + dx), jint(ay + dy), jint(bx + dx), jint(by + dy));
            }
        }
}

// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
class Band extends Animation {
    late List<int> x;
    late List<int> upper;
    late List<int> lower;
    int fill = 0;
    int outline = 0;
    int thickness = 0;

    // Java field initializers run after the base constructor
    void initFieldsBand() {
        
        
        
        
        
        
    }
        

        Band(List<int> x, List<int> upper, List<int> lower, GDPrimitiveDrawing painter) {
            this.initFieldsBand();
            this.x = x;
            this.upper = upper;
            this.lower = lower;
            this.fill = (painter.filled && painter.fillOpacity > 0 ? painter.fill : -1);
            this.outline = (painter.outlineOpacity > 0 ? painter.outline : -1);
            this.thickness = painter.outlineSize;
        }
        

        @override
        void paintXY(dynamic graphics, int left, int top) {
            if (this.fill >= 0) {
                graphics.setColor(-16777216 | this.fill);
                final int min = jint(graphics.getClipX() - left);
                final int max = jint(min + (graphics.getClipWidth() as int));
                for (int i = 1; i < this.x.length; i++) {
                    final int start = this.x[i - 1];
                    final int width = jint(this.x[i] - start);
                    final int end = JMath.minInt(max, this.x[i]);
                    for (int column = (min > start ? min : start); column < end; column++) {
                        final double fraction = (jint((column - start))).toDouble() / (width).toDouble();
                        final int a = jint(this.upper[i - 1] + jint(JMath.round(fraction * (jint((this.upper[i] - (this.upper[i - 1] as int)))).toDouble())));
                        final int b = jint(this.lower[i - 1] + jint(JMath.round(fraction * (jint((this.lower[i] - (this.lower[i - 1] as int)))).toDouble())));
                        graphics.drawLine(jint(left + column), jint(top + a), jint(left + column), jint(top + b));
                    }
                }
            }
            if (this.outline < 0) {
                return;
            }
            graphics.setColor(-16777216 | this.outline);
            for (int offset = 0; offset < this.thickness; offset++) {
                for (int i = 1; i < this.x.length; i++) {
                    graphics.drawLine(jint(left + (this.x[i - 1] as int)), jint(top + (this.upper[i - 1] as int) - offset), jint(left + (this.x[i] as int)), jint(top + (this.upper[i] as int) - offset));
                    graphics.drawLine(jint(left + (this.x[i - 1] as int)), jint(top + (this.lower[i - 1] as int) + offset), jint(left + (this.x[i] as int)), jint(top + (this.lower[i] as int) + offset));
                }
                final int last = this.x.length - 1;
                graphics.drawLine(jint(left + (this.x[last] as int) + offset), jint(top + (this.upper[last] as int)), jint(left + (this.x[last] as int) + offset), jint(top + (this.lower[last] as int)));
            }
        }
}

