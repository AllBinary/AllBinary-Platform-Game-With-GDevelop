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

using System;
using System.Linq;
using java.util;
using Arrays = java.util.Arrays;
using Graphics = javax.microedition.lcdui.Graphics;
using Animation = org.allbinary.animation.Animation;
using ARectangleFilledAnimation = org.allbinary.animation.vector.ARectangleFilledAnimation;
using BasicColor = org.allbinary.graphics.color.BasicColor;
//using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using CircularIndexUtil = org.allbinary.util.CircularIndexUtil;

namespace org.allbinary.game.layer;

public class GDPrimitiveDrawing : Animation
{
    public readonly LogUtil logUtil;
    public readonly BasicArrayList[] animationListArray;
    private readonly CircularIndexUtil circularIndexUtil;
    public readonly BasicArrayList colorAnimationInUseList;
    public readonly BasicArrayList colorAnimationCacheList;
    public readonly BasicArrayList aRetangleFilledAnimationInUseList;
    public readonly BasicArrayList aRetangleFilledAnimationCacheList;
    public BasicArrayList animationList;
    public class Stroke : Animation
    {
        public int x1 = 0;
        public int y1 = 0;
        public int x2 = 0;
        public int y2 = 0;
        public int size = 0;
        public int fill;
        public int outline;
        public int thickness;
        public int opacity = 0;
        public bool circle = false;
        public bool rectangle = false;
        public int outlineAlpha = 0;
        internal void paintWithOutline(Graphics graphics, int ax, int ay, int bx, int by)
        {
            double sizeRadius = (this.rectangle ? 0 : ((this.circle ? this.size : ((double) this.size) * 0.5)));
            int extent = ((int) Math.Ceiling(sizeRadius)) + this.thickness;
            int minX = Math.Min(ax, bx);
            int minY = Math.Min(ay, by);
            int maxX = Math.Max(ax, bx);
            int maxY = Math.Max(ay, by);
            int left = Math.Max(graphics.getClipX(), minX - extent);
            int top = Math.Max(graphics.getClipY(), minY - extent);
            int right = Math.Min(JavaOps.plus(graphics.getClipX(), graphics.getClipWidth()), maxX + extent + 1);
            int bottom = Math.Min(JavaOps.plus(graphics.getClipY(), graphics.getClipHeight()), maxY + extent + 1);
            int width = right - left;
            int height = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (this.pixels.Length < width * height) {
                this.pixels = new int[width * height];
            }
            int inside = (this.fill < 0 ? 0 : (this.opacity << 24) | (this.fill & 0xffffff));
            int outside = (this.outline < 0 ? 0 : (this.outlineAlpha << 24) | (this.outline & 0xffffff));
            double dx = ((double) (bx - ax));
            double dy = ((double) (by - ay));
            double length = dx * dx + dy * dy;
            double edge = sizeRadius + ((double) this.thickness);
            int index = 0;
            for (int row = top; row < bottom; row++) {
                for (int col = left; col < right; col++) {
                    if (this.rectangle) {
                        int distance = Math.Max(Math.Max(minX - col, col - maxX + 1), Math.Max(minY - row, row - maxY + 1));
                        this.pixels[index++] = (distance <= 0 ? inside : (distance <= this.thickness ? outside : 0));
                    } else {
                        double s = (length == 0.0 ? 0 : Math.Min(1, Math.Max(0, (((double) (col - ax)) * dx + ((double) (row - ay)) * dy) / length)));
                        double x = ((double) (col - ax)) - s * dx;
                        double y = ((double) (row - ay)) - s * dy;
                        double square = x * x + y * y;
                        this.pixels[index++] = (square <= sizeRadius * sizeRadius ? inside : (square <= edge * edge ? outside : 0));
                    }
                }
            }
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
        }

        internal int[] pixels = new int[0];
        internal void paintFill(Graphics graphics, int ax, int ay, int bx, int by)
        {
            if (this.opacity == 0 || this.fill < 0) {
                return;
            }
            int radius = (this.circle ? this.size : (this.size + 1) / 2);
            int left = Math.Max(graphics.getClipX(), Math.Min(ax, bx) - radius);
            int top = Math.Max(graphics.getClipY(), Math.Min(ay, by) - radius);
            int right = Math.Min(JavaOps.plus(graphics.getClipX(), graphics.getClipWidth()), Math.Max(ax, bx) + radius + 1);
            int bottom = Math.Min(JavaOps.plus(graphics.getClipY(), graphics.getClipHeight()), Math.Max(ay, by) + radius + 1);
            int width = right - left;
            int height = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (this.pixels.Length < width * height) {
                this.pixels = new int[width * height];
            }
            Arrays.fill(this.pixels, 0, width * height, 0);
            this.raster(this.pixels, left, top, width, height, ax - this.x1, ay - this.y1);
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
        }

