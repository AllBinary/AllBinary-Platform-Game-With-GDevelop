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
// package org.allbinary.game.layer

class GDPrimitiveDrawing : Animation
{
    LogUtil@ logUtil;
    BasicArrayList@[]@ animationListArray;
    CircularIndexUtil@ circularIndexUtil_GDPrimitiveDrawing;
    BasicArrayList@ colorAnimationInUseList;
    BasicArrayList@ colorAnimationCacheList;
    BasicArrayList@ aRetangleFilledAnimationInUseList;
    BasicArrayList@ aRetangleFilledAnimationCacheList;
    BasicArrayList@ animationList;
    int[]@ composite_GDPrimitiveDrawing;
    int fill_GDPrimitiveDrawing;
    int outline_GDPrimitiveDrawing;
    bool clearBetweenFrames;
    ArrayList@ strokes_GDPrimitiveDrawing;
    int strokeIndex_GDPrimitiveDrawing;
    int nextStroke_GDPrimitiveDrawing;
    bool absolute;
    bool filled;
    int fillOpacity;
    int outlineSize;
    int outlineOpacity;

    // Java field initializers run after the super constructor
    void jfields_GDPrimitiveDrawing()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.animationListArray = array<BasicArrayList@> = {BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD(), BasicArrayListD().jinit_BasicArrayListD()};
    @this.circularIndexUtil_GDPrimitiveDrawing = CircularIndexUtil::createInstance(int(this.animationListArray.length()));
    @this.colorAnimationInUseList = BasicArrayListD().jinit_BasicArrayListD();
    @this.colorAnimationCacheList = BasicArrayListD().jinit_BasicArrayListD();
    @this.aRetangleFilledAnimationInUseList = BasicArrayListD().jinit_BasicArrayListD();
    @this.aRetangleFilledAnimationCacheList = BasicArrayListD().jinit_BasicArrayListD();
    @this.animationList = this.animationListArray[int(this.animationListArray.length()) - 1];
    @this.composite_GDPrimitiveDrawing = array<int>(0);
    this.fill_GDPrimitiveDrawing = int(0xffffff);
    
    this.clearBetweenFrames = true;
    @this.strokes_GDPrimitiveDrawing = ArrayList().jinit_ArrayList();
    
    
    
