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

::GDPrimitiveDrawing <- class(::Animation) {
    static jclassname = "GDPrimitiveDrawing";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    logUtil = null;
    animationListArray = null;
    circularIndexUtil = null;
    colorAnimationInUseList = null;
    colorAnimationCacheList = null;
    aRetangleFilledAnimationInUseList = null;
    aRetangleFilledAnimationCacheList = null;
    animationList = null;
    composite = null;
    fill = 0;
    outline = 0;
    clearBetweenFrames = false;
    strokes = null;
    strokeIndex = 0;
    nextStroke = 0;
    absolute = false;
    filled = false;
    fillOpacity = 0;
    outlineSize = 0;
    outlineOpacity = 0;

    function initFields_GDPrimitiveDrawing() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.animationListArray = [::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0(), ::BasicArrayListD().jinit_BasicArrayListD_0()];
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.animationListArray.len());
        this.colorAnimationInUseList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.colorAnimationCacheList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.aRetangleFilledAnimationInUseList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.aRetangleFilledAnimationCacheList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.animationList = this.animationListArray[::jint(this.animationListArray.len() - 1)];
        this.composite = ::jnewarray(0, 0);
        this.fill = 0xffffff;
        ;
        this.clearBetweenFrames = true;
        this.strokes = ::ArrayList().jinit_ArrayList_0();
        ;
        ;
        ;
        this.filled = true;
        this.fillOpacity = 255;
        this.outlineSize = 1;
        this.outlineOpacity = 255;
    }

    function jinit_GDPrimitiveDrawing_0() {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_GDPrimitiveDrawing();
        return this;
    }
    

    function over_2(foreground, background) {
        local front = ::jint((foreground & 0xFFFFFFFF) >>> (24 & 31));
        local back = (::jint((::jint((background & 0xFFFFFFFF) >>> (24 & 31))) * (::jint(255 - front))) / 255);
        if ((back == 0)) {
            return foreground;
        }
        local alpha = ::jint(front + back);
        local result = ::jint(alpha << (24 & 31));
        for (local shift = 0; (shift <= 16); shift += (shift <= 2147483639 ? 8 : 8 - 4294967296)) {
            local channel = ::jint((::jint(::jint((((foreground >> (shift & 31)) & 255)) * front) + ::jint((((background >> (shift & 31)) & 255)) * back))) / alpha);
            result = (result | ::jint(channel << (shift & 31)));
        }
        return result;
    }
    

    function paintStrokes_5(graphics, list, start, x, y) {
        local end = start;
        local left = ::Integer.staticGet_MAX_VALUE();
        local top = ::Integer.staticGet_MAX_VALUE();
        local right = ::Integer.staticGet_MIN_VALUE();
        local bottom = ::Integer.staticGet_MIN_VALUE();
        while (((end < list.size_0()) && ::jinstanceof(list.get_1(end), "GDPrimitiveDrawing_Stroke"))) {
            local stroke = list.get_1(end);
            if (((((stroke.rectangle || (stroke.outlineAlpha < 255)) || (((stroke.opacity == 255) && this.clearBetweenFrames))) || (stroke.thickness > 0)) || (stroke.fill < 0))) {
                break;
            }
            local radius = (stroke.circle ? stroke.size : (((stroke.size + 1)) / 2));
            local bx = (stroke.circle ? stroke.x1 : stroke.x2);
            local by = (stroke.circle ? stroke.y1 : stroke.y2);
            left = ::Math.min_2(left, ((x + ::Math.min_2(stroke.x1, bx)) - radius));
            right = ::Math.max_2(right, (((x + ::Math.max_2(stroke.x1, bx)) + radius) + 1));
            top = ::Math.min_2(top, ((y + ::Math.min_2(stroke.y1, by)) - radius));
            bottom = ::Math.max_2(bottom, (((y + ::Math.max_2(stroke.y1, by)) + radius) + 1));
            end += (end != 2147483647 ? 1 : -4294967295);
        }
        if ((end <= ::jint(start + 1))) {
            return start;
        }
        left = ::Math.max_2(left, graphics.getClipX_0());
        top = ::Math.max_2(top, graphics.getClipY_0());
        right = ::Math.min_2(right, (graphics.getClipX_0() + graphics.getClipWidth_0()));
        bottom = ::Math.min_2(bottom, (graphics.getClipY_0() + graphics.getClipHeight_0()));
        local width = ::jint(right - left);
        local height = ::jint(bottom - top);
        if (((width <= 0) || (height <= 0))) {
            return end;
        }
        if ((this.composite.len() < ::jint(width * height))) {
            this.composite = ::jnewarray(::jint(width * height), 0);
        }
        ::Arrays.fill_4(this.composite, 0, ::jint(width * height), 0);
        for (local i = start; (i < end); i++) {
            local stroke = list.get_1(i);
            stroke.raster_7(this.composite, left, top, width, height, x, y);
        }
        graphics.drawRGB_8(this.composite, 0, width, left, top, width, height, true);
        return end;
    }
    

    function drawBand_3(x, upper, lower) {
        if ((((x.len() < 2) || (x.len() != upper.len())) || (x.len() != lower.len()))) {
            return;
        }
        this.animationListArray[this.circularIndexUtil.getIndex_0()].add_1(::GDPrimitiveDrawing_Band().jinit_GDPrimitiveDrawing_Band_4(x, upper, lower, this));
    }
    

    function clearShapes_0() {
        this.animationListArray[this.circularIndexUtil.getIndex_0()].clear_0();
        this.strokeIndex = this.nextStroke;
    }
    

    function rectangle_4(x, y, x2, y2) {
        this.draw_6(false, x, y, x2, y2, 1);
        this.strokes.get_1(::jint(this.strokeIndex - 2)).rectangle = true;
    }
    

    function color_2(changeFill, value) {
        if (changeFill) {
            this.fill = value;
        } else {
            this.outline = value;
        }
    }
    

    function draw_6(circle, x, y, endX, endY, size) {
        while ((this.strokes.size_0() <= this.strokeIndex)) {
            this.strokes.add_1(::GDPrimitiveDrawing_Stroke().jinit_GDPrimitiveDrawing_Stroke_0());
        }
        local stroke = this.strokes.get_1(this.strokeIndex);
        this.strokeIndex += (this.strokeIndex <= 2147483645 ? 2 : 2 - 4294967296);
        stroke.circle = circle;
        stroke.rectangle = false;
        stroke.outlineAlpha = this.outlineOpacity;
        stroke.x1 = x;
        stroke.y1 = y;
        stroke.x2 = endX;
        stroke.y2 = endY;
        stroke.size = ::Math.max_2(1, size);
        stroke.fill = (this.filled ? this.fill : ::jint(-1));
        stroke.opacity = this.fillOpacity;
        stroke.outline = this.outline;
        stroke.thickness = this.outlineSize;
        this.animationListArray[this.circularIndexUtil.getIndex_0()].add_1(stroke);
    }
    

    function nextFrame_0() {
        if (!this.clearBetweenFrames) {
            this.animationList = this.animationListArray[this.circularIndexUtil.getIndex_0()];
            return;
        }
        this.nextStroke = (this.nextStroke ^ 1);
        this.strokeIndex = this.nextStroke;
        this.animationList = this.animationListArray[this.circularIndexUtil.getIndex_0()];
        this.circularIndexUtil.next_0();
        this.animationListArray[this.circularIndexUtil.getIndex_0()].clear_0();
        this.colorAnimationCacheList.addAllList_1(this.colorAnimationInUseList);
        this.colorAnimationInUseList.clear_0();
        this.aRetangleFilledAnimationCacheList.addAllList_1(this.aRetangleFilledAnimationInUseList);
        this.aRetangleFilledAnimationInUseList.clear_0();
    }
    

    function addFillColor_1(basicColor) {
        if ((this.colorAnimationCacheList.size_0() == 0)) {
            local colorAnimation = ::Animation().jinit_Animation_0();
            colorAnimation.setBasicColorP_1(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex_0()].add_1(colorAnimation);
            this.colorAnimationInUseList.add_1(colorAnimation);
        } else {
            local colorAnimation = this.colorAnimationCacheList.removeAt_1(::jint(this.colorAnimationCacheList.size_0() - 1));
            colorAnimation.setBasicColorP_1(basicColor);
            this.animationListArray[this.circularIndexUtil.getIndex_0()].add_1(colorAnimation);
            this.colorAnimationInUseList.add_1(colorAnimation);
        }
    }
    

    function addFillRectangle_4(x, y, x2, y2) {
        if ((this.aRetangleFilledAnimationCacheList.size_0() == 0)) {
            local rectangleFilledAnimation = ::ARectangleFilledAnimation().jinit_ARectangleFilledAnimation_0();
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth_1(::jint(x2 - x));
            rectangleFilledAnimation.setHeight_1(::jint(y2 - y));
            this.animationListArray[this.circularIndexUtil.getIndex_0()].add_1(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add_1(rectangleFilledAnimation);
        } else {
            local rectangleFilledAnimation = this.aRetangleFilledAnimationCacheList.removeAt_1(::jint(this.aRetangleFilledAnimationCacheList.size_0() - 1));
            rectangleFilledAnimation.x = x;
            rectangleFilledAnimation.y = y;
            rectangleFilledAnimation.setWidth_1(::jint(x2 - x));
            rectangleFilledAnimation.setHeight_1(::jint(y2 - y));
            this.animationListArray[this.circularIndexUtil.getIndex_0()].add_1(rectangleFilledAnimation);
            this.aRetangleFilledAnimationInUseList.add_1(rectangleFilledAnimation);
        }
    }
    

    function paintXY_3(graphics, x, y) {
        local animationList = this.animationList;
        local size = animationList.size_0();
        for (local index = 0; (index < size); index++) {
            if (::jinstanceof(animationList.get_1(index), "GDPrimitiveDrawing_Stroke")) {
                local end = this.paintStrokes_5(graphics, animationList, index, x, y);
                if ((end > index)) {
                    index = ::jint(end - 1);
                    continue;
                }
            }
            (animationList.get_1(index)).paintXY_3(graphics, x, y);
        }
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
        local animationList = this.animationList;
        local size = animationList.size_0();
        local animation = null;
        for (local index = 0; (index < size); index++) {
            animation = animationList.get_1(index);
            animation.paintThreedXYZ_4(graphics, x, y, z);
        }
    }
}

