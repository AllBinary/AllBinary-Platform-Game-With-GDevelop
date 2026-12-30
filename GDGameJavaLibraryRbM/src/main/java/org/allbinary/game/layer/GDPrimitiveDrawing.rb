# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"
require "org/allbinary/animation/Animation"

module ::Org; module Allbinary; module Game; module Layer

class GDPrimitiveDrawing < ::Org::Allbinary::Animation::Animation
    attr_accessor :logUtil, :animationListArray, :circularIndexUtil, :colorAnimationInUseList, :colorAnimationCacheList, :aRetangleFilledAnimationInUseList, :aRetangleFilledAnimationCacheList, :animationList, :composite, :fill, :outline, :clearBetweenFrames, :strokes, :strokeIndex, :nextStroke, :absolute, :filled, :fillOpacity, :outlineSize, :outlineOpacity
    class Stroke < ::Org::Allbinary::Animation::Animation
        attr_accessor :x1, :y1, :x2, :y2, :size, :fill, :outline, :thickness, :opacity, :circle, :rectangle, :outlineAlpha, :pixels

        def jfields_org_allbinary_game_layer_GDPrimitiveDrawing_Stroke
            @x1 = 0 unless instance_variable_defined?(:@x1)
            @y1 = 0 unless instance_variable_defined?(:@y1)
            @x2 = 0 unless instance_variable_defined?(:@x2)
            @y2 = 0 unless instance_variable_defined?(:@y2)
            @size = 0 unless instance_variable_defined?(:@size)
            @fill = 0 unless instance_variable_defined?(:@fill)
            @outline = 0 unless instance_variable_defined?(:@outline)
            @thickness = 0 unless instance_variable_defined?(:@thickness)
            @opacity = 0 unless instance_variable_defined?(:@opacity)
            @circle = false unless instance_variable_defined?(:@circle)
            @rectangle = false unless instance_variable_defined?(:@rectangle)
            @outlineAlpha = 0 unless instance_variable_defined?(:@outlineAlpha)
            @pixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        end

        def initialize
            super()
            jfields_org_allbinary_game_layer_GDPrimitiveDrawing_Stroke
        end
        

        def paintWithOutline(graphics, ax, ay, bx, by)
            sizeRadius = (@rectangle ? 0 : ((@circle ? @size : (@size).to_f * 0.5)))
            extent = ((((((sizeRadius).ceil).java_d2i + @thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            minX = [ax, bx].min
            minY = [ay, by].min
            maxX = [ax, bx].max
            maxY = [ay, by].max
            left = (graphics.getClipX()).java_max(((((minX - extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            top = (graphics.getClipY()).java_max(((((minY - extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            right = (graphics.getClipX() + graphics.getClipWidth()).java_min(((((maxX + extent + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            bottom = (graphics.getClipY() + graphics.getClipHeight()).java_min(((((maxY + extent + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            width = ((((right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            height = ((((bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if width <= 0 || height <= 0
                return
            end
            if @pixels.length < ((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                @pixels = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            end
            inside = (@fill < 0 ? 0 : (((((@opacity) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (@fill & 0xffffff))
            outside = (@outline < 0 ? 0 : (((((@outlineAlpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (@outline & 0xffffff))
            dx = (((((bx - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
            dy = (((((by - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
            length = dx * dx + dy * dy
            edge = sizeRadius + (@thickness).to_f
            index = 0
            row = top
            while row < bottom
                col = left
                while col < right
                    if @rectangle
                        distance = [[((((minX - col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((col - maxX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max, [((((minY - row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((row - maxY + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max].max
                        (java_aN69072 = @pixels; java_iN69072 = (jp = index; index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN69072[java_iN69072] = (distance <= 0 ? inside : (distance <= @thickness ? outside : 0)))
                    else
                        s = (length == 0.0 ? 0 : (1).java_min((0).java_max((((((((col - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * dx + ((((((row - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * dy) / length)))
                        x = (((((col - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f - s * dx
                        y = (((((row - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f - s * dy
                        square = x * x + y * y
                        (java_aN68743 = @pixels; java_iN68743 = (jp = index; index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN68743[java_iN68743] = (square <= sizeRadius * sizeRadius ? inside : (square <= edge * edge ? outside : 0)))
                    end
                    col += 1
                end
                row += 1
            end
            graphics.drawRGB(@pixels, 0, width, left, top, width, height, true)
        end
        java_overload :paintWithOutline, 5, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) end
        

        def paintFill(graphics, ax, ay, bx, by)
            if @opacity == 0 || @fill < 0
                return
            end
            radius = (@circle ? @size : ((((((@size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2))
            left = (graphics.getClipX()).java_max((((([ax, bx].min - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            top = (graphics.getClipY()).java_max((((([ay, by].min - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            right = (graphics.getClipX() + graphics.getClipWidth()).java_min((((([ax, bx].max + radius + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            bottom = (graphics.getClipY() + graphics.getClipHeight()).java_min((((([ay, by].max + radius + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            width = ((((right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            height = ((((bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if width <= 0 || height <= 0
                return
            end
            if @pixels.length < ((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                @pixels = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            end
            Arrays.fill(@pixels, 0, ((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
            self.raster(@pixels, left, top, width, height, ((((ax - @x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((ay - @y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            graphics.drawRGB(@pixels, 0, width, left, top, width, height, true)
        end
        java_overload :paintFill, 5, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) end
        

        def raster(buffer, minX, minY, width, height, originX, originY)
            if @opacity == 0 || @fill < 0
                return
            end
            ax = ((((originX + @x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            ay = ((((originY + @y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            bx = (@circle ? ax : ((((originX + @x2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            by = (@circle ? ay : ((((originY + @y2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            radius = (@circle ? @size : ((((((@size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2))
            left = [minX, (((([ax, bx].min - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            top = [minY, (((([ay, by].min - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            right = [((((minX + width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((([ax, bx].max + radius + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
            bottom = [((((minY + height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((([ay, by].max + radius + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
            color = (((((@opacity) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (@fill & 0xffffff)
            dx = (((((bx - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
            dy = (((((by - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f
            length = dx * dx + dy * dy
            extent = (@circle ? @size : (@size).to_f * 0.5)
            row = top
            while row < bottom
                index = (((((row - minY) * width + left - minX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                col = left
                while col < right
                    t = (length == 0.0 ? 0 : (0).java_max((1).java_min((((((((col - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * dx + ((((((row - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * dy) / length)))
                    x = (((((col - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f - t * dx
                    y = (((((row - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_f - t * dy
                    if x * x + y * y <= extent * extent
                        buffer[index] = GDPrimitiveDrawing.over(color, buffer[index])
                    end
                    index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    col += 1
                end
                row += 1
            end
        end
        java_overload :raster, 7, -> { [nil, nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[0].empty? || java_overload_args[0][0].is_a?(::Integer)))) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) && java_overload_args[5].is_a?(::Integer) && java_overload_args[6].is_a?(::Integer) end
        

        def paintXY(graphics, x, y)
            ax = ((((x + @x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            ay = ((((y + @y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if @rectangle || @outlineAlpha < 255
                self.paintWithOutline(graphics, ax, ay, (@circle ? ax : ((((x + @x2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (@circle ? ay : ((((y + @y2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                return
            end
            if @opacity < 255
                self.paintFill(graphics, ax, ay, (@circle ? ax : ((((x + @x2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), (@circle ? ay : ((((y + @y2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            end
            if @circle
                if @fill >= 0 && @opacity == 255
                    graphics.setColor((0xff000000 - 0x100000000) | @fill)
                    graphics.fillArc(((((ax - @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((ay - @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((2 * @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((2 * @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, 360)
                end
                if @outline >= 0
                    graphics.setColor((0xff000000 - 0x100000000) | @outline)
                    i = 0
                    while i < @thickness
                        radius = ((((@size + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        graphics.drawArc(((((ax - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((ay - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((2 * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((2 * radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, 360)
                        i += 1
                    end
                end
                return
            end
            bx = ((((x + @x2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            by = ((((y + @y2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            horizontal = (((((bx - ax) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).abs >= (((((by - ay) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).abs
            first = ((((-(@size).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            index = ((((-@thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while index < ((((@size + @thickness) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if index >= 0 && index < @size && @opacity < 255
                    index += 1; next
                end
                color = (index < 0 || index >= @size ? @outline : @fill)
                if color < 0
                    index += 1; next
                end
                graphics.setColor((0xff000000 - 0x100000000) | color)
                dx = (horizontal ? 0 : ((((first + index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                dy = (horizontal ? ((((first + index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : 0)
                graphics.drawLine(((((ax + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((ay + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((bx + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((by + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                index += 1
            end
        end
        java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    end
    # A filled strip between two sampled curves sharing ascending horizontal coordinates. 
    class Band < ::Org::Allbinary::Animation::Animation
        attr_accessor :x, :upper, :lower, :fill, :outline, :thickness

        def jfields_org_allbinary_game_layer_GDPrimitiveDrawing_Band
            @x = nil unless instance_variable_defined?(:@x)
            @upper = nil unless instance_variable_defined?(:@upper)
            @lower = nil unless instance_variable_defined?(:@lower)
            @fill = 0 unless instance_variable_defined?(:@fill)
            @outline = 0 unless instance_variable_defined?(:@outline)
            @thickness = 0 unless instance_variable_defined?(:@thickness)
        end
        

        def initialize(x, upper, lower, painter)
            super()
            jfields_org_allbinary_game_layer_GDPrimitiveDrawing_Band
            @x = x
            @upper = upper
            @lower = lower
            @fill = (painter.filled && painter.fillOpacity > 0 ? painter.fill : -1)
            @outline = (painter.outlineOpacity > 0 ? painter.outline : -1)
            @thickness = painter.outlineSize
        end
        

        def paintXY(graphics, left, top)
            if @fill >= 0
                graphics.setColor((0xff000000 - 0x100000000) | @fill)
                min = graphics.getClipX() - left
                max = min + graphics.getClipWidth()
                i = 1
                while i < @x.length
                    start = @x[i - 1]
                    width = ((((@x[i] - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end_ = [max, @x[i]].min
                    column = [min, start].max
                    while column < end_
                        fraction = ((((((column - start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f / (width).to_f
                        a = ((((@upper[i - 1] + (((((fraction * ((((((@upper[i] - @upper[i - 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        b = ((((@lower[i - 1] + (((((fraction * ((((((@lower[i] - @lower[i - 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        graphics.drawLine(((((left + column) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + a) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((left + column) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + b) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        column += 1
                    end
                    i += 1
                end
            end
            if @outline < 0
                return
            end
            graphics.setColor((0xff000000 - 0x100000000) | @outline)
            offset = 0
            while offset < @thickness
                i = 1
                while i < @x.length
                    graphics.drawLine(((((left + @x[i - 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + @upper[i - 1] - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((left + @x[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + @upper[i] - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    graphics.drawLine(((((left + @x[i - 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + @lower[i - 1] + offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((left + @x[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + @lower[i] + offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    i += 1
                end
                last = ((((@x.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                graphics.drawLine(((((left + @x[last] + offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + @upper[last]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((left + @x[last] + offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + @lower[last]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                offset += 1
            end
        end
        java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    end

    def jfields_org_allbinary_game_layer_GDPrimitiveDrawing
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @animationListArray = [::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new()]
        @circularIndexUtil = ::Org::Allbinary::Util::CircularIndexUtil.createInstance(@animationListArray.length)
        @colorAnimationInUseList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @colorAnimationCacheList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @aRetangleFilledAnimationInUseList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @aRetangleFilledAnimationCacheList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @animationList = @animationListArray[@animationListArray.length - 1]
        @composite = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @fill = 0xffffff
        @outline = 0 unless instance_variable_defined?(:@outline)
        @clearBetweenFrames = true
        @strokes = ::Java::Util::ArrayList.new()
        @strokeIndex = 0 unless instance_variable_defined?(:@strokeIndex)
        @nextStroke = 0 unless instance_variable_defined?(:@nextStroke)
        @absolute = false unless instance_variable_defined?(:@absolute)
        @filled = true
        @fillOpacity = 255
        @outlineSize = 1
        @outlineOpacity = 255
    end

    def initialize
        super()
        jfields_org_allbinary_game_layer_GDPrimitiveDrawing
    end
    

    def self.over(foreground, background)
        front = ((foreground) & 0xFFFFFFFF) >> ((24) & 31)
        back = ((((((((background) & 0xFFFFFFFF) >> ((24) & 31)) * (255 - front)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255)
        if back == 0
            return foreground
        end
        alpha = ((((front + back) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        result = ((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
        shift = 0
        while shift <= 16
            channel = ((((((((foreground) >> ((shift) & 31) & 255) * front + ((background) >> ((shift) & 31) & 255) * back) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_idiv(alpha)
            result |= ((((channel) << ((shift) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
            shift = ((((shift + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return result
    end
    

    def paintStrokes(graphics, list, start, x, y)
        end_ = start
        left = 2147483647
        top = 2147483647
        right = (-2147483648)
        bottom = (-2147483648)
        while end_ < list.size() && list.get(end_).is_a?(Stroke)
            stroke = list.get(end_)
            if stroke.rectangle || stroke.outlineAlpha < 255 || (stroke.opacity == 255 && @clearBetweenFrames) || stroke.thickness > 0 || stroke.fill < 0
                break
            end
            radius = (stroke.circle ? stroke.size : ((((((stroke.size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2))
            bx = (stroke.circle ? stroke.x1 : stroke.x2)
            by = (stroke.circle ? stroke.y1 : stroke.y2)
            left = [left, ((((x + [stroke.x1, bx].min - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
            right = [right, ((((x + [stroke.x1, bx].max + radius + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            top = [top, ((((y + [stroke.y1, by].min - radius) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
            bottom = [bottom, ((((y + [stroke.y1, by].max + radius + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            end_ = ((((end_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        if end_ <= ((((start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            return start
        end
        left = (left).java_max(graphics.getClipX())
        top = (top).java_max(graphics.getClipY())
        right = (right).java_min(graphics.getClipX() + graphics.getClipWidth())
        bottom = (bottom).java_min(graphics.getClipY() + graphics.getClipHeight())
        width = ((((right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        height = ((((bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if width <= 0 || height <= 0
            return end_
        end
        if @composite.length < ((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @composite = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        end
        Arrays.fill(@composite, 0, ((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        i = start
        while i < end_
            stroke = list.get(i)
            stroke.raster(@composite, left, top, width, height, x, y)
            i += 1
        end
        graphics.drawRGB(@composite, 0, width, left, top, width, height, true)
        return end_
    end
    java_overload :paintStrokes, 5, -> { [::Javax::Microedition::Lcdui::Graphics, ::Org::Allbinary::Util::BasicArrayList, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Util::BasicArrayList)) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) end
    

    def drawBand(x, upper, lower)
        if x.length < 2 || x.length != upper.length || x.length != lower.length
            return
        end
        @animationListArray[@circularIndexUtil.getIndex()].add(Band.new(x, upper, lower, self))
    end
    java_overload :drawBand, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[0].empty? || java_overload_args[0][0].is_a?(::Integer)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[1].empty? || java_overload_args[1][0].is_a?(::Integer)))) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].instance_variable_get(:@java_component) || :I) == :I && (java_overload_args[2].empty? || java_overload_args[2][0].is_a?(::Integer)))) end
    

    def clearShapes()
        @animationListArray[@circularIndexUtil.getIndex()].clear()
        @strokeIndex = @nextStroke
    end
    java_overload :clearShapes, 0
    

    def rectangle(x, y, x2, y2)
        self.draw(false, x, y, x2, y2, 1)
        @strokes.get(((((@strokeIndex - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).rectangle = true
    end
    java_overload :rectangle, 4, -> { [nil, nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    def color(changeFill, value)
        if changeFill
            @fill = value
        else
            @outline = value
        end
    end
    java_overload :color, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) && java_overload_args[1].is_a?(::Integer) end
    

    def draw(circle, x, y, endX, endY, size)
        while @strokes.size() <= @strokeIndex
            @strokes.add(Stroke.new())
        end
        stroke = @strokes.get(@strokeIndex)
        @strokeIndex = ((((@strokeIndex + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        stroke.circle = circle
        stroke.rectangle = false
        stroke.outlineAlpha = @outlineOpacity
        stroke.x1 = x
        stroke.y1 = y
        stroke.x2 = endX
        stroke.y2 = endY
        stroke.size = [1, size].max
        stroke.fill = (@filled ? @fill : -1)
        stroke.opacity = @fillOpacity
        stroke.outline = @outline
        stroke.thickness = @outlineSize
        @animationListArray[@circularIndexUtil.getIndex()].add(stroke)
    end
    java_overload :draw, 6, -> { [nil, nil, nil, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0] == true || java_overload_args[0] == false) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) && java_overload_args[4].is_a?(::Integer) && java_overload_args[5].is_a?(::Integer) end
    

    def nextFrame()
        if !(@clearBetweenFrames)
            @animationList = @animationListArray[@circularIndexUtil.getIndex()]
            return
        end
        @nextStroke ^= 1
        @strokeIndex = @nextStroke
        @animationList = @animationListArray[@circularIndexUtil.getIndex()]
        @circularIndexUtil.next_()
        @animationListArray[@circularIndexUtil.getIndex()].clear()
        @colorAnimationCacheList.addAllList(@colorAnimationInUseList)
        @colorAnimationInUseList.clear()
        @aRetangleFilledAnimationCacheList.addAllList(@aRetangleFilledAnimationInUseList)
        @aRetangleFilledAnimationInUseList.clear()
    end
    java_overload :nextFrame, 0
    

    def addFillColor(basicColor)
        if @colorAnimationCacheList.size() == 0
            colorAnimation = ::Org::Allbinary::Animation::Animation.new()
            colorAnimation.setBasicColorP(basicColor)
            @animationListArray[@circularIndexUtil.getIndex()].add(colorAnimation)
            @colorAnimationInUseList.add(colorAnimation)
        else
            colorAnimation = @colorAnimationCacheList.removeAt(((((@colorAnimationCacheList.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            colorAnimation.setBasicColorP(basicColor)
            @animationListArray[@circularIndexUtil.getIndex()].add(colorAnimation)
            @colorAnimationInUseList.add(colorAnimation)
        end
    end
    java_overload :addFillColor, 1, -> { [::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def addFillRectangle(x, y, x2, y2)
        if @aRetangleFilledAnimationCacheList.size() == 0
            rectangleFilledAnimation = ::Org::Allbinary::Animation::Vector::ARectangleFilledAnimation.new()
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth(((((x2 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            rectangleFilledAnimation.setHeight(((((y2 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @animationListArray[@circularIndexUtil.getIndex()].add(rectangleFilledAnimation)
            @aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
        else
            rectangleFilledAnimation = @aRetangleFilledAnimationCacheList.removeAt(((((@aRetangleFilledAnimationCacheList.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            rectangleFilledAnimation.x = x
            rectangleFilledAnimation.y = y
            rectangleFilledAnimation.setWidth(((((x2 - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            rectangleFilledAnimation.setHeight(((((y2 - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @animationListArray[@circularIndexUtil.getIndex()].add(rectangleFilledAnimation)
            @aRetangleFilledAnimationInUseList.add(rectangleFilledAnimation)
        end
    end
    java_overload :addFillRectangle, 4, -> { [nil, nil, nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    def paintXY(graphics, x, y)
        animationList = @animationList
        size = animationList.size()
        index = 0
        while index < size
            if animationList.get(index).is_a?(Stroke)
                end_ = self.paintStrokes(graphics, animationList, index, x, y)
                if end_ > index
                    index = ((((end_ - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    index += 1; next
                end
            end
            (animationList.get(index)).paintXY(graphics, x, y)
            index += 1
        end
    end
    java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def paintThreedXYZ(graphics, x, y, z)
        animationList = @animationList
        size = animationList.size()
        animation = nil
        index = 0
        while index < size
            animation = animationList.get(index)
            animation.paintThreedXYZ(graphics, x, y, z)
            index += 1
        end
    end
    java_overload :paintThreedXYZ, 4, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Animation; module Vector; autoload :ARectangleFilledAnimation, "org/allbinary/animation/vector/ARectangleFilledAnimation" unless const_defined?(:ARectangleFilledAnimation, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColorFactory, "org/allbinary/graphics/color/BasicColorFactory" unless const_defined?(:BasicColorFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :CircularIndexUtil, "org/allbinary/util/CircularIndexUtil" unless const_defined?(:CircularIndexUtil, false); end; end; end

end; end; end; end

