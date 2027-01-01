/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import java.util.ArrayList;
import java.util.Arrays;
import javax.microedition.lcdui.Graphics;
import org.allbinary.animation.Animation;
import org.allbinary.animation.vector.ARectangleFilledAnimation;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.util.CircularIndexUtil;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDPrimitiveDrawing extends Animation {
    protected final LogUtil logUtil = LogUtil.getInstance();

    public final BasicArrayList[] animationListArray = new BasicArrayList[] {new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD(), new BasicArrayListD()};

    private final CircularIndexUtil circularIndexUtil = CircularIndexUtil.createInstance(this.animationListArray.length);

    public final BasicArrayList colorAnimationInUseList = new BasicArrayListD();

    public final BasicArrayList colorAnimationCacheList = new BasicArrayListD();

    public final BasicArrayList aRetangleFilledAnimationInUseList = new BasicArrayListD();

    public final BasicArrayList aRetangleFilledAnimationCacheList = new BasicArrayListD();

    public BasicArrayList animationList = this.animationListArray[this.animationListArray.length - 1];

    private static final class Stroke extends Animation {
        @groovy.transform.PackageScope int x1;

        @groovy.transform.PackageScope int y1;

        @groovy.transform.PackageScope int x2;

        @groovy.transform.PackageScope int y2;

        @groovy.transform.PackageScope int size;

        @groovy.transform.PackageScope int fill;

        @groovy.transform.PackageScope int outline;

        @groovy.transform.PackageScope int thickness;

        @groovy.transform.PackageScope int opacity;

        @groovy.transform.PackageScope boolean circle;

        @groovy.transform.PackageScope boolean rectangle;

        @groovy.transform.PackageScope int outlineAlpha;

        private void paintWithOutline(final Graphics graphics, final int ax, final int ay, final int bx, final int by) {
            final double sizeRadius = this.rectangle ? 0 : (this.circle ? this.size : this.size * 0.5d);
            final int extent = ((int) Math.ceil(sizeRadius)) + this.thickness;
            final int minX = Math.min(ax, bx);
            final int minY = Math.min(ay, by);
            final int maxX = Math.max(ax, bx);
            final int maxY = Math.max(ay, by);
            final int left = Math.max(graphics.getClipX(), minX - extent);
            final int top = Math.max(graphics.getClipY(), minY - extent);
            final int right = Math.min(graphics.getClipX() + graphics.getClipWidth(), maxX + extent + 1);
            final int bottom = Math.min(graphics.getClipY() + graphics.getClipHeight(), maxY + extent + 1);
            final int width = right - left;
            final int height = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (this.pixels.length < width * height) {
                this.@pixels = new int[width * height];
            }
            final int inside = this.fill < 0 ? 0 : (this.opacity << 24) | (this.fill & 0xffffff);
            final int outside = this.outline < 0 ? 0 : (this.outlineAlpha << 24) | (this.outline & 0xffffff);
            final double dx = bx - ax;
            final double dy = by - ay;
            final double length = dx * dx + dy * dy;
            final double edge = sizeRadius + this.thickness;
            int index = 0;
            for (int row = top; row < bottom; row++) {
                for (int col = left; col < right; col++) {
                    if (this.rectangle) {
                        final int distance = Math.max(Math.max(minX - col, col - maxX + 1), Math.max(minY - row, row - maxY + 1));
                        this.pixels[index++] = distance <= 0 ? inside : distance <= this.thickness ? outside : 0;
                    } else {
                        final double s = length == 0 ? 0 : Math.min(1, Math.max(0, ((col - ax) * dx + (row - ay) * dy) / length));
                        final double x = col - ax - s * dx;
                        final double y = row - ay - s * dy;
                        final double square = x * x + y * y;
                        this.pixels[index++] = square <= sizeRadius * sizeRadius ? inside : square <= edge * edge ? outside : 0;
                    }
                }
            }
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
        }

        private int[] pixels = new int[0];

        private void paintFill(final Graphics graphics, final int ax, final int ay, final int bx, final int by) {
            if (this.opacity == 0 || this.fill < 0) {
                return;
            }
            final int radius = this.circle ? this.size : Math.divideExact((this.size + 1), 2);
            final int left = Math.max(graphics.getClipX(), Math.min(ax, bx) - radius);
            final int top = Math.max(graphics.getClipY(), Math.min(ay, by) - radius);
            final int right = Math.min(graphics.getClipX() + graphics.getClipWidth(), Math.max(ax, bx) + radius + 1);
            final int bottom = Math.min(graphics.getClipY() + graphics.getClipHeight(), Math.max(ay, by) + radius + 1);
            final int width = right - left;
            final int height = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (this.pixels.length < width * height) {
                this.@pixels = new int[width * height];
            }
            Arrays.fill(this.pixels, 0, width * height, 0);
            this.raster(this.pixels, left, top, width, height, ax - this.x1, ay - this.y1);
            graphics.drawRGB(this.pixels, 0, width, left, top, width, height, true);
        }

        private void raster(final int[] buffer, final int minX, final int minY, final int width, final int height, final int originX, final int originY) {
            if (this.opacity == 0 || this.fill < 0) {
                return;
            }
            final int ax = originX + this.x1;
            final int ay = originY + this.y1;
            final int bx = this.circle ? ax : originX + this.x2;
            final int by = this.circle ? ay : originY + this.y2;
            final int radius = this.circle ? this.size : Math.divideExact((this.size + 1), 2);
            final int left = Math.max(minX, Math.min(ax, bx) - radius);
            final int top = Math.max(minY, Math.min(ay, by) - radius);
            final int right = Math.min(minX + width, Math.max(ax, bx) + radius + 1);
            final int bottom = Math.min(minY + height, Math.max(ay, by) + radius + 1);
            final int color = (this.opacity << 24) | (this.fill & 0xffffff);
            final double dx = bx - ax;
            final double dy = by - ay;
            final double length = dx * dx + dy * dy;
            final double extent = this.circle ? this.size : this.size * 0.5d;
            for (int row = top; row < bottom; row++) {
                int index = (row - minY) * width + left - minX;
                for (int col = left; col < right; col++) {
                    final double t = length == 0 ? 0 : Math.max(0, Math.min(1, ((col - ax) * dx + (row - ay) * dy) / length));
                    final double x = col - ax - t * dx;
                    final double y = row - ay - t * dy;
                    if (x * x + y * y <= extent * extent) {
                        buffer[index] = GDPrimitiveDrawing.over(color, buffer[index]);
                    }
                    index++;
                }
            }
        }

        @Override
        public void paintXY(final Graphics graphics, final int x, final int y) {
            final int ax = x + this.x1;
            final int ay = y + this.y1;
            if (this.rectangle || this.outlineAlpha < 255) {
                this.paintWithOutline(graphics, ax, ay, this.circle ? ax : x + this.x2, this.circle ? ay : y + this.y2);
                return;
            }
            if (this.opacity < 255) {
                this.paintFill(graphics, ax, ay, this.circle ? ax : x + this.x2, this.circle ? ay : y + this.y2);
            }
            if (this.circle) {
                if (this.fill >= 0 && this.opacity == 255) {
                    graphics.setColor(((int) 0xff000000L) | this.fill);
                    graphics.fillArc(ax - this.size, ay - this.size, 2 * this.size, 2 * this.size, 0, 360);
                }
                if (this.outline >= 0) {
                    graphics.setColor(((int) 0xff000000L) | this.outline);
                    for (int i = 0; i < this.thickness; i++) {
                        final int radius = this.size + i;
                        graphics.drawArc(ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360);
                    }
                }
                return;
            }
            final int bx = x + this.x2;
            final int by = y + this.y2;
            final boolean horizontal = Math.abs(bx - ax) >= Math.abs(by - ay);
            final int first = -(Math.divideExact(this.size, 2));
            for (int index = -this.thickness; index < this.size + this.thickness; index++) {
                if (index >= 0 && index < this.size && this.opacity < 255) {
                    continue;
                }
                final int color = index < 0 || index >= this.size ? this.outline : this.fill;
                if (color < 0) {
                    continue;
                }
                graphics.setColor(((int) 0xff000000L) | color);
                final int dx = horizontal ? 0 : first + index;
                final int dy = horizontal ? first + index : 0;
                graphics.drawLine(ax + dx, ay + dy, bx + dx, by + dy);
            }
        }

    }

    private int[] composite = new int[0];

    private static int over(final int foreground, final int background) {
        final int front = foreground >>> 24;
        final int back = Math.divideExact((background >>> 24) * (255 - front), 255);
        if (back == 0) {
            return foreground;
        }
        final int alpha = front + back;
        int result = alpha << 24;
        for (int shift = 0; shift <= 16; shift += 8) {
            final int channel = Math.divideExact(((foreground >> shift & 255) * front + (background >> shift & 255) * back), alpha);
            result |= channel << shift;
        }
        return result;
    }

    private int paintStrokes(final Graphics graphics, final BasicArrayList list, final int start, final int x, final int y) {
        int end = start;
        int left = Integer.MAX_VALUE;
        int top = Integer.MAX_VALUE;
        int right = Integer.MIN_VALUE;
        int bottom = Integer.MIN_VALUE;
        while (end < list.size() && list.get(end) instanceof Stroke) {
            final Stroke stroke = ((Stroke) list.get(end));
            if (stroke.@rectangle || stroke.@outlineAlpha < 255 || (stroke.@opacity == 255 && this.clearBetweenFrames) || stroke.@thickness > 0 || stroke.@fill < 0) {
                break;
            }
            final int radius = stroke.@circle ? stroke.@size : Math.divideExact((stroke.@size + 1), 2);
            final int bx = stroke.@circle ? stroke.@x1 : stroke.@x2;
            final int by = stroke.@circle ? stroke.@y1 : stroke.@y2;
            left = Math.min(left, x + Math.min(stroke.@x1, bx) - radius);
            right = Math.max(right, x + Math.max(stroke.@x1, bx) + radius + 1);
            top = Math.min(top, y + Math.min(stroke.@y1, by) - radius);
            bottom = Math.max(bottom, y + Math.max(stroke.@y1, by) + radius + 1);
            end++;
        }
        if (end <= start + 1) {
            return start;
        }
        left = Math.max(left, graphics.getClipX());
        top = Math.max(top, graphics.getClipY());
        right = Math.min(right, graphics.getClipX() + graphics.getClipWidth());
        bottom = Math.min(bottom, graphics.getClipY() + graphics.getClipHeight());
        final int width = right - left;
        final int height = bottom - top;
        if (width <= 0 || height <= 0) {
            return end;
        }
        if (this.composite.length < width * height) {
            this.@composite = new int[width * height];
        }
        Arrays.fill(this.composite, 0, width * height, 0);
        for (int i = start; i < end; i++) {
            final Stroke stroke = ((Stroke) list.get(i));
            stroke.raster(this.composite, left, top, width, height, x, y);
        }
        graphics.drawRGB(this.composite, 0, width, left, top, width, height, true);
        return end;
    }

    private int fill = 0xffffff;

    private int outline;

    @groovy.transform.PackageScope boolean clearBetweenFrames = true;

    private final ArrayList<Stroke> strokes = new ArrayList<>();

    private int strokeIndex;

    private int nextStroke;

    public boolean absolute;

    public boolean filled = true;

    public int fillOpacity = 255;

    public int outlineSize = 1;

    public int outlineOpacity = 255;

    /** A filled strip between two sampled curves sharing ascending horizontal coordinates. */
    private static final class Band extends Animation {
        private final int[] x;

        private final int[] upper;

        private final int[] lower;

        private final int fill;

        private final int outline;

        private final int thickness;

        Band(final int[] x, final int[] upper, final int[] lower, final GDPrimitiveDrawing painter) {
            this.@x = x;
            this.@upper = upper;
            this.@lower = lower;
            this.@fill = painter.@filled && painter.@fillOpacity > 0 ? painter.@fill : -1;
            this.@outline = painter.@outlineOpacity > 0 ? painter.@outline : -1;
            this.@thickness = painter.@outlineSize;
        }

        @Override
        public void paintXY(final Graphics graphics, final int left, final int top) {
            if (this.fill >= 0) {
                graphics.setColor(((int) 0xff000000L) | this.fill);
                final int min = graphics.getClipX() - left;
                final int max = min + graphics.getClipWidth();
                for (int i = 1; i < this.x.length; i++) {
                    final int start = this.x[i - 1];
                    final int width = this.x[i] - start;
                    final int end = Math.min(max, this.x[i]);
                    for (int column = Math.max(min, start); column < end; column++) {
                        final double fraction = (column - start) / ((double) width);
                        final int a = this.upper[i - 1] + ((int) Math.round(fraction * (this.upper[i] - this.upper[i - 1])));
                        final int b = this.lower[i - 1] + ((int) Math.round(fraction * (this.lower[i] - this.lower[i - 1])));
                        graphics.drawLine(left + column, top + a, left + column, top + b);
                    }
                }
            }
            if (this.outline < 0) {
                return;
            }
            graphics.setColor(((int) 0xff000000L) | this.outline);
            for (int offset = 0; offset < this.thickness; offset++) {
                for (int i = 1; i < this.x.length; i++) {
                    graphics.drawLine(left + this.x[i - 1], top + this.upper[i - 1] - offset, left + this.x[i], top + this.upper[i] - offset);
                    graphics.drawLine(left + this.x[i - 1], top + this.lower[i - 1] + offset, left + this.x[i], top + this.lower[i] + offset);
                }
                final int last = this.x.length - 1;
                graphics.drawLine(left + this.x[last] + offset, top + this.upper[last], left + this.x[last] + offset, top + this.lower[last]);
            }
        }

    }

    public void drawBand(final int[] x, final int[] upper, final int[] lower) {
        if (x.length < 2 || x.length != upper.length || x.length != lower.length) {
            return;
        }
        this.animationListArray[this.circularIndexUtil.getIndex()].add(new Band(x, upper, lower, this));
    }

    public void clearShapes() {
        this.animationListArray[this.circularIndexUtil.getIndex()].clear();
        this.@strokeIndex = this.nextStroke;
    }

    public void rectangle(final int x, final int y, final int x2, final int y2) {
        this.draw(false, x, y, x2, y2, 1);
        this.strokes.get(this.strokeIndex - 2).@rectangle = true;
    }

    public void color(final boolean changeFill, final int value) {
        if (changeFill) {
            this.@fill = value;
        } else {
            this.@outline = value;
        }
    }

    public void draw(final boolean circle, final int x, final int y, final int endX, final int endY, final int size) {
        // Alternate parity to keep the displayed frame intact while constructing its successor.
        while (this.strokes.size() <= this.strokeIndex) {
            this.strokes.add(new Stroke());
        }
        final Stroke stroke = this.strokes.get(this.strokeIndex);
        this.@strokeIndex += 2;
        stroke.@circle = circle;
        stroke.@rectangle = false;
        stroke.@outlineAlpha = this.outlineOpacity;
        stroke.@x1 = x;
        stroke.@y1 = y;
        stroke.@x2 = endX;
        stroke.@y2 = endY;
        stroke.@size = Math.max(1, size);
        stroke.@fill = this.filled ? this.fill : -1;
        stroke.@opacity = this.fillOpacity;
        stroke.@outline = this.outline;
        stroke.@thickness = this.outlineSize;
        this.animationListArray[this.circularIndexUtil.getIndex()].add(stroke);
    }

    @Override
    public void nextFrame() {
        if (!this.clearBetweenFrames) {
            this.@animationList = this.animationListArray[this.circularIndexUtil.getIndex()];
            return;
        }
        this.@nextStroke ^= 1;
        this.@strokeIndex = this.nextStroke;
        this.@animationList = this.animationListArray[this.circularIndexUtil.getIndex()];
        this.circularIndexUtil.next();
        //logUtil.put("nextFrame: " + this.animationListArray[this.circularIndexUtil.getIndex()].size(), this, commonStrings.PROCESS);
        this.animationListArray[this.circularIndexUtil.getIndex()].clear();
        this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList);
        this.colorAnimationInUseList.clear();
        this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList);
        this.aRetangleFilledAnimationInUseList.clear();
    }

    public void addFillColor(final BasicColor basicColor) {
        if (this.colorAnimationCacheList.size() == 0) {
            final Animation colorAnimation = new Animation();
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        } else {
            final Animation colorAnimation = ((Animation) this.colorAnimationCacheList.removeAt(this.colorAnimationCacheList.size() - 1));
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        }
    }

    public void addFillRectangle(final int x, final int y, final int x2, final int y2) {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            final ARectangleFilledAnimation rectangleFilledAnimation = new ARectangleFilledAnimation();
            rectangleFilledAnimation.@x = x;
            rectangleFilledAnimation.@y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        } else {
            final ARectangleFilledAnimation rectangleFilledAnimation = ((ARectangleFilledAnimation) this.aRetangleFilledAnimationCacheList.removeAt(this.aRetangleFilledAnimationCacheList.size() - 1));
            rectangleFilledAnimation.@x = x;
            rectangleFilledAnimation.@y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        }
    }

    //    private int lastSize;
    @Override
    public void paintXY(final Graphics graphics, final int x, final int y) {
        final BasicArrayList animationList = this.animationList;
        final int size = animationList.size();
        //        }
        for (int index = 0; index < size; index++) {
            if (animationList.get(index) instanceof Stroke) {
                final int end = this.paintStrokes(graphics, animationList, index, x, y);
                if (end > index) {
                    index = end - 1;
                    continue;
                }
            }
            (((Animation) animationList.get(index))).paintXY(graphics, x, y);
        }
    }

    @Override
    public void paintThreedXYZ(final Graphics graphics, final int x, final int y, final int z) {
        final BasicArrayList animationList = this.animationList;
        final int size = animationList.size();
        Animation animation;
        for (int index = 0; index < size; index++) {
            animation = ((Animation) animationList.get(index));
            animation.paintThreedXYZ(graphics, x, y, z);
        }
    }

}


