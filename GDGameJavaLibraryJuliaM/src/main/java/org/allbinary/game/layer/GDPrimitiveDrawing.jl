#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.ArrayList
# java-import java.util.Arrays
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.vector.ARectangleFilledAnimation
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.CircularIndexUtil

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDPrimitiveDrawing <: JObject
    logUtil::Any
    animationListArray::Any
    circularIndexUtil_pGDPrimitiveDrawing::Any
    colorAnimationInUseList::Any
    colorAnimationCacheList::Any
    aRetangleFilledAnimationInUseList::Any
    aRetangleFilledAnimationCacheList::Any
    animationList::Any
    composite_pGDPrimitiveDrawing::Any
    fill_pGDPrimitiveDrawing::Int32
    outline_pGDPrimitiveDrawing::Int32
    clearBetweenFrames::Bool
    strokes_pGDPrimitiveDrawing::Any
    strokeIndex_pGDPrimitiveDrawing::Int32
    nextStroke_pGDPrimitiveDrawing::Int32
    absolute::Bool
    filled::Bool
    fillOpacity::Int32
    outlineSize::Int32
    outlineOpacity::Int32
    GDPrimitiveDrawing() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), false, nothing, Int32(0), Int32(0), false, false, Int32(0), Int32(0), Int32(0))
end


function initFieldsGDPrimitiveDrawing(this::GDPrimitiveDrawing)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.animationListArray = Any[AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD()]
    this.circularIndexUtil_pGDPrimitiveDrawing = AllBinary.createInstance(CircularIndexUtil, jArrayLength(this.animationListArray))
    this.colorAnimationInUseList = AllBinary.newBasicArrayListD()
    this.colorAnimationCacheList = AllBinary.newBasicArrayListD()
    this.aRetangleFilledAnimationInUseList = AllBinary.newBasicArrayListD()
    this.aRetangleFilledAnimationCacheList = AllBinary.newBasicArrayListD()
    this.animationList = this.animationListArray[jArrayLength(this.animationListArray) - (1 % Int32) + 1]
    this.composite_pGDPrimitiveDrawing = jNewArray(Int32, (0 % Int32), Int32(0))
    this.fill_pGDPrimitiveDrawing = (0xffffff % Int32)
    
    this.clearBetweenFrames = true
    this.strokes_pGDPrimitiveDrawing = AllBinary.newArrayList()
    
    
    
    this.filled = true
    this.fillOpacity = (255 % Int32)
    this.outlineSize = (1 % Int32)
    this.outlineOpacity = (255 % Int32)
    nothing
end

function initGDPrimitiveDrawing(this::GDPrimitiveDrawing)
    jInitBase(:Animation, this)
    initFieldsGDPrimitiveDrawing(this)
end

function newGDPrimitiveDrawing()
    this = GDPrimitiveDrawing()
    initGDPrimitiveDrawing(this)
    this
end


function over(::Type{GDPrimitiveDrawing}, foreground, background)
        foreground = jAs(Int32, foreground)
        background = jAs(Int32, background)
        local front::Int32 = foreground >>> (24 % Int32)
        local back::Int32 = jDivide((background >>> (24 % Int32)) * ((255 % Int32) - front), (255 % Int32))
        if back == (0 % Int32)
            return foreground
        end
        local alpha::Int32 = front + back
        local result::Int32 = alpha << (24 % Int32)
        let
            local shift::Int32 = (0 % Int32)
            while shift <= (16 % Int32)
            local channel::Int32 = jDivide((((jShr(foreground, shift)) & (255 % Int32)) * front + ((jShr(background, shift)) & (255 % Int32)) * back), alpha)
            result |= jShl(channel, shift)
                shift += (8 % Int32)
            end
        end
        return result
end