    this.filled = true;
    this.fillOpacity = 255;
    this.outlineSize = 1;
    this.outlineOpacity = 255;
    }

    GDPrimitiveDrawing@ jinit_GDPrimitiveDrawing()
    {
        this.jinit_Animation();
        this.jfields_GDPrimitiveDrawing();
        return this;
    }
    

    int paintStrokes(Graphics@ graphics, BasicArrayList@ list, int start, int x, int y)
    {
        int end = start;
        int left = Integer::MAX_VALUE;
        int top = Integer::MAX_VALUE;
        int right = Integer::MIN_VALUE;
        int bottom = Integer::MIN_VALUE;
        while (end < list.size() && (cast<GDPrimitiveDrawing_Stroke>(list.get(end)) !is null)) {
            GDPrimitiveDrawing_Stroke@ stroke = cast<GDPrimitiveDrawing_Stroke>(list.get(end));
            if (stroke.rectangle || stroke.outlineAlpha < 255 || (stroke.opacity == 255 && this.clearBetweenFrames) || stroke.thickness > 0 || stroke.fill < 0) {
                break;
            }
            int radius = (stroke.circle ? stroke.size : (stroke.size + 1) / 2);
            int bx = (stroke.circle ? stroke.x1 : stroke.x2);
            int by = (stroke.circle ? stroke.y1 : stroke.y2);
            left = Math::min(left, x + Math::min(stroke.x1, bx) - radius);
            right = Math::max(right, x + Math::max(stroke.x1, bx) + radius + 1);
            top = Math::min(top, y + Math::min(stroke.y1, by) - radius);
            bottom = Math::max(bottom, y + Math::max(stroke.y1, by) + radius + 1);
            end++;
        }
        if (end <= start + 1) {
            return start;
        }
        left = Math::max(left, graphics.getClipX());
        top = Math::max(top, graphics.getClipY());
        right = Math::min(right, graphics.getClipX() + graphics.getClipWidth());
        bottom = Math::min(bottom, graphics.getClipY() + graphics.getClipHeight());
        int width = right - left;
        int height = bottom - top;
        if (width <= 0 || height <= 0) {
            return end;
        }
        if (int(this.composite_GDPrimitiveDrawing.length()) < width * height) {
            @this.composite_GDPrimitiveDrawing = array<int>(width * height);
        }
        Arrays::fill(this.composite_GDPrimitiveDrawing, 0, width * height, 0);
        for (int i = start; i < end; i++) {
            GDPrimitiveDrawing_Stroke@ stroke = cast<GDPrimitiveDrawing_Stroke>(list.get(i));
            stroke.raster(this.composite_GDPrimitiveDrawing, left, top, width, height, x, y);
        }
        graphics.drawRGB(this.composite_GDPrimitiveDrawing, 0, width, left, top, width, height, true);
        return end;
    }
    

    void drawBand(int[]@ x, int[]@ upper, int[]@ lower)
    {
        if (int(x.length()) < 2 || int(x.length()) != int(upper.length()) || int(x.length()) != int(lower.length())) {
            return;
        }
        this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].add(GDPrimitiveDrawing_Band().jinit_GDPrimitiveDrawing_Band(x, upper, lower, this));
    }
    

    void clearShapes()
    {
        this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].clear();
        this.strokeIndex_GDPrimitiveDrawing = this.nextStroke_GDPrimitiveDrawing;
    }
    

    void rectangle(int x, int y, int x2, int y2)
    {
        this.draw(false, x, y, x2, y2, 1);
        (cast<GDPrimitiveDrawing_Stroke>(this.strokes_GDPrimitiveDrawing.get(this.strokeIndex_GDPrimitiveDrawing - 2))).rectangle = true;
    }
    

    void color(bool changeFill, int value)
    {
        if (changeFill) {
            this.fill_GDPrimitiveDrawing = value;
        } else {
            this.outline_GDPrimitiveDrawing = value;
        }
    }
    

    void draw(bool circle, int x, int y, int endX, int endY, int size)
    {
        while (this.strokes_GDPrimitiveDrawing.size() <= this.strokeIndex_GDPrimitiveDrawing) {
            this.strokes_GDPrimitiveDrawing.add(GDPrimitiveDrawing_Stroke().jinit_GDPrimitiveDrawing_Stroke());
        }
        GDPrimitiveDrawing_Stroke@ stroke = cast<GDPrimitiveDrawing_Stroke>(this.strokes_GDPrimitiveDrawing.get(this.strokeIndex_GDPrimitiveDrawing));
        this.strokeIndex_GDPrimitiveDrawing += 2;
        stroke.circle = circle;
        stroke.rectangle = false;
        stroke.outlineAlpha = this.outlineOpacity;
        stroke.x1 = x;
        stroke.y1 = y;
        stroke.x2 = endX;
        stroke.y2 = endY;
        stroke.size = Math::max(1, size);
        stroke.fill = (this.filled ? this.fill_GDPrimitiveDrawing : -1);
        stroke.opacity = this.fillOpacity;
        stroke.outline = this.outline_GDPrimitiveDrawing;
        stroke.thickness = this.outlineSize;
        this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].add(stroke);
    }
    

    void nextFrame()
    {
        if (!this.clearBetweenFrames) {
            @this.animationList = this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()];
            return;
        }
        this.nextStroke_GDPrimitiveDrawing ^= 1;
        this.strokeIndex_GDPrimitiveDrawing = this.nextStroke_GDPrimitiveDrawing;
        @this.animationList = this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()];
        this.circularIndexUtil_GDPrimitiveDrawing.next();
        this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].clear();
        this.colorAnimationCacheList.addAllList(this.colorAnimationInUseList);
        this.colorAnimationInUseList.clear();
        this.aRetangleFilledAnimationCacheList.addAllList(this.aRetangleFilledAnimationInUseList);
        this.aRetangleFilledAnimationInUseList.clear();
    }
    

    void addFillColor(BasicColor@ basicColor)
    {
        if (this.colorAnimationCacheList.size() == 0) {
            Animation@ colorAnimation = Animation().jinit_Animation();
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        } else {
            Animation@ colorAnimation = cast<Animation>(this.colorAnimationCacheList.removeAt(this.colorAnimationCacheList.size() - 1));
            colorAnimation.setBasicColorP(basicColor);
            this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].add(colorAnimation);
            this.colorAnimationInUseList.add(colorAnimation);
        }
    }
    

    void addFillRectangle(int x, int y, int x2, int y2)
    {
        if (this.aRetangleFilledAnimationCacheList.size() == 0) {
            ARectangleFilledAnimation@ rectangleFilledAnimation = ARectangleFilledAnimation().jinit_ARectangleFilledAnimation();
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        } else {
            ARectangleFilledAnimation@ rectangleFilledAnimation = cast<ARectangleFilledAnimation>(this.aRetangleFilledAnimationCacheList.removeAt(this.aRetangleFilledAnimationCacheList.size() - 1));
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth(x2 - x);
            rectangleFilledAnimation.setHeight(y2 - y);
            this.animationListArray[this.circularIndexUtil_GDPrimitiveDrawing.getIndex()].add(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation);
        }
    }
    

    void paintXY(Graphics@ graphics, int x, int y)
    {
        BasicArrayList@ animationList = this.animationList;
        int size = animationList.size();
        for (int index = 0; index < size; index++) {
            if ((cast<GDPrimitiveDrawing_Stroke>(animationList.get(index)) !is null)) {
                int end = this.paintStrokes(graphics, animationList, index, x, y);
                if (end > index) {
                    index = end - 1;
                    continue;
                }
            }
            (cast<Animation>(animationList.get(index))).paintXY(graphics, x, y);
        }
    }
    

    void paintThreedXYZ(Graphics@ graphics, int x, int y, int z)
    {
        BasicArrayList@ animationList = this.animationList;
        int size = animationList.size();
        Animation@ animation;
        for (int index = 0; index < size; index++) {
            @animation = cast<Animation>(animationList.get(index));
            animation.paintThreedXYZ(graphics, x, y, z);
        }
    }
}