::GDPrimitiveDrawing_Stroke <- class(::Animation) {
    static jclassname = "GDPrimitiveDrawing_Stroke";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    x1 = 0;
    y1 = 0;
    x2 = 0;
    y2 = 0;
    size = 0;
    fill = 0;
    outline = 0;
    thickness = 0;
    opacity = 0;
    circle = false;
    rectangle = false;
    outlineAlpha = 0;
    pixels = null;

    function initFields_GDPrimitiveDrawing_Stroke() {
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            ;
            this.pixels = ::jnewarray(0, 0);
    }

    function jinit_GDPrimitiveDrawing_Stroke_0() {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_GDPrimitiveDrawing_Stroke();
        return this;
    }
        

        function paintWithOutline_5(graphics, ax, ay, bx, by) {
            local sizeRadius = (this.rectangle ? 0 : ((this.circle ? this.size : ((this.size).tofloat() * 0.5))));
            local extent = ::jint(::jd2i(::Math.ceil_1(sizeRadius)) + this.thickness);
            local minX = ::Math.min_2(ax, bx);
            local minY = ::Math.min_2(ay, by);
            local maxX = ::Math.max_2(ax, bx);
            local maxY = ::Math.max_2(ay, by);
            local left = ::Math.max_2(graphics.getClipX_0(), ::jint(minX - extent));
            local top = ::Math.max_2(graphics.getClipY_0(), ::jint(minY - extent));
            local right = ::Math.min_2((graphics.getClipX_0() + graphics.getClipWidth_0()), ::jint(::jint(maxX + extent) + 1));
            local bottom = ::Math.min_2((graphics.getClipY_0() + graphics.getClipHeight_0()), ::jint(::jint(maxY + extent) + 1));
            local width = ::jint(right - left);
            local height = ::jint(bottom - top);
            if (((width <= 0) || (height <= 0))) {
                return;
            }
            if ((this.pixels.len() < ::jint(width * height))) {
                this.pixels = ::jnewarray(::jint(width * height), 0);
            }
            local inside = ((this.fill < 0) ? 0 : ((::jint(this.opacity << (24 & 31))) | ((this.fill & 0xffffff))));
            local outside = ((this.outline < 0) ? 0 : ((::jint(this.outlineAlpha << (24 & 31))) | ((this.outline & 0xffffff))));
            local dx = (::jint(bx - ax)).tofloat();
            local dy = (::jint(by - ay)).tofloat();
            local length = ((dx * dx) + (dy * dy));
            local edge = (sizeRadius + (this.thickness).tofloat());
            local index = 0;
            for (local row = top; (row < bottom); row++) {
                for (local col = left; (col < right); col++) {
                    if (this.rectangle) {
                        local distance = ::Math.max_2(::Math.max_2(::jint(minX - col), ::jint(::jint(col - maxX) + 1)), ::Math.max_2(::jint(minY - row), ::jint(::jint(row - maxY) + 1)));
                        { let jan1 = this.pixels; let jix1 = index++; jan1[jix1] = ((distance <= 0) ? inside : ((distance <= this.thickness) ? outside : 0)) };
                    } else {
                        local s = ((length == 0.0) ? 0 : ::Math.min_2(1, ::Math.max_2(0, (length != 0 ? (((((::jint(col - ax))).tofloat() * dx) + (((::jint(row - ay))).tofloat() * dy))) / length : ::jfdiv((((((::jint(col - ax))).tofloat() * dx) + (((::jint(row - ay))).tofloat() * dy))), length)))));
                        local x = ((::jint(col - ax)).tofloat() - (s * dx));
                        local y = ((::jint(row - ay)).tofloat() - (s * dy));
                        local square = ((x * x) + (y * y));
                        { let jan1 = this.pixels; let jix1 = index++; jan1[jix1] = ((square <= (sizeRadius * sizeRadius)) ? inside : ((square <= (edge * edge)) ? outside : 0)) };
                    }
                }
            }
            graphics.drawRGB_8(this.pixels, 0, width, left, top, width, height, true);
        }
        

        function paintFill_5(graphics, ax, ay, bx, by) {
            if (((this.opacity == 0) || (this.fill < 0))) {
                return;
            }
            local radius = (this.circle ? this.size : ((::jint(this.size + 1)) / 2));
            local left = ::Math.max_2(graphics.getClipX_0(), (::Math.min_2(ax, bx) - radius));
            local top = ::Math.max_2(graphics.getClipY_0(), (::Math.min_2(ay, by) - radius));
            local right = ::Math.min_2((graphics.getClipX_0() + graphics.getClipWidth_0()), ((::Math.max_2(ax, bx) + radius) + 1));
            local bottom = ::Math.min_2((graphics.getClipY_0() + graphics.getClipHeight_0()), ((::Math.max_2(ay, by) + radius) + 1));
            local width = ::jint(right - left);
            local height = ::jint(bottom - top);
            if (((width <= 0) || (height <= 0))) {
                return;
            }
            if ((this.pixels.len() < ::jint(width * height))) {
                this.pixels = ::jnewarray(::jint(width * height), 0);
            }
            ::Arrays.fill_4(this.pixels, 0, ::jint(width * height), 0);
            this.raster_7(this.pixels, left, top, width, height, ::jint(ax - this.x1), ::jint(ay - this.y1));
            graphics.drawRGB_8(this.pixels, 0, width, left, top, width, height, true);
        }
        

        function raster_7(buffer, minX, minY, width, height, originX, originY) {
            if (((this.opacity == 0) || (this.fill < 0))) {
                return;
            }
            local ax = ::jint(originX + this.x1);
            local ay = ::jint(originY + this.y1);
            local bx = (this.circle ? ax : ::jint(originX + this.x2));
            local by = (this.circle ? ay : ::jint(originY + this.y2));
            local radius = (this.circle ? this.size : ((::jint(this.size + 1)) / 2));
            local left = ::Math.max_2(minX, (::Math.min_2(ax, bx) - radius));
            local top = ::Math.max_2(minY, (::Math.min_2(ay, by) - radius));
            local right = ::Math.min_2(::jint(minX + width), ((::Math.max_2(ax, bx) + radius) + 1));
            local bottom = ::Math.min_2(::jint(minY + height), ((::Math.max_2(ay, by) + radius) + 1));
            local color = ((::jint(this.opacity << (24 & 31))) | ((this.fill & 0xffffff)));
            local dx = (::jint(bx - ax)).tofloat();
            local dy = (::jint(by - ay)).tofloat();
            local length = ((dx * dx) + (dy * dy));
            local extent = (this.circle ? this.size : ((this.size).tofloat() * 0.5));
            for (local row = top; (row < bottom); row++) {
                local index = ::jint(::jint(::jint((::jint(row - minY)) * width) + left) - minX);
                for (local col = left; (col < right); col++) {
                    local t = ((length == 0.0) ? 0 : ::Math.max_2(0, ::Math.min_2(1, (length != 0 ? (((((::jint(col - ax))).tofloat() * dx) + (((::jint(row - ay))).tofloat() * dy))) / length : ::jfdiv((((((::jint(col - ax))).tofloat() * dx) + (((::jint(row - ay))).tofloat() * dy))), length)))));
                    local x = ((::jint(col - ax)).tofloat() - (t * dx));
                    local y = ((::jint(row - ay)).tofloat() - (t * dy));
                    if ((((x * x) + (y * y)) <= (extent * extent))) {
                        buffer[index] = ::GDPrimitiveDrawing.over_2(color, buffer[index]);
                    }
                    index += (index != 2147483647 ? 1 : -4294967295);
                }
            }
        }
        

        function paintXY_3(graphics, x, y) {
            local ax = ::jint(x + this.x1);
            local ay = ::jint(y + this.y1);
            if ((this.rectangle || (this.outlineAlpha < 255))) {
                this.paintWithOutline_5(graphics, ax, ay, (this.circle ? ax : ::jint(x + this.x2)), (this.circle ? ay : ::jint(y + this.y2)));
                return;
            }
            if ((this.opacity < 255)) {
                this.paintFill_5(graphics, ax, ay, (this.circle ? ax : ::jint(x + this.x2)), (this.circle ? ay : ::jint(y + this.y2)));
            }
            if (this.circle) {
                if (((this.fill >= 0) && (this.opacity == 255))) {
                    graphics.setColor_1((::jint(0xff000000) | this.fill));
                    graphics.fillArc_6(::jint(ax - this.size), ::jint(ay - this.size), ::jint(2 * this.size), ::jint(2 * this.size), 0, 360);
                }
                if ((this.outline >= 0)) {
                    graphics.setColor_1((::jint(0xff000000) | this.outline));
                    for (local i = 0; (i < this.thickness); i++) {
                        local radius = ::jint(this.size + i);
                        graphics.drawArc_6(::jint(ax - radius), ::jint(ay - radius), ::jint(2 * radius), ::jint(2 * radius), 0, 360);
                    }
                }
                return;
            }
            local bx = ::jint(x + this.x2);
            local by = ::jint(y + this.y2);
            local horizontal = (::Math.abs_1(::jint(bx - ax)) >= ::Math.abs_1(::jint(by - ay)));
            local first = ::jint(-((this.size / 2)));
            for (local index = ::jint(-this.thickness); (index < ::jint(this.size + this.thickness)); index++) {
                if ((((index >= 0) && (index < this.size)) && (this.opacity < 255))) {
                    continue;
                }
                local color = (((index < 0) || (index >= this.size)) ? this.outline : this.fill);
                if ((color < 0)) {
                    continue;
                }
                graphics.setColor_1((::jint(0xff000000) | color));
                local dx = (horizontal ? 0 : ::jint(first + index));
                local dy = (horizontal ? ::jint(first + index) : 0);
                graphics.drawLine_4(::jint(ax + dx), ::jint(ay + dy), ::jint(bx + dx), ::jint(by + dy));
            }
        }
}