function paintStrokes(this::GDPrimitiveDrawing, graphics::jOverloadType(:Graphics), list::jOverloadType(:BasicArrayList), start, x, y)
        start = jAs(Int32, start)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local end_::Int32 = start
        local left::Int32 = staticGet_MAX_VALUE(Integer)
        local top::Int32 = staticGet_MAX_VALUE(Integer)
        local right::Int32 = staticGet_MIN_VALUE(Integer)
        local bottom::Int32 = staticGet_MIN_VALUE(Integer)
        while end_ < AllBinary.size(list) && Base.isa(AllBinary.get(list, end_), Stroke)
            local stroke = (AllBinary.get(list, end_))
            if stroke.rectangle || stroke.outlineAlpha < (255 % Int32) || (stroke.opacity == (255 % Int32) && this.clearBetweenFrames) || stroke.thickness > (0 % Int32) || stroke.fill < (0 % Int32)
                break
            end
            local radius::Int32 = (stroke.circle ? stroke.size : jDivide((jAdd(stroke.size, (1 % Int32))), (2 % Int32)))
            local bx::Int32 = (stroke.circle ? jConditionalAs(stroke.x1, jConditionalType(jFieldType(stroke, :x1), jFieldType(stroke, :x2))) : jConditionalAs(stroke.x2, jConditionalType(jFieldType(stroke, :x1), jFieldType(stroke, :x2))))
            local by::Int32 = (stroke.circle ? jConditionalAs(stroke.y1, jConditionalType(jFieldType(stroke, :y1), jFieldType(stroke, :y2))) : jConditionalAs(stroke.y2, jConditionalType(jFieldType(stroke, :y1), jFieldType(stroke, :y2))))
            left = Base.min(left, jSub(jAdd(x, Base.min(stroke.x1, bx)), radius))
            right = Base.max(right, jAdd(jAdd(jAdd(x, Base.max(stroke.x1, bx)), radius), (1 % Int32)))
            top = Base.min(top, jSub(jAdd(y, Base.min(stroke.y1, by)), radius))
            bottom = Base.max(bottom, jAdd(jAdd(jAdd(y, Base.max(stroke.y1, by)), radius), (1 % Int32)))
            end_ += Int32(1)
        end
        if end_ <= start + (1 % Int32)
            return start
        end
        left = Base.max(left, AllBinary.getClipX(graphics))
        top = Base.max(top, AllBinary.getClipY(graphics))
        right = Base.min(right, jAdd(AllBinary.getClipX(graphics), AllBinary.getClipWidth(graphics)))
        bottom = Base.min(bottom, jAdd(AllBinary.getClipY(graphics), AllBinary.getClipHeight(graphics)))
        local width::Int32 = right - left
        local height::Int32 = bottom - top
        if width <= (0 % Int32) || height <= (0 % Int32)
            return end_
        end
        if jArrayLength(this.composite_pGDPrimitiveDrawing) < width * height
            this.composite_pGDPrimitiveDrawing = jNewArray(Int32, width * height, Int32(0))
        end
        AllBinary.fill(Arrays, this.composite_pGDPrimitiveDrawing, (0 % Int32), width * height, (0 % Int32))
        let
            local i::Int32 = start
            while i < end_
            stroke = (AllBinary.get(list, i))
            AllBinary.raster(stroke, this.composite_pGDPrimitiveDrawing, left, top, width, height, x, y)
                i += Int32(1)
            end
        end
        AllBinary.drawRGB(graphics, this.composite_pGDPrimitiveDrawing, (0 % Int32), width, left, top, width, height, true)
        return end_
end


function drawBand(this::GDPrimitiveDrawing, x, upper, lower)
        if jArrayLength(x) < (2 % Int32) || jArrayLength(x) != jArrayLength(upper) || jArrayLength(x) != jArrayLength(lower)
            return
        end
        AllBinary.add(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1], AllBinary.newBand(x, upper, lower, this))
        nothing
end


function clearShapes(this::GDPrimitiveDrawing)
        AllBinary.clear(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1])
        this.strokeIndex_pGDPrimitiveDrawing = this.nextStroke_pGDPrimitiveDrawing
        nothing
end


function rectangle(this::GDPrimitiveDrawing, x, y, x2, y2)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        x2 = jAs(Int32, x2)
        y2 = jAs(Int32, y2)
        AllBinary.draw(this, false, x, y, x2, y2, (1 % Int32))
        AllBinary.get(this.strokes_pGDPrimitiveDrawing, this.strokeIndex_pGDPrimitiveDrawing - (2 % Int32)).rectangle = true
        nothing
end


function color(this::GDPrimitiveDrawing, changeFill, value)
        if changeFill
            this.fill_pGDPrimitiveDrawing = value
        else
            this.outline_pGDPrimitiveDrawing = value
        end
        nothing