namespace GDPrimitiveDrawing
{
    

    int over(int foreground, int background)
    {
        int front = foreground >> 24;
        int back = (background >> 24) * (255 - front) / 255;
        if (back == 0) {
            return foreground;
        }
        int alpha = front + back;
        int result = alpha << 24;
        for (int shift = 0; shift <= 16; shift += 8) {
            int channel = (alpha == -1 ? jdiv(alpha, ((foreground >>> shift & 255) * front + (background >>> shift & 255) * back)) : ((foreground >>> shift & 255) * front + (background >>> shift & 255) * back) / alpha);
            result |= channel << shift;
        }
        return result;
    }
}

class GDPrimitiveDrawing_Stroke : Animation
{
    int x1;
    int y1;
    int x2;
    int y2;
    int size;
    int fill_GDPrimitiveDrawing;
    int outline_GDPrimitiveDrawing;
    int thickness_Band;
    int opacity;
    bool circle;
    bool rectangle;
    int outlineAlpha;
    int[]@ pixels_Stroke;

    // Java field initializers run after the super constructor
    void jfields_GDPrimitiveDrawing_Stroke()
    {
        
        
        
        
        
        
        
        
        
        
        
        
        @this.pixels_Stroke = array<int>(0);
    }

    GDPrimitiveDrawing_Stroke@ jinit_GDPrimitiveDrawing_Stroke()
    {
        this.jinit_Animation();
        this.jfields_GDPrimitiveDrawing_Stroke();
        return this;
    }
        

        void paintWithOutline(Graphics@ graphics, int ax, int ay, int bx, int by)
        {
            double sizeRadius = (this.rectangle ? 0 : ((this.circle ? this.size : double(this.size) * 0.5)));
            int extent = int(jdoubleToInt(Math::ceil(sizeRadius))) + this.thickness_Band;
            int minX = Math::min(ax, bx);
            int minY = Math::min(ay, by);
            int maxX = Math::max(ax, bx);
            int maxY = Math::max(ay, by);
            int left = Math::max(graphics.getClipX(), minX - extent);
            int top = Math::max(graphics.getClipY(), minY - extent);
            int right = Math::min(graphics.getClipX() + graphics.getClipWidth(), maxX + extent + 1);
            int bottom = Math::min(graphics.getClipY() + graphics.getClipHeight(), maxY + extent + 1);
            int width = right - left;
            int height = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (int(this.pixels_Stroke.length()) < width * height) {
                @this.pixels_Stroke = array<int>(width * height);
            }
            int inside = (this.fill_GDPrimitiveDrawing < 0 ? 0 : (this.opacity << 24) | (this.fill_GDPrimitiveDrawing & int(0xffffff)));
            int outside = (this.outline_GDPrimitiveDrawing < 0 ? 0 : (this.outlineAlpha << 24) | (this.outline_GDPrimitiveDrawing & int(0xffffff)));
            double dx = double(bx - ax);
            double dy = double(by - ay);
            double length = dx * dx + dy * dy;
            double edge = sizeRadius + double(this.thickness_Band);
            int index = 0;
            for (int row = top; row < bottom; row++) {
                for (int col = left; col < right; col++) {
                    if (this.rectangle) {
                        auto jo1 = Math::max(minX - col, col - maxX + 1); int distance = Math::max(jo1, Math::max(minY - row, row - maxY + 1));
                        this.pixels_Stroke[index++] = (distance <= 0 ? inside : (distance <= this.thickness_Band ? outside : 0));
                    } else {
                        double s = (length == 0.0 ? 0 : Math::min(1, Math::max(0, (length == 0 ? jdiv(length, (double((col - ax)) * dx + double((row - ay)) * dy)) : (double((col - ax)) * dx + double((row - ay)) * dy) / length))));
                        double x = double(col - ax) - s * dx;
                        double y = double(row - ay) - s * dy;
                        double square = x * x + y * y;
                        this.pixels_Stroke[index++] = (square <= sizeRadius * sizeRadius ? inside : (square <= edge * edge ? outside : 0));
                    }
                }
            }
            graphics.drawRGB(this.pixels_Stroke, 0, width, left, top, width, height, true);
        }
        