        internal void raster(int[] buffer, int minX, int minY, int width, int height, int originX, int originY)
        {
            if (this.opacity == 0 || this.fill < 0) {
                return;
            }
            int ax = originX + this.x1;
            int ay = originY + this.y1;
            int bx = (this.circle ? ax : originX + this.x2);
            int by = (this.circle ? ay : originY + this.y2);
            int radius = (this.circle ? this.size : (this.size + 1) / 2);
            int left = Math.Max(minX, Math.Min(ax, bx) - radius);
            int top = Math.Max(minY, Math.Min(ay, by) - radius);
            int right = Math.Min(minX + width, Math.Max(ax, bx) + radius + 1);
            int bottom = Math.Min(minY + height, Math.Max(ay, by) + radius + 1);
            int color = (this.opacity << 24) | (this.fill & 0xffffff);
            double dx = ((double) (bx - ax));
            double dy = ((double) (by - ay));
            double length = dx * dx + dy * dy;
            double extent = (this.circle ? this.size : ((double) this.size) * 0.5);
            for (int row = top; row < bottom; row++) {
                int index = (row - minY) * width + left - minX;
                for (int col = left; col < right; col++) {
                    double t = (length == 0.0 ? 0 : Math.Max(0, Math.Min(1, (((double) (col - ax)) * dx + ((double) (row - ay)) * dy) / length)));
                    double x = ((double) (col - ax)) - t * dx;
                    double y = ((double) (row - ay)) - t * dy;
                    if (x * x + y * y <= extent * extent) {
                        buffer[index] = GDPrimitiveDrawing.over(color, buffer[index]);
                    }
                    index++;
                }
            }
        }