end


function draw(this::GDPrimitiveDrawing, circle, x, y, endX, endY, size)
        size = jAs(Int32, size)
        while AllBinary.size(this.strokes_pGDPrimitiveDrawing) <= this.strokeIndex_pGDPrimitiveDrawing
            AllBinary.add(this.strokes_pGDPrimitiveDrawing, AllBinary.newStroke())
        end
        local stroke = AllBinary.get(this.strokes_pGDPrimitiveDrawing, this.strokeIndex_pGDPrimitiveDrawing)
        this.strokeIndex_pGDPrimitiveDrawing += (2 % Int32)
        stroke.circle = circle
        stroke.rectangle = false
        stroke.outlineAlpha = this.outlineOpacity
        stroke.x1 = x
        stroke.y1 = y
        stroke.x2 = endX
        stroke.y2 = endY
        stroke.size = Base.max((1 % Int32), size)
        stroke.fill = (this.filled ? this.fill_pGDPrimitiveDrawing : -(1 % Int32))
        stroke.opacity = this.fillOpacity
        stroke.outline = this.outline_pGDPrimitiveDrawing
        stroke.thickness = this.outlineSize
        AllBinary.add(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1], stroke)
        nothing
end


function nextFrame(this::GDPrimitiveDrawing)
        if !this.clearBetweenFrames
            this.animationList = this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1]
            return
        end
        this.nextStroke_pGDPrimitiveDrawing ⊻= (1 % Int32)
        this.strokeIndex_pGDPrimitiveDrawing = this.nextStroke_pGDPrimitiveDrawing
        this.animationList = this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1]
        AllBinary.next(this.circularIndexUtil_pGDPrimitiveDrawing)
        AllBinary.clear(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1])
        AllBinary.addAllList(this.colorAnimationCacheList, this.colorAnimationInUseList)
        AllBinary.clear(this.colorAnimationInUseList)
        AllBinary.addAllList(this.aRetangleFilledAnimationCacheList, this.aRetangleFilledAnimationInUseList)
        AllBinary.clear(this.aRetangleFilledAnimationInUseList)
        nothing
end


function addFillColor(this::GDPrimitiveDrawing, basicColor::jOverloadType(:BasicColor))
        if AllBinary.size(this.colorAnimationCacheList) == (0 % Int32)
            colorAnimation = AllBinary.newAnimation()
            AllBinary.setBasicColorP(colorAnimation, basicColor)
            AllBinary.add(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1], colorAnimation)
            AllBinary.add(this.colorAnimationInUseList, colorAnimation)
        else
            local colorAnimation = (AllBinary.removeAt(this.colorAnimationCacheList, AllBinary.size(this.colorAnimationCacheList) - (1 % Int32)))
            AllBinary.setBasicColorP(colorAnimation, basicColor)
            AllBinary.add(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1], colorAnimation)
            AllBinary.add(this.colorAnimationInUseList, colorAnimation)
        end
        nothing
end


function addFillRectangle(this::GDPrimitiveDrawing, x, y, x2, y2)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        x2 = jAs(Int32, x2)
        y2 = jAs(Int32, y2)
        if AllBinary.size(this.aRetangleFilledAnimationCacheList) == (0 % Int32)
            rectangleFilledAnimation = AllBinary.newARectangleFilledAnimation()
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            AllBinary.setWidth(rectangleFilledAnimation, x2 - x)
            AllBinary.setHeight(rectangleFilledAnimation, y2 - y)
            AllBinary.add(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1], rectangleFilledAnimation)
            AllBinary.add(this.aRetangleFilledAnimationInUseList, rectangleFilledAnimation)
        else
            local rectangleFilledAnimation = (AllBinary.removeAt(this.aRetangleFilledAnimationCacheList, AllBinary.size(this.aRetangleFilledAnimationCacheList) - (1 % Int32)))
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            AllBinary.setWidth(rectangleFilledAnimation, x2 - x)
            AllBinary.setHeight(rectangleFilledAnimation, y2 - y)
            AllBinary.add(this.animationListArray[AllBinary.getIndex(this.circularIndexUtil_pGDPrimitiveDrawing) + 1], rectangleFilledAnimation)
            AllBinary.add(this.aRetangleFilledAnimationInUseList, rectangleFilledAnimation)
        end
        nothing