        void paintFill(Graphics@ graphics, int ax, int ay, int bx, int by)
        {
            if (this.opacity == 0 || this.fill_GDPrimitiveDrawing < 0) {
                return;
            }
            int radius = (this.circle ? this.size : (this.size + 1) / 2);
            auto jo2 = graphics.getClipX(); int left = Math::max(jo2, Math::min(ax, bx) - radius);
            auto jo3 = graphics.getClipY(); int top = Math::max(jo3, Math::min(ay, by) - radius);
            auto jo4 = graphics.getClipX() + graphics.getClipWidth(); int right = Math::min(jo4, Math::max(ax, bx) + radius + 1);
            auto jo5 = graphics.getClipY() + graphics.getClipHeight(); int bottom = Math::min(jo5, Math::max(ay, by) + radius + 1);
            int width = right - left;
            int height = bottom - top;
            if (width <= 0 || height <= 0) {
                return;
            }
            if (int(this.pixels_Stroke.length()) < width * height) {
                @this.pixels_Stroke = array<int>(width * height);
            }
            Arrays::fill(this.pixels_Stroke, 0, width * height, 0);
            this.raster(this.pixels_Stroke, left, top, width, height, ax - this.x1, ay - this.y1);
            graphics.drawRGB(this.pixels_Stroke, 0, width, left, top, width, height, true);
        }
        

        void raster(int[]@ buffer, int minX, int minY, int width, int height, int originX, int originY)
        {
            if (this.opacity == 0 || this.fill_GDPrimitiveDrawing < 0) {
                return;
            }
            int ax = originX + this.x1;
            int ay = originY + this.y1;
            int bx = (this.circle ? ax : originX + this.x2);
            int by = (this.circle ? ay : originY + this.y2);
            int radius = (this.circle ? this.size : (this.size + 1) / 2);
            int left = Math::max(minX, Math::min(ax, bx) - radius);
            int top = Math::max(minY, Math::min(ay, by) - radius);
            int right = Math::min(minX + width, Math::max(ax, bx) + radius + 1);
            int bottom = Math::min(minY + height, Math::max(ay, by) + radius + 1);
            int color = (this.opacity << 24) | (this.fill_GDPrimitiveDrawing & int(0xffffff));
            double dx = double(bx - ax);
            double dy = double(by - ay);
            double length = dx * dx + dy * dy;
            double extent = (this.circle ? this.size : double(this.size) * 0.5);
            for (int row = top; row < bottom; row++) {
                int index = (row - minY) * width + left - minX;
                for (int col = left; col < right; col++) {
                    double t = (length == 0.0 ? 0 : Math::max(0, Math::min(1, (length == 0 ? jdiv(length, (double((col - ax)) * dx + double((row - ay)) * dy)) : (double((col - ax)) * dx + double((row - ay)) * dy) / length))));
                    double x = double(col - ax) - t * dx;
                    double y = double(row - ay) - t * dy;
                    if (x * x + y * y <= extent * extent) {
                        buffer[index] = GDPrimitiveDrawing::over(color, buffer[index]);
                    }
                    index++;
                }
            }
        }
        

