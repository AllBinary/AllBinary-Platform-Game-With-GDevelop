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
module org_allbinary_game_layer_GDPrimitiveDrawing;

import jall;
static import java_util_ArrayList;
static import java_util_Arrays;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_animation_Animation;
static import org_allbinary_animation_vector_ARectangleFilledAnimation;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_util_CircularIndexUtil;

class GDPrimitiveDrawing : org_allbinary_animation_Animation.Animation
{
    alias ArrayList = java_util_ArrayList.ArrayList;
    alias Arrays = java_util_Arrays.Arrays;
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Animation = org_allbinary_animation_Animation.Animation;
    alias ARectangleFilledAnimation = org_allbinary_animation_vector_ARectangleFilledAnimation.ARectangleFilledAnimation;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias CircularIndexUtil = org_allbinary_util_CircularIndexUtil.CircularIndexUtil;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    BasicArrayList[] animationListArray; alias animationListArray_jfield = animationListArray;
    private CircularIndexUtil circularIndexUtil; alias circularIndexUtil_jfield = circularIndexUtil;
    BasicArrayList colorAnimationInUseList; alias colorAnimationInUseList_jfield = colorAnimationInUseList;
    BasicArrayList colorAnimationCacheList; alias colorAnimationCacheList_jfield = colorAnimationCacheList;
    BasicArrayList aRetangleFilledAnimationInUseList; alias aRetangleFilledAnimationInUseList_jfield = aRetangleFilledAnimationInUseList;
    BasicArrayList aRetangleFilledAnimationCacheList; alias aRetangleFilledAnimationCacheList_jfield = aRetangleFilledAnimationCacheList;
    BasicArrayList animationList; alias animationList_jfield = animationList;
    private int[] composite; alias composite_jfield = composite;
    private int fill = 0xffffff; alias fill_jfield = fill;
    private int outline; alias outline_jfield = outline;
    bool clearBetweenFrames = true; alias clearBetweenFrames_jfield = clearBetweenFrames;
    private ArrayList strokes; alias strokes_jfield = strokes;
    private int strokeIndex; alias strokeIndex_jfield = strokeIndex;
    private int nextStroke; alias nextStroke_jfield = nextStroke;
    bool absolute; alias absolute_jfield = absolute;
    bool filled = true; alias filled_jfield = filled;
    int fillOpacity = 255; alias fillOpacity_jfield = fillOpacity;
    int outlineSize = 1; alias outlineSize_jfield = outlineSize;
    int outlineOpacity = 255; alias outlineOpacity_jfield = outlineOpacity;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDPrimitiveDrawing()
{
    this.logUtil = LogUtil.getInstance();
    this.animationListArray = jtyped(cast(BasicArrayList[])[new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD()]);
    this.circularIndexUtil = CircularIndexUtil.createInstance(cast(int) this.animationListArray.length);
    this.colorAnimationInUseList = new BasicArrayListD();
    this.colorAnimationCacheList = new BasicArrayListD();
    this.aRetangleFilledAnimationInUseList = new BasicArrayListD();
    this.aRetangleFilledAnimationCacheList = new BasicArrayListD();
    this.animationList = this.animationListArray[cast(int) this.animationListArray.length - 1];
    this.composite = jnewArray!(int[])(0);
    this.strokes = new ArrayList();
}

this()
{
    this.jfields_GDPrimitiveDrawing();
}
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "nextFrame") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "nextFrame").length > 0) alias nextFrame = org_allbinary_animation_Animation.Animation.nextFrame;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
    static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintThreedXYZ") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintThreedXYZ").length > 0) alias paintThreedXYZ = org_allbinary_animation_Animation.Animation.paintThreedXYZ;
    

    static int over(int foreground, int background)
    {
        int front = foreground >>> 24;
        int back = (background >>> 24) * (255 - front) / 255;
        if (back == 0) {
            return foreground;
        }
        int alpha = front + back;
        int result = alpha << 24;
        for (int shift = 0; shift <= 16; shift += 8) {
            int channel = jdiv(((jshr(foreground, shift) & 255) * front + (jshr(background, shift) & 255) * back), alpha);
            result |= jshl(channel, shift);
        }
        return result;
    }
    

    private int paintStrokes(Graphics graphics, BasicArrayList list, int start, int x, int y)
    {
        int end = start;
        int left = Integer.MAX_VALUE;
        int top = Integer.MAX_VALUE;
        int right = Integer.MIN_VALUE;
        int bottom = Integer.MIN_VALUE;
        while (end < list.size() && (jcast!(GDPrimitiveDrawing.Stroke)(list.get(end)) !is null)) {
            GDPrimitiveDrawing.Stroke stroke = jcast!(GDPrimitiveDrawing.Stroke)(list.get(end));
            if (stroke.rectangle || stroke.outlineAlpha < 255 || (stroke.opacity == 255 && this.clearBetweenFrames) || stroke.thickness > 0 || stroke.fill < 0) {
                break;
            }
            int radius = (stroke.circle ? stroke.size : (stroke.size + 1) / 2);
            int bx = (stroke.circle ? stroke.x1 : stroke.x2);
            int by = (stroke.circle ? stroke.y1 : stroke.y2);
            left = Math.min(left, x + Math.min(stroke.x1, bx) - radius);
            right = Math.max(right, x + Math.max(stroke.x1, bx) + radius + 1);
            top = Math.min(top, y + Math.min(stroke.y1, by) - radius);
            bottom = Math.max(bottom, y + Math.max(stroke.y1, by) + radius + 1);
            end++;
        }
        if (end <= start + 1) {
            return start;
        }
        left = Math.max(left, graphics.getClipX());
        top = Math.max(top, graphics.getClipY());
        right = Math.min(right, graphics.getClipX() + graphics.getClipWidth());
        bottom = Math.min(bottom, graphics.getClipY() + graphics.getClipHeight());
        int width = right - left;
        int height = bottom - top;
        if (width <= 0 || height <= 0) {
            return end;
        }
        if (cast(int) this.composite.length < width * height) {
            this.composite = jnewArray!(int[])(width * height);
        }
        Arrays.fill(this.composite, 0, width * height, 0);
        for (int i = start; i < end; i++) {
            GDPrimitiveDrawing.Stroke stroke = jcast!(GDPrimitiveDrawing.Stroke)(list.get(i));
            stroke.raster(this.composite, left, top, width, height, x, y);
        }
        graphics.drawRGB(this.composite, 0, width, left, top, width, height, true);
        return end;
    }
    

    void drawBand(int[] x, int[] upper, int[] lower)
    {
        if (cast(int) x.length < 2 || cast(int) x.length != cast(int) upper.length || cast(int) x.length != cast(int) lower.length) {
            return;
        }
        this.animationListArray[this.circularIndexUtil.getIndex()].add(new GDPrimitiveDrawing.Band(x, upper, lower, this));
    }
    

    void clearShapes()
    {
        this.animationListArray[this.circularIndexUtil.getIndex()].clear();
        this.strokeIndex = this.nextStroke;
    }
    

    void rectangle(int x, int y, int x2, int y2)
    {
        this.draw(false, x, y, x2, y2, 1);
        (jcast!(GDPrimitiveDrawing.Stroke)(this.strokes.get(this.strokeIndex - 2))).rectangle = true;
    }
    

    void color(bool changeFill, int value)
    {
        if (changeFill) {
            this.fill = value;
        } else {
            this.outline = value;
        }
    }
    

    void draw(bool circle, int x, int y, int endX, int endY, int size)
    {
        while (this.strokes.size() <= this.strokeIndex) {
            this.strokes.add(new GDPrimitiveDrawing.Stroke());
        }
        GDPrimitiveDrawing.Stroke stroke = jcast!(GDPrimitiveDrawing.Stroke)(this.strokes.get(this.strokeIndex));
        this.strokeIndex += 2;
        stroke.circle = circle;
        stroke.rectangle = false;
        stroke.outlineAlpha = this.outlineOpacity;
        stroke.x1 = x;
        stroke.y1 = y;
        stroke.x2 = endX;
        stroke.y2 = endY;
        stroke.size = Math.max(1, size);
        stroke.fill = (this.filled ? this.fill : -1);
        stroke.opacity = this.fillOpacity;
        stroke.outline = this.outline;
        stroke.thickness = this.outlineSize;
        this.animationListArray[this.circularIndexUtil.getIndex()].add(stroke);
    }
    

    override void nextFrame()
    {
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
    

    void addFillColor(BasicColor basicColor)
    {
        if (this.colorAnimationCacheList.size() == 0) {
            Animation colorAnimation = new Animation();
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        } else {
            Animation colorAnimation = jcast!(Animation)(this.colorAnimationCacheList.removeAt(this.colorAnimationCacheList.size() - 1));
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        }
    }
    

    void addFillRectangle(int x, int y, int x2, int y2)
    {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            ARectangleFilledAnimation rectangleFilledAnimation = new ARectangleFilledAnimation();
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        } else {
            ARectangleFilledAnimation rectangleFilledAnimation = jcast!(ARectangleFilledAnimation)(this.aRetangleFilledAnimationCacheList.removeAt(this.aRetangleFilledAnimationCacheList.size() - 1));
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        }
    }
    

    override void paintXY(Graphics graphics, int x, int y)
    {
        BasicArrayList animationList = this.animationList;
        int size = animationList.size();
        for (int index = 0; index < size; index++) {
            if ((jcast!(GDPrimitiveDrawing.Stroke)(animationList.get(index)) !is null)) {
                int end = this.paintStrokes(graphics, animationList, index, x, y);
                if (end > index) {
                    index = end - 1;
                    continue;
                }
            }
            (jcast!(Animation)(animationList.get(index))).paintXY(graphics, x, y);
        }
    }
    

    override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        BasicArrayList animationList = this.animationList;
        int size = animationList.size();
        Animation animation;
        for (int index = 0; index < size; index++) {
            animation = jcast!(Animation)(animationList.get(index));
            animation.paintThreedXYZ(graphics, x, y, z);
        }
    }

    static final class Stroke : org_allbinary_animation_Animation.Animation
    {
        int x1; alias x1_jfield = x1;
        int y1; alias y1_jfield = y1;
        int x2; alias x2_jfield = x2;
        int y2; alias y2_jfield = y2;
        int size; alias size_jfield = size;
        int fill; alias fill_jfield = fill;
        int outline; alias outline_jfield = outline;
        int thickness; alias thickness_jfield = thickness;
        int opacity; alias opacity_jfield = opacity;
        bool circle; alias circle_jfield = circle;
        bool rectangle; alias rectangle_jfield = rectangle;
        int outlineAlpha; alias outlineAlpha_jfield = outlineAlpha;
        private int[] pixels; alias pixels_jfield = pixels;

    // Java field initializers and instance initializer blocks run after the super constructor
    private void jfields_Stroke()
    {
        this.pixels = jnewArray!(int[])(0);
    }

    this()
    {
        this.jfields_Stroke();
    }
        static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
        

        private void paintWithOutline(Graphics graphics, int ax, int ay, int bx, int by)
        {
            double sizeRadius = (this.rectangle ? 0 : ((this.circle ? this.size : cast(double) (this.size) * 0.5)));
            int extent = jdoubleToInt(Math.ceil(sizeRadius)) + this.thickness;
            int minX = Math.min(ax, bx);
            int minY = Math.min(ay, by);
            int maxX = Math.max(ax, bx);
            int maxY = Math.max(ay, by);
            int left = Math.max(graphics.getClipX(), minX - extent);
            int top = Math.max(graphics.getClipY(), minY - extent);
            int right = Math.min(graphics.getClipX() + graphics.getClipWidth(), maxX + extent + 1);
            int bottom = Math.min(graphics.getClipY() + graphics.getClipHeight(), maxY + extent + 1);
            int width = right - left;
            int height = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (cast(int) this.pixels.length < width * height) {
                this.pixels = jnewArray!(int[])(width * height);
            }
            int inside = (this.fill < 0 ? 0 : (this.opacity << 24) | (this.fill & 0xffffff));
            int outside = (this.outline < 0 ? 0 : (this.outlineAlpha << 24) | (this.outline & 0xffffff));
            double dx = cast(double) (bx - ax);
            double dy = cast(double) (by - ay);
            double length = dx * dx + dy * dy;
            double edge = sizeRadius + cast(double) (this.thickness);
            int index = 0;
            for (int row = top; row < bottom; row++) {
                for (int col = left; col < right; col++) {
                    if (this.rectangle) {
                        int distance = Math.max(Math.max(minX - col, col - maxX + 1), Math.max(minY - row, row - maxY + 1));
                        this.pixels[index++] = (distance <= 0 ? inside : (distance <= this.thickness ? outside : 0));
                    } else {
                        double s = cast(double) ((length == 0.0 ? 0 : Math.min(1, Math.max(0, (cast(double) ((col - ax)) * dx + cast(double) ((row - ay)) * dy) / length))));
                        double x = cast(double) (col - ax) - s * dx;
                        double y = cast(double) (row - ay) - s * dy;
                        double square = x * x + y * y;
                        this.pixels[index++] = (square <= sizeRadius * sizeRadius ? inside : (square <= edge * edge ? outside : 0));
                    }
                }
            }
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
        }
        

        private void paintFill(Graphics graphics, int ax, int ay, int bx, int by)
        {
            if (this.opacity == 0 || this.fill < 0) {
                return;
            }
            int radius = (this.circle ? this.size : (this.size + 1) / 2);
            int left = Math.max(graphics.getClipX(), Math.min(ax, bx) - radius);
            int top = Math.max(graphics.getClipY(), Math.min(ay, by) - radius);
            int right = Math.min(graphics.getClipX() + graphics.getClipWidth(), Math.max(ax, bx) + radius + 1);
            int bottom = Math.min(graphics.getClipY() + graphics.getClipHeight(), Math.max(ay, by) + radius + 1);
            int width = right - left;
            int height = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (cast(int) this.pixels.length < width * height) {
                this.pixels = jnewArray!(int[])(width * height);
            }
            Arrays.fill(this.pixels, 0, width * height, 0);
            this.raster(this.pixels, left, top, width, height, ax - this.x1, ay - this.y1);
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
        }
        

        private void raster(int[] buffer, int minX, int minY, int width, int height, int originX, int originY)
        {
            if (this.opacity == 0 || this.fill < 0) {
                return;
            }
            int ax = originX + this.x1;
            int ay = originY + this.y1;
            int bx = (this.circle ? ax : originX + this.x2);
            int by = (this.circle ? ay : originY + this.y2);
            int radius = (this.circle ? this.size : (this.size + 1) / 2);
            int left = Math.max(minX, Math.min(ax, bx) - radius);
            int top = Math.max(minY, Math.min(ay, by) - radius);
            int right = Math.min(minX + width, Math.max(ax, bx) + radius + 1);
            int bottom = Math.min(minY + height, Math.max(ay, by) + radius + 1);
            int color = (this.opacity << 24) | (this.fill & 0xffffff);
            double dx = cast(double) (bx - ax);
            double dy = cast(double) (by - ay);
            double length = dx * dx + dy * dy;
            double extent = (this.circle ? this.size : cast(double) (this.size) * 0.5);
            for (int row = top; row < bottom; row++) {
                int index = (row - minY) * width + left - minX;
                for (int col = left; col < right; col++) {
                    double t = (length == 0.0 ? 0 : Math.max(0, Math.min(1, (cast(double) ((col - ax)) * dx + cast(double) ((row - ay)) * dy) / length)));
                    double x = cast(double) (col - ax) - t * dx;
                    double y = cast(double) (row - ay) - t * dy;
                    if (x * x + y * y <= extent * extent) {
                        buffer[index] = GDPrimitiveDrawing.over(color, buffer[index]);
                    }
                    index++;
                }
            }
        }
        

        override void paintXY(Graphics graphics, int x, int y)
        {
            int ax = x + this.x1;
            int ay = y + this.y1;
            if (this.rectangle || this.outlineAlpha < 255) {
                this.paintWithOutline(graphics, ax, ay, (this.circle ? ax : x + this.x2), (this.circle ? ay : y + this.y2));
                return;
            }
            if (this.opacity < 255) {
                this.paintFill(graphics, ax, ay, (this.circle ? ax : x + this.x2), (this.circle ? ay : y + this.y2));
            }
            if (this.circle) {
                if (this.fill >= 0 && this.opacity == 255) {
                    graphics.setColor(cast(int) 0xff000000 | this.fill);
                    graphics.fillArc(ax - this.size, ay - this.size, 2 * this.size, 2 * this.size, 0, 360);
                }
                if (this.outline >= 0) {
                    graphics.setColor(cast(int) 0xff000000 | this.outline);
                    for (int i = 0; i < this.thickness; i++) {
                        int radius = this.size + i;
                        graphics.drawArc(ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360);
                    }
                }
                return;
            }
            int bx = x + this.x2;
            int by = y + this.y2;
            bool horizontal = Math.abs(bx - ax) >= Math.abs(by - ay);
            int first = -(this.size / 2);
            for (int index = -this.thickness; index < this.size + this.thickness; index++) {
                if (index >= 0 && index < this.size && this.opacity < 255) {
                    continue;
                }
                int color = (index < 0 || index >= this.size ? this.outline : this.fill);
                if (color < 0) {
                    continue;
                }
                graphics.setColor(cast(int) 0xff000000 | color);
                int dx = (horizontal ? 0 : first + index);
                int dy = (horizontal ? first + index : 0);
                graphics.drawLine(ax + dx, ay + dy, bx + dx, by + dy);
            }
        }
    }

    //A filled strip between two sampled curves sharing ascending horizontal coordinates.
    static final class Band : org_allbinary_animation_Animation.Animation
    {
        private int[] x; alias x_jfield = x;
        private int[] upper; alias upper_jfield = upper;
        private int[] lower; alias lower_jfield = lower;
        private int fill; alias fill_jfield = fill;
        private int outline; alias outline_jfield = outline;
        private int thickness; alias thickness_jfield = thickness;
        static if (__traits(hasMember, org_allbinary_animation_Animation.Animation, "paintXY") && __traits(getOverloads, org_allbinary_animation_Animation.Animation, "paintXY").length > 0) alias paintXY = org_allbinary_animation_Animation.Animation.paintXY;
        

        this(int[] x, int[] upper, int[] lower, GDPrimitiveDrawing painter)
        {
            this.x = x;
            this.upper = upper;
            this.lower = lower;
            this.fill = (painter.filled && painter.fillOpacity > 0 ? painter.fill : -1);
            this.outline = (painter.outlineOpacity > 0 ? painter.outline : -1);
            this.thickness = painter.outlineSize;
        }
        

        override void paintXY(Graphics graphics, int left, int top)
        {
            if (this.fill >= 0) {
                graphics.setColor(cast(int) 0xff000000 | this.fill);
                int min = graphics.getClipX() - left;
                int max = min + graphics.getClipWidth();
                for (int i = 1; i < cast(int) this.x.length; i++) {
                    int start = this.x[i - 1];
                    int width = this.x[i] - start;
                    int end = Math.min(max, this.x[i]);
                    for (int column = Math.max(min, start); column < end; column++) {
                        double fraction = cast(double) ((column - start)) / cast(double) (width);
                        int a = this.upper[i - 1] + jprim!(int)(Math.round(fraction * cast(double) ((this.upper[i] - this.upper[i - 1]))));
                        int b = this.lower[i - 1] + jprim!(int)(Math.round(fraction * cast(double) ((this.lower[i] - this.lower[i - 1]))));
                        graphics.drawLine(left + column, top + a, left + column, top + b);
                    }
                }
            }
            if (this.outline < 0) {
                return;
            }
            graphics.setColor(cast(int) 0xff000000 | this.outline);
            for (int offset = 0; offset < this.thickness; offset++) {
                for (int i = 1; i < cast(int) this.x.length; i++) {
                    graphics.drawLine(left + this.x[i - 1], top + this.upper[i - 1] - offset, left + this.x[i], top + this.upper[i] - offset);
                    graphics.drawLine(left + this.x[i - 1], top + this.lower[i - 1] + offset, left + this.x[i], top + this.lower[i] + offset);
                }
                int last = cast(int) this.x.length - 1;
                graphics.drawLine(left + this.x[last] + offset, top + this.upper[last], left + this.x[last] + offset, top + this.lower[last]);
            }
        }
    }
}