end


function paintXY(this::GDPrimitiveDrawing, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        local animationList = this.animationList
        local size::Int32 = AllBinary.size(animationList)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            if Base.isa(AllBinary.get(animationList, index), Stroke)
                local end_::Int32 = AllBinary.paintStrokes(this, graphics, animationList, index, x, y)
                if end_ > index
                    index = end_ - (1 % Int32)
                    @goto jNext15
                end
            end
            AllBinary.paintXY(((AllBinary.get(animationList, index))), graphics, x, y)
                @label jNext15
                index += Int32(1)
            end
        end
        nothing
end


function paintThreedXYZ(this::GDPrimitiveDrawing, graphics::jOverloadType(:Graphics), x, y, z)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        z = jAs(Int32, z)
        local animationList = this.animationList
        local size::Int32 = AllBinary.size(animationList)
        local animation = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            animation = (AllBinary.get(animationList, index))
            AllBinary.paintThreedXYZ(animation, graphics, x, y, z)
                index += Int32(1)
            end
        end
        nothing
end

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct Stroke <: JObject
    x1::Int32
    y1::Int32
    x2::Int32
    y2::Int32
    size::Int32
    fill::Int32
    outline::Int32
    thickness::Int32
    opacity::Int32
    circle::Bool
    rectangle::Bool
    outlineAlpha::Int32
    pixels_pStroke::Any
    Stroke() = new(Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), false, false, Int32(0), nothing)
end


function initFieldsStroke(this::Stroke)
        
        
        
        
        
        
        
        
        
        
        
        
        this.pixels_pStroke = jNewArray(Int32, (0 % Int32), Int32(0))
    nothing
end

function initStroke(this::Stroke)
    jInitBase(:Animation, this)
    initFieldsStroke(this)
end

function newStroke()
    this = Stroke()
    initStroke(this)
    this
end
    

function paintWithOutline(this::Stroke, graphics::jOverloadType(:Graphics), ax, ay, bx, by)
        ax = jAs(Int32, ax)
        ay = jAs(Int32, ay)
        bx = jAs(Int32, bx)
        by = jAs(Int32, by)
            local sizeRadius::Float64 = (this.rectangle ? 0.0 : ((this.circle ? Float64(this.size) : Float64(this.size) * 0.5)))
            local extent::Int32 = (jToInt32(jMath_ceil(sizeRadius)) % Int32) + this.thickness
            local minX::Int32 = Base.min(ax, bx)
            local minY::Int32 = Base.min(ay, by)
            local maxX::Int32 = Base.max(ax, bx)
            local maxY::Int32 = Base.max(ay, by)
            local left::Int32 = Base.max(AllBinary.getClipX(graphics), minX - extent)
            local top::Int32 = Base.max(AllBinary.getClipY(graphics), minY - extent)
            local right::Int32 = Base.min(jAdd(AllBinary.getClipX(graphics), AllBinary.getClipWidth(graphics)), maxX + extent + (1 % Int32))
            local bottom::Int32 = Base.min(jAdd(AllBinary.getClipY(graphics), AllBinary.getClipHeight(graphics)), maxY + extent + (1 % Int32))
            local width::Int32 = right - left
            local height::Int32 = bottom - top
            if width <= (0 % Int32) || height <= (0 % Int32)
                return
            end
            if jArrayLength(this.pixels_pStroke) < width * height
                this.pixels_pStroke = jNewArray(Int32, width * height, Int32(0))
            end
            local inside::Int32 = (this.fill < (0 % Int32) ? (0 % Int32) : (this.opacity << (24 % Int32)) | (this.fill & (0xffffff % Int32)))
            local outside::Int32 = (this.outline < (0 % Int32) ? (0 % Int32) : (this.outlineAlpha << (24 % Int32)) | (this.outline & (0xffffff % Int32)))
            local dx::Float64 = Float64(bx - ax)
            local dy::Float64 = Float64(by - ay)
            local length::Float64 = dx * dx + dy * dy
            local edge::Float64 = sizeRadius + Float64(this.thickness)
            local index::Int32 = (0 % Int32)
            let
                local row::Int32 = top
                while row < bottom
                let
                    local col::Int32 = left
                    while col < right
                    if this.rectangle
                        local distance::Int32 = Base.max(Base.max(minX - col, col - maxX + (1 % Int32)), Base.max(minY - row, row - maxY + (1 % Int32)))
                        this.pixels_pStroke[(let old = index; index += Int32(1); old end) + 1] = (distance <= (0 % Int32) ? inside : (distance <= this.thickness ? outside : (0 % Int32)))
                    else
                        local s::Float64 = (length == 0.0 ? (0 % Int32) : Base.min((1 % Int32), Base.max((0 % Int32), jDivide((Float64((col - ax)) * dx + Float64((row - ay)) * dy), length))))
                        local x::Float64 = Float64(col - ax) - s * dx
                        local y::Float64 = Float64(row - ay) - s * dy
                        local square::Float64 = x * x + y * y
                        this.pixels_pStroke[(let old = index; index += Int32(1); old end) + 1] = (square <= sizeRadius * sizeRadius ? inside : (square <= edge * edge ? outside : (0 % Int32)))
                    end
                        col += Int32(1)
                    end
                end
                    row += Int32(1)
                end
            end
            AllBinary.drawRGB(graphics, this.pixels_pStroke, (0 % Int32), width, left, top, width, height, true)
        nothing