        void paintXY(Graphics@ graphics, int x, int y)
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
                if (this.fill_GDPrimitiveDrawing >= 0 && this.opacity == 255) {
                    graphics.setColor(int(0xff000000) | this.fill_GDPrimitiveDrawing);
                    graphics.fillArc(ax - this.size, ay - this.size, 2 * this.size, 2 * this.size, 0, 360);
                }
                if (this.outline_GDPrimitiveDrawing >= 0) {
                    graphics.setColor(int(0xff000000) | this.outline_GDPrimitiveDrawing);
                    for (int i = 0; i < this.thickness_Band; i++) {
                        int radius = this.size + i;
                        graphics.drawArc(ax - radius, ay - radius, 2 * radius, 2 * radius, 0, 360);
                    }
                }
                return;
            }
            int bx = x + this.x2;
            int by = y + this.y2;
            bool horizontal = Math::abs(bx - ax) >= Math::abs(by - ay);
            int first = -(this.size / 2);
            for (int index = -this.thickness_Band; index < this.size + this.thickness_Band; index++) {
                if (index >= 0 && index < this.size && this.opacity < 255) {
                    continue;
                }
                int color = (index < 0 || index >= this.size ? this.outline_GDPrimitiveDrawing : this.fill_GDPrimitiveDrawing);
                if (color < 0) {
                    continue;
                }
                graphics.setColor(int(0xff000000) | color);
                int dx = (horizontal ? 0 : first + index);
                int dy = (horizontal ? first + index : 0);
                graphics.drawLine(ax + dx, ay + dy, bx + dx, by + dy);
            }
        }
}

// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
class GDPrimitiveDrawing_Band : Animation
{
    int[]@ x_Band;
    int[]@ upper_Band;
    int[]@ lower_Band;
    int fill_GDPrimitiveDrawing;
    int outline_GDPrimitiveDrawing;
    int thickness_Band;
        

        GDPrimitiveDrawing_Band@ jinit_GDPrimitiveDrawing_Band(int[]@ x, int[]@ upper, int[]@ lower, GDPrimitiveDrawing@ painter)
        {
            this.jinit_Animation();
            @this.x_Band = x;
            @this.upper_Band = upper;
            @this.lower_Band = lower;
            this.fill_GDPrimitiveDrawing = (painter.filled && painter.fillOpacity > 0 ? painter.fill_GDPrimitiveDrawing : -1);
            this.outline_GDPrimitiveDrawing = (painter.outlineOpacity > 0 ? painter.outline_GDPrimitiveDrawing : -1);
            this.thickness_Band = painter.outlineSize;
            return this;
        }
        

        void paintXY(Graphics@ graphics, int left, int top)
        {
            if (this.fill_GDPrimitiveDrawing >= 0) {
                graphics.setColor(int(0xff000000) | this.fill_GDPrimitiveDrawing);
                int min = graphics.getClipX() - left;
                int max = min + graphics.getClipWidth();
                for (int i = 1; i < int(this.x_Band.length()); i++) {
                    int start = this.x_Band[i - 1];
                    int width = this.x_Band[i] - start;
                    int end = Math::min(max, this.x_Band[i]);
                    for (int column = Math::max(min, start); column < end; column++) {
                        double fraction = jdiv(double(width), double((column - start)));
                        int a = this.upper_Band[i - 1] + int(Math::round(fraction * double((this.upper_Band[i] - this.upper_Band[i - 1]))));
                        int b = this.lower_Band[i - 1] + int(Math::round(fraction * double((this.lower_Band[i] - this.lower_Band[i - 1]))));
                        graphics.drawLine(left + column, top + a, left + column, top + b);
                    }
                }
            }
            if (this.outline_GDPrimitiveDrawing < 0) {
                return;
            }
            graphics.setColor(int(0xff000000) | this.outline_GDPrimitiveDrawing);
            for (int offset = 0; offset < this.thickness_Band; offset++) {
                for (int i = 1; i < int(this.x_Band.length()); i++) {
                    graphics.drawLine(left + this.x_Band[i - 1], top + this.upper_Band[i - 1] - offset, left + this.x_Band[i], top + this.upper_Band[i] - offset);
                    graphics.drawLine(left + this.x_Band[i - 1], top + this.lower_Band[i - 1] + offset, left + this.x_Band[i], top + this.lower_Band[i] + offset);
                }
                int last = int(this.x_Band.length()) - 1;
                graphics.drawLine(left + this.x_Band[last] + offset, top + this.upper_Band[last], left + this.x_Band[last] + offset, top + this.lower_Band[last]);
            }
        }
}