        public override void paintXY(Graphics graphics, int x, int y)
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
                    graphics.setColor(unchecked((int) 0xff000000) | this.fill);
                    graphics.fillArc(ax - this.size, ay - this.size, 2 * this.size, 2 * this.size, 0, 360);
                }
                if (this.outline >= 0) {
                    graphics.setColor(unchecked((int) 0xff000000) | this.outline);
                    for (int i = 0; i < this.thickness; i++) {
                        int radius = this.size + i;
                        graphics.drawArc(ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360);
                    }
                }
                return;
            }
            int bx = x + this.x2;
            int by = y + this.y2;
            bool horizontal = JavaOps.abs(bx - ax) >= JavaOps.abs(by - ay);
            int first = -(this.size / 2);
            for (int index = -this.thickness; index < this.size + this.thickness; index++) {
                if (index >= 0 && index < this.size && this.opacity < 255) {
                    continue;
                }
                int color = (index < 0 || index >= this.size ? this.outline : this.fill);
                if (color < 0) {
                    continue;
                }
                graphics.setColor(unchecked((int) 0xff000000) | color);
                int dx = (horizontal ? 0 : first + index);
                int dy = (horizontal ? first + index : 0);
                graphics.drawLine(ax + dx, ay + dy, bx + dx, by + dy);
            }
        }

    }
    private int[] composite;
    private static int over(int foreground, int background)
    {
        int front = foreground >>> 24;
        int back = (background >>> 24) * (255 - front) / 255;
        if (back == 0) {
            return foreground;
        }
        int alpha = front + back;
        int result = alpha << 24;
        for (int shift = 0; shift <= 16; shift += 8) {
            int channel = JavaOps.div(((foreground >> shift & 255) * front + (background >> shift & 255) * back), alpha);
            result |= channel << shift;
        }
        return result;
    }

    private int paintStrokes(Graphics graphics, BasicArrayList list, int start, int x, int y)
    {
        int end = start;
        int left = int.MaxValue;
        int top = int.MaxValue;
        int right = int.MinValue;
        int bottom = int.MinValue;
        while (end < list.size() && list.get(end) is Stroke) {
            Stroke stroke_swtLocal0 = ((Stroke) list.get(end));
            if (stroke_swtLocal0.rectangle || stroke_swtLocal0.outlineAlpha < 255 || (stroke_swtLocal0.opacity == 255 && this.clearBetweenFrames) || stroke_swtLocal0.thickness > 0 || stroke_swtLocal0.fill < 0) {
                break;
            }
            int radius = (stroke_swtLocal0.circle ? stroke_swtLocal0.size : (stroke_swtLocal0.size + 1) / 2);
            int bx = (stroke_swtLocal0.circle ? stroke_swtLocal0.x1 : stroke_swtLocal0.x2);
            int by = (stroke_swtLocal0.circle ? stroke_swtLocal0.y1 : stroke_swtLocal0.y2);
            left = Math.Min(left, x + Math.Min(stroke_swtLocal0.x1, bx) - radius);
            right = Math.Max(right, x + Math.Max(stroke_swtLocal0.x1, bx) + radius + 1);
            top = Math.Min(top, y + Math.Min(stroke_swtLocal0.y1, by) - radius);
            bottom = Math.Max(bottom, y + Math.Max(stroke_swtLocal0.y1, by) + radius + 1);
            end++;
        }
        if (end <= start + 1) {
            return start;
        }
        left = Math.Max(left, graphics.getClipX());
        top = Math.Max(top, graphics.getClipY());
        right = Math.Min(right, JavaOps.plus(graphics.getClipX(), graphics.getClipWidth()));
        bottom = Math.Min(bottom, JavaOps.plus(graphics.getClipY(), graphics.getClipHeight()));
        int width = right - left;
        int height = bottom - top;
        if (width <= 0 || height <= 0) {
            return end;
        }
        if (this.composite.Length < width * height) {
            this.composite = new int[width * height];
        }
        Arrays.fill(this.composite, 0, width * height, 0);
        for (int i = start; i < end; i++) {
            Stroke stroke_swtLocal1 = ((Stroke) list.get(i));
            stroke_swtLocal1.raster(this.composite, left, top, width, height, x, y);
        }
        graphics.drawRGB(this.composite, 0, width, left, top, width, height, true);
        return end;
    }

    private int fill;
    private int outline;
    public bool clearBetweenFrames;
    private readonly ArrayList<Stroke> strokes;
    private int strokeIndex = 0;
    private int nextStroke = 0;
    public bool absolute = false;
    public bool filled;
    public int fillOpacity;
    public int outlineSize;
    public int outlineOpacity;
    // A filled strip between two sampled curves sharing ascending horizontal coordinates. 
    public class Band : Animation
    {
        internal readonly int[] x;
        internal readonly int[] upper;
        internal readonly int[] lower;
        internal readonly int fill;
        internal readonly int outline;
        internal readonly int thickness;
        public Band(int[] x, int[] upper, int[] lower, GDPrimitiveDrawing painter)
        {
            this.x = x;
            this.upper = upper;
            this.lower = lower;
            this.fill = (painter.filled && painter.fillOpacity > 0 ? painter.fill : -1);
            this.outline = (painter.outlineOpacity > 0 ? painter.outline : -1);
            this.thickness = painter.outlineSize;
        }

        public override void paintXY(Graphics graphics, int left, int top)
        {
            if (this.fill >= 0) {
                graphics.setColor(unchecked((int) 0xff000000) | this.fill);
                int min = graphics.getClipX() - left;
                int max = min + graphics.getClipWidth();
                for (int i_swtLocal2 = 1; i_swtLocal2 < this.x.Length; i_swtLocal2++) {
                    int start = this.x[i_swtLocal2 - 1];
                    int width = this.x[i_swtLocal2] - start;
                    int end = Math.Min(max, this.x[i_swtLocal2]);
                    for (int column = Math.Max(min, start); column < end; column++) {
                        double fraction = ((double) (column - start)) / ((double) width);
                        int a = this.upper[i_swtLocal2 - 1] + ((int) global::java.lang.JavaMath.round(fraction * ((double) (this.upper[i_swtLocal2] - this.upper[i_swtLocal2 - 1]))));
                        int b = this.lower[i_swtLocal2 - 1] + ((int) global::java.lang.JavaMath.round(fraction * ((double) (this.lower[i_swtLocal2] - this.lower[i_swtLocal2 - 1]))));
                        graphics.drawLine(left + column, top + a, left + column, top + b);
                    }
                }
            }
            if (this.outline < 0) {
                return;
            }
            graphics.setColor(unchecked((int) 0xff000000) | this.outline);
            for (int offset = 0; offset < this.thickness; offset++) {
                for (int i_swtLocal3 = 1; i_swtLocal3 < this.x.Length; i_swtLocal3++) {
                    graphics.drawLine(left + this.x[i_swtLocal3 - 1], top + this.upper[i_swtLocal3 - 1] - offset, left + this.x[i_swtLocal3], top + this.upper[i_swtLocal3] - offset);
                    graphics.drawLine(left + this.x[i_swtLocal3 - 1], top + this.lower[i_swtLocal3 - 1] + offset, left + this.x[i_swtLocal3], top + this.lower[i_swtLocal3] + offset);
                }
                int last = this.x.Length - 1;
                graphics.drawLine(left + this.x[last] + offset, top + this.upper[last], left + this.x[last] + offset, top + this.lower[last]);
            }
        }

    }
    public virtual void drawBand(int[] x, int[] upper, int[] lower)
    {
        if (x.Length < 2 || x.Length != upper.Length || x.Length != lower.Length) {
            return;
        }
        this.animationListArray[this.circularIndexUtil.getIndex()].add(new Band(x, upper, lower, this));
    }

    public virtual void clearShapes()
    {
        this.animationListArray[this.circularIndexUtil.getIndex()].clear();
        this.strokeIndex = this.nextStroke;
    }

    public virtual void rectangle(int x, int y, int x2, int y2)
    {
        this.draw(false, x, y, x2, y2, 1);
        this.strokes.get(this.strokeIndex - 2).rectangle = true;
    }

    public virtual void color(bool changeFill, int value)
    {
        if (changeFill) {
            this.fill = value;
        } else {
            this.outline = value;
        }
    }

    public virtual void draw(bool circle, int x, int y, int endX, int endY, int size)
    {
        while (this.strokes.size() <= this.strokeIndex) {
            this.strokes.add(new Stroke());
        }
        Stroke stroke = this.strokes.get(this.strokeIndex);
        this.strokeIndex += 2;
        stroke.circle = circle;
        stroke.rectangle = false;
        stroke.outlineAlpha = this.outlineOpacity;
        stroke.x1 = x;
        stroke.y1 = y;
        stroke.x2 = endX;
        stroke.y2 = endY;
        stroke.size = Math.Max(1, size);
        stroke.fill = (this.filled ? this.fill : -1);
        stroke.opacity = this.fillOpacity;
        stroke.outline = this.outline;
        stroke.thickness = this.outlineSize;
        this.animationListArray[this.circularIndexUtil.getIndex()].add(stroke);
    }

    public override void nextFrame()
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

    public virtual void addFillColor(BasicColor basicColor)
    {
        if (this.colorAnimationCacheList.size() == 0) {
            Animation colorAnimation_swtLocal5 = new Animation();
            colorAnimation_swtLocal5.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation_swtLocal5);
            this.colorAnimationInUseList.add(colorAnimation_swtLocal5);
        } else {
            Animation colorAnimation_swtLocal4 = ((Animation) this.colorAnimationCacheList.removeAt(this.colorAnimationCacheList.size() - 1));
            colorAnimation_swtLocal4.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation_swtLocal4);
            this.colorAnimationInUseList.add(colorAnimation_swtLocal4);
        }
    }

    public virtual void addFillRectangle(int x, int y, int x2, int y2)
    {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            ARectangleFilledAnimation rectangleFilledAnimation_swtLocal7 = new ARectangleFilledAnimation();
            rectangleFilledAnimation_swtLocal7.x = x;
            rectangleFilledAnimation_swtLocal7.y = y;
            rectangleFilledAnimation_swtLocal7.setWidth(x2 - x);
            rectangleFilledAnimation_swtLocal7.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation_swtLocal7);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation_swtLocal7);
        } else {
            ARectangleFilledAnimation rectangleFilledAnimation_swtLocal6 = ((ARectangleFilledAnimation) this.aRetangleFilledAnimationCacheList.removeAt(this.aRetangleFilledAnimationCacheList.size() - 1));
            rectangleFilledAnimation_swtLocal6.x = x;
            rectangleFilledAnimation_swtLocal6.y = y;
            rectangleFilledAnimation_swtLocal6.setWidth(x2 - x);
            rectangleFilledAnimation_swtLocal6.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation_swtLocal6);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation_swtLocal6);
        }
    }

    public override void paintXY(Graphics graphics, int x, int y)
    {
        BasicArrayList animationList = this.animationList;
        int size = animationList.size();
        for (int index = 0; index < size; index++) {
            if (animationList.get(index) is Stroke) {
                int end = this.paintStrokes(graphics, animationList, index, x, y);
                if (end > index) {
                    index = end - 1;
                    continue;
                }
            }
            (((Animation) animationList.get(index))).paintXY(graphics, x, y);
        }
    }

    public override void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
        BasicArrayList animationList = this.animationList;
        int size = animationList.size();
        Animation animation = null;
        for (int index = 0; index < size; index++) {
            animation = ((Animation) animationList.get(index));
            animation.paintThreedXYZ(graphics, x, y, z);
        }
    }

    public GDPrimitiveDrawing()
    {
        this.logUtil = LogUtil.getInstance();
        this.animationListArray = new BasicArrayList[] { new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD() };
        this.circularIndexUtil = CircularIndexUtil.createInstance(this.animationListArray.Length);
        this.colorAnimationInUseList = new BasicArrayListD();
        this.colorAnimationCacheList = new BasicArrayListD();
        this.aRetangleFilledAnimationInUseList = new BasicArrayListD();
        this.aRetangleFilledAnimationCacheList = new BasicArrayListD();
        this.animationList = this.animationListArray[this.animationListArray.Length - 1];
        this.composite = new int[0];
        this.fill = 0xffffff;
        this.clearBetweenFrames = true;
        this.strokes = new ArrayList<Stroke>();
        this.filled = true;
        this.fillOpacity = 255;
        this.outlineSize = 1;
        this.outlineOpacity = 255;
    }

}