end
    

function paintFill(this::Stroke, graphics::jOverloadType(:Graphics), ax, ay, bx, by)
        ax = jAs(Int32, ax)
        ay = jAs(Int32, ay)
        bx = jAs(Int32, bx)
        by = jAs(Int32, by)
            if this.opacity == (0 % Int32) || this.fill < (0 % Int32)
                return
            end
            local radius::Int32 = (this.circle ? this.size : jDivide((this.size + (1 % Int32)), (2 % Int32)))
            local left::Int32 = Base.max(AllBinary.getClipX(graphics), jSub(Base.min(ax, bx), radius))
            local top::Int32 = Base.max(AllBinary.getClipY(graphics), jSub(Base.min(ay, by), radius))
            local right::Int32 = Base.min(jAdd(AllBinary.getClipX(graphics), AllBinary.getClipWidth(graphics)), jAdd(jAdd(Base.max(ax, bx), radius), (1 % Int32)))
            local bottom::Int32 = Base.min(jAdd(AllBinary.getClipY(graphics), AllBinary.getClipHeight(graphics)), jAdd(jAdd(Base.max(ay, by), radius), (1 % Int32)))
            local width::Int32 = right - left
            local height::Int32 = bottom - top
            if width <= (0 % Int32) || height <= (0 % Int32)
                return
            end
            if jArrayLength(this.pixels_pStroke) < width * height
                this.pixels_pStroke = jNewArray(Int32, width * height, Int32(0))
            end
            AllBinary.fill(Arrays, this.pixels_pStroke, (0 % Int32), width * height, (0 % Int32))
            AllBinary.raster(this, this.pixels_pStroke, left, top, width, height, ax - this.x1, ay - this.y1)
            AllBinary.drawRGB(graphics, this.pixels_pStroke, (0 % Int32), width, left, top, width, height, true)
        nothing
end
    