// A filled strip between two sampled curves sharing ascending horizontal coordinates. 
::GDPrimitiveDrawing_Band <- class(::Animation) {
    static jclassname = "GDPrimitiveDrawing_Band";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    x = null;
    upper = null;
    lower = null;
    fill = 0;
    outline = 0;
    thickness = 0;

    function initFields_GDPrimitiveDrawing_Band() {
            ;
            ;
            ;
            ;
            ;
            ;
    }
        

        function jinit_GDPrimitiveDrawing_Band_4(x, upper, lower, painter) {
            ::Animation.jinit_Animation_0.call(this);
            this.initFields_GDPrimitiveDrawing_Band();
            this.x = x;
            this.upper = upper;
            this.lower = lower;
            this.fill = ((painter.filled && (painter.fillOpacity > 0)) ? painter.fill : ::jint(-1));
            this.outline = ((painter.outlineOpacity > 0) ? painter.outline : ::jint(-1));
            this.thickness = painter.outlineSize;
            return this;
        }
        

        function paintXY_3(graphics, left, top) {
            if ((this.fill >= 0)) {
                graphics.setColor_1((::jint(0xff000000) | this.fill));
                local min = (graphics.getClipX_0() - left);
                local max = (min + graphics.getClipWidth_0());
                for (local i = 1; (i < this.x.len()); i++) {
                    local start = this.x[::jint(i - 1)];
                    local width = ::jint(this.x[i] - start);
                    local end = ::Math.min_2(max, this.x[i]);
                    for (local column = ::Math.max_2(min, start); (column < end); column++) {
                        local fraction = ::jfdiv((((::jint(column - start))).tofloat()).tofloat(), (width).tofloat());
                        local a = ::jint(this.upper[::jint(i - 1)] + ::jint(::Math.round_1((fraction * ((::jint(this.upper[i] - this.upper[::jint(i - 1)]))).tofloat()))));
                        local b = ::jint(this.lower[::jint(i - 1)] + ::jint(::Math.round_1((fraction * ((::jint(this.lower[i] - this.lower[::jint(i - 1)]))).tofloat()))));
                        graphics.drawLine_4(::jint(left + column), ::jint(top + a), ::jint(left + column), ::jint(top + b));
                    }
                }
            }
            if ((this.outline < 0)) {
                return;
            }
            graphics.setColor_1((::jint(0xff000000) | this.outline));
            for (local offset = 0; (offset < this.thickness); offset++) {
                for (local i = 1; (i < this.x.len()); i++) {
                    graphics.drawLine_4(::jint(left + this.x[::jint(i - 1)]), ::jint(::jint(top + this.upper[::jint(i - 1)]) - offset), ::jint(left + this.x[i]), ::jint(::jint(top + this.upper[i]) - offset));
                    graphics.drawLine_4(::jint(left + this.x[::jint(i - 1)]), ::jint(::jint(top + this.lower[::jint(i - 1)]) + offset), ::jint(left + this.x[i]), ::jint(::jint(top + this.lower[i]) + offset));
                }
                local last = ::jint(this.x.len() - 1);
                graphics.drawLine_4(::jint(::jint(left + this.x[last]) + offset), ::jint(top + this.upper[last]), ::jint(::jint(left + this.x[last]) + offset), ::jint(top + this.lower[last]));
            }
        }
}