function raster(this::Stroke, buffer, minX, minY, width, height, originX, originY)
        minX = jAs(Int32, minX)
        minY = jAs(Int32, minY)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        originX = jAs(Int32, originX)
        originY = jAs(Int32, originY)
            if this.opacity == (0 % Int32) || this.fill < (0 % Int32)
                return
            end
            local ax::Int32 = originX + this.x1
            local ay::Int32 = originY + this.y1
            local bx::Int32 = (this.circle ? ax : originX + this.x2)
            local by::Int32 = (this.circle ? ay : originY + this.y2)
            local radius::Int32 = (this.circle ? this.size : jDivide((this.size + (1 % Int32)), (2 % Int32)))
            local left::Int32 = Base.max(minX, jSub(Base.min(ax, bx), radius))
            local top::Int32 = Base.max(minY, jSub(Base.min(ay, by), radius))
            local right::Int32 = Base.min(minX + width, jAdd(jAdd(Base.max(ax, bx), radius), (1 % Int32)))
            local bottom::Int32 = Base.min(minY + height, jAdd(jAdd(Base.max(ay, by), radius), (1 % Int32)))
            local color::Int32 = (this.opacity << (24 % Int32)) | (this.fill & (0xffffff % Int32))
            local dx::Float64 = Float64(bx - ax)
            local dy::Float64 = Float64(by - ay)
            local length::Float64 = dx * dx + dy * dy
            local extent::Float64 = (this.circle ? Float64(this.size) : Float64(this.size) * 0.5)
            let
                local row::Int32 = top
                while row < bottom
                local index::Int32 = (row - minY) * width + left - minX
                let
                    local col::Int32 = left
                    while col < right
                    local t::Float64 = (length == 0.0 ? (0 % Int32) : Base.max((0 % Int32), Base.min((1 % Int32), jDivide((Float64((col - ax)) * dx + Float64((row - ay)) * dy), length))))
                    local x::Float64 = Float64(col - ax) - t * dx
                    local y::Float64 = Float64(row - ay) - t * dy
                    if x * x + y * y <= extent * extent
                        buffer[index + 1] = AllBinary.over(GDPrimitiveDrawing, color, buffer[index + 1])
                    end
                    index += Int32(1)
                        col += Int32(1)
                    end
                end
                    row += Int32(1)
                end
            end
        nothing
end
    

function paintXY(this::Stroke, graphics::jOverloadType(:Graphics), x, y)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
            local ax::Int32 = x + this.x1
            local ay::Int32 = y + this.y1
            if this.rectangle || this.outlineAlpha < (255 % Int32)
                AllBinary.paintWithOutline(this, graphics, ax, ay, (this.circle ? ax : x + this.x2), (this.circle ? ay : y + this.y2))
                return
            end
            if this.opacity < (255 % Int32)
                AllBinary.paintFill(this, graphics, ax, ay, (this.circle ? ax : x + this.x2), (this.circle ? ay : y + this.y2))
            end
            if this.circle
                if this.fill >= (0 % Int32) && this.opacity == (255 % Int32)
                    AllBinary.setColor(graphics, (0xff000000 % Int32) | this.fill)
                    AllBinary.fillArc(graphics, ax - this.size, ay - this.size, (2 % Int32) * this.size, (2 % Int32) * this.size, (0 % Int32), (360 % Int32))
                end
                if this.outline >= (0 % Int32)
                    AllBinary.setColor(graphics, (0xff000000 % Int32) | this.outline)
                    let
                        local i::Int32 = (0 % Int32)
                        while i < this.thickness
                        local radius::Int32 = this.size + i
                        AllBinary.drawArc(graphics, ax - radius, ay - radius, (2 % Int32) * radius, (2 % Int32) * radius, (0 % Int32), (360 % Int32))
                            i += Int32(1)
                        end
                    end
                end
                return
            end
            local bx::Int32 = x + this.x2
            local by::Int32 = y + this.y2
            local horizontal::Bool = Base.abs(bx - ax) >= Base.abs(by - ay)
            local first::Int32 = -(jDivide(this.size, (2 % Int32)))
            let
                local index::Int32 = -this.thickness
                while index < this.size + this.thickness
                if index >= (0 % Int32) && index < this.size && this.opacity < (255 % Int32)
                    @goto jNext6
                end
                local color::Int32 = (index < (0 % Int32) || index >= this.size ? this.outline : this.fill)
                if color < (0 % Int32)
                    @goto jNext6
                end
                AllBinary.setColor(graphics, (0xff000000 % Int32) | color)
                local dx::Int32 = (horizontal ? (0 % Int32) : first + index)
                local dy::Int32 = (horizontal ? first + index : (0 % Int32))
                AllBinary.drawLine(graphics, ax + dx, ay + dy, bx + dx, by + dy)
                    @label jNext6
                    index += Int32(1)
                end
            end
        nothing
end

# A filled strip between two sampled curves sharing ascending horizontal coordinates. 
# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct Band <: JObject
    x_pBand::Any
    upper_pBand::Any
    lower_pBand::Any
    fill_pBand::Int32
    outline_pBand::Int32
    thickness_pBand::Int32
    Band() = new(nothing, nothing, nothing, Int32(0), Int32(0), Int32(0))
end


function initFieldsBand(this::Band)
        
        
        
        
        
        
    nothing
end
    

function initBand(this::Band, x, upper, lower, painter::jOverloadType(:GDPrimitiveDrawing))
        jInitBase(:Animation, this)
        initFieldsBand(this)
            this.x_pBand = x
            this.upper_pBand = upper
            this.lower_pBand = lower
            this.fill_pBand = (painter.filled && painter.fillOpacity > (0 % Int32) ? jConditionalAs(painter.fill_pGDPrimitiveDrawing, jConditionalType(jFieldType(painter, :fill), Int32)) : jConditionalAs(-(1 % Int32), jConditionalType(jFieldType(painter, :fill), Int32)))
            this.outline_pBand = (painter.outlineOpacity > (0 % Int32) ? jConditionalAs(painter.outline_pGDPrimitiveDrawing, jConditionalType(jFieldType(painter, :outline), Int32)) : jConditionalAs(-(1 % Int32), jConditionalType(jFieldType(painter, :outline), Int32)))
            this.thickness_pBand = painter.outlineSize
        nothing
end

function newBand(x, upper, lower, painter::jOverloadType(:GDPrimitiveDrawing))
    initializeJavaClass(Band)
    this = Band()
    initBand(this, x, upper, lower, painter)
    this
end
    

function paintXY(this::Band, graphics::jOverloadType(:Graphics), left, top)
        left = jAs(Int32, left)
        top = jAs(Int32, top)
            if this.fill_pBand >= (0 % Int32)
                AllBinary.setColor(graphics, (0xff000000 % Int32) | this.fill_pBand)
                local min::Int32 = jSub(AllBinary.getClipX(graphics), left)
                local max::Int32 = jAdd(min, AllBinary.getClipWidth(graphics))
                let
                    local i::Int32 = (1 % Int32)
                    while i < jArrayLength(this.x_pBand)
                    local start::Int32 = this.x_pBand[i - (1 % Int32) + 1]
                    local width::Int32 = this.x_pBand[i + 1] - start
                    local end_::Int32 = Base.min(max, this.x_pBand[i + 1])
                    let
                        local column::Int32 = Base.max(min, start)
                        while column < end_
                        local fraction::Float64 = jDivide(Float64((column - start)), Float64(width))
                        local a::Int32 = this.upper_pBand[i - (1 % Int32) + 1] + jNarrow(Int32, jMath_round(fraction * Float64((this.upper_pBand[i + 1] - this.upper_pBand[i - (1 % Int32) + 1]))))
                        local b::Int32 = this.lower_pBand[i - (1 % Int32) + 1] + jNarrow(Int32, jMath_round(fraction * Float64((this.lower_pBand[i + 1] - this.lower_pBand[i - (1 % Int32) + 1]))))
                        AllBinary.drawLine(graphics, left + column, top + a, left + column, top + b)
                            column += Int32(1)
                        end
                    end
                        i += Int32(1)
                    end
                end
            end
            if this.outline_pBand < (0 % Int32)
                return
            end
            AllBinary.setColor(graphics, (0xff000000 % Int32) | this.outline_pBand)
            let
                local offset::Int32 = (0 % Int32)
                while offset < this.thickness_pBand
                let
                    i = (1 % Int32)
                    while i < jArrayLength(this.x_pBand)
                    AllBinary.drawLine(graphics, left + this.x_pBand[i - (1 % Int32) + 1], top + this.upper_pBand[i - (1 % Int32) + 1] - offset, left + this.x_pBand[i + 1], top + this.upper_pBand[i + 1] - offset)
                    AllBinary.drawLine(graphics, left + this.x_pBand[i - (1 % Int32) + 1], top + this.lower_pBand[i - (1 % Int32) + 1] + offset, left + this.x_pBand[i + 1], top + this.lower_pBand[i + 1] + offset)
                        i += Int32(1)
                    end
                end
                local last::Int32 = jArrayLength(this.x_pBand) - (1 % Int32)
                AllBinary.drawLine(graphics, left + this.x_pBand[last + 1] + offset, top + this.upper_pBand[last + 1], left + this.x_pBand[last + 1] + offset, top + this.lower_pBand[last + 1])
                    offset += Int32(1)
                end
            end
        nothing
end

