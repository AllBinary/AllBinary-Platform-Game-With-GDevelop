# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"

module ::Org; module Allbinary; module Game; module Layer

# Projects live layer positions into a fixed map or a player-relative radar. 
class GDMinimap
    attr_accessor :dots, :pixels, :used, :count, :width, :height, :shiftX, :shiftY, :follow, :round, :rotate, :sweep, :speed, :focusX, :focusY, :angle, :radiusX, :radiusY, :scaleX, :scaleY

    def jfields_org_allbinary_game_layer_GDMinimap
        @dots = ::Java::Util::ArrayList.new()
        @pixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @used = 0 unless instance_variable_defined?(:@used)
        @count = 0 unless instance_variable_defined?(:@count)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @shiftX = 0 unless instance_variable_defined?(:@shiftX)
        @shiftY = 0 unless instance_variable_defined?(:@shiftY)
        @follow = false unless instance_variable_defined?(:@follow)
        @round = false unless instance_variable_defined?(:@round)
        @rotate = false unless instance_variable_defined?(:@rotate)
        @sweep = 0.0 unless instance_variable_defined?(:@sweep)
        @speed = 0.0 unless instance_variable_defined?(:@speed)
        @focusX = 0.0 unless instance_variable_defined?(:@focusX)
        @focusY = 0.0 unless instance_variable_defined?(:@focusY)
        @angle = 0.0 unless instance_variable_defined?(:@angle)
        @radiusX = 0.0 unless instance_variable_defined?(:@radiusX)
        @radiusY = 0.0 unless instance_variable_defined?(:@radiusY)
        @scaleX = 0.0 unless instance_variable_defined?(:@scaleX)
        @scaleY = 0.0 unless instance_variable_defined?(:@scaleY)
    end

    def initialize
        jfields_org_allbinary_game_layer_GDMinimap
    end
    

    def begin_(map, follow, round, rotate, padding, range, speed, left, top, areaWidth, areaHeight, shiftX, shiftY, elapsed)
        padding = padding.to_f
        range = range.to_f
        speed = speed.to_f
        left = left.to_f
        top = top.to_f
        areaWidth = areaWidth.to_f
        areaHeight = areaHeight.to_f
        @used = 0
        @width = map.gdObject.width
        @height = map.gdObject.height
        @shiftX = shiftX
        @shiftY = shiftY
        @follow = follow
        @round = round
        @rotate = rotate
        @speed = speed
        @sweep = ((@sweep + (elapsed).to_f * speed * 0.001)).java_rem(360.0)
        @focusX = left + areaWidth / 2.0
        @focusY = top + areaHeight / 2.0
        @angle = 0.0
        @radiusX = (1).java_max((@width).to_f / 2.0 - padding)
        @radiusY = (1).java_max((@height).to_f / 2.0 - padding)
        @scaleX = @radiusX / (1).java_max((follow ? range : areaWidth / 2.0))
        @scaleY = @radiusY / (1).java_max((follow ? range : areaHeight / 2.0))
    end
    

    def focus(candidates)
        if !(@follow) || candidates.size() == 0
            return
        end
        target = candidates.get(0)
        @focusX = target.gdObject.CenterX() + @shiftX - target.viewOriginX
        @focusY = target.gdObject.CenterY() + @shiftY - target.viewOriginY
        if @rotate
            @angle = -target.gdObject.Angle()
        end
    end
    

    # throws Exception
    def mark(layers, color, shape, size, edge, rotateMarker)
        size = size.to_f
        rgb = GDRichText.rgb(color)
        cos = Math.cos(((@angle) * Math::PI / 180))
        sin = Math.sin(((@angle) * Math::PI / 180))
        i = 0
        while i < layers.size()
            layer = layers.get(i)
            if layer.isDestroyed()
                i += 1; next
            end
            dx = layer.gdObject.CenterX() + @shiftX - layer.viewOriginX - @focusX
            dy = layer.gdObject.CenterY() + @shiftY - layer.viewOriginY - @focusY
            x = (dx * cos - dy * sin) * @scaleX
            y = (dy * cos + dx * sin) * @scaleY
            distance = (@round ? Math.hypot(x / @radiusX, y / @radiusY) : ((x / @radiusX).abs).java_max((y / @radiusY).abs))
            if distance > 1.0
                if !(edge)
                    i += 1; next
                end
                x /= distance
                y /= distance
            end
            if @used == @dots.size()
                @dots.add((Array.new(6, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) })
            end
            dot = @dots.get((jp = @used; @used = ((((@used + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp))
            dot[0] = (((((x).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dot[1] = (((((y).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dot[2] = rgb
            dot[3] = [1, (((((size / 2.0).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            dot[4] = (("Square" == shape) ? 4 : (("Triangle" == shape) ? 3 : (("Star" == shape) ? 10 : (("Diamond" == shape) ? 8 : 0))))
            dot[5] = (@angle).java_d2i + ((rotateMarker ? layer.gdObject.Angle() : 0))
            i += 1
        end
    end
    

    def finish()
        @count = @used
    end
    

    def line(x1, y1, x2, y2, rgb)
        length = [1, [(((((x2 - x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).abs, (((((y2 - y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).abs].max].max
        i = 0
        while i <= length
            x = ((((x1 + (((((((x2 - x1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * (i).to_f / (length).to_f).java_round_i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y = ((((y1 + (((((((y2 - y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * (i).to_f / (length).to_f).java_round_i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if x >= 0 && x < @width && y >= 0 && y < @height
                @pixels[y * @width + x] = (0xff000000 - 0x100000000) | rgb
            end
            i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def paint(graphics, left, top)
        if @width <= 0 || @height <= 0
            return
        end
        if @pixels.length != ((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @pixels = (Array.new(((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        else
            Arrays.fill(@pixels, 0)
        end
        cx = (@width).java_div(2)
        cy = (@height).java_div(2)
        if @speed != 0.0
            self.line(cx, cy, ((((cx + ((@radiusX * Math.cos(((@sweep) * Math::PI / 180)))).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((cy + ((@radiusY * Math.sin(((@sweep) * Math::PI / 180)))).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x55bb99)
        end
        i = 0
        while i < @count
            dot = @dots.get(i)
            x = ((((cx + dot[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y = ((((cy + dot[1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            r = dot[3]
            if dot[4] == 0 || dot[4] == 4
                row = ((((-r) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                while row <= r
                    extent = (dot[4] == 4 ? r : (Math.sqrt(((((r * r - row * row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_d2i)
                    self.line(((((x - extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((x + extent) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), dot[2])
                    row = ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            else
                sides = (dot[4] == 8 ? 4 : dot[4])
                previousX = x
                previousY = y
                point = 0
                while point <= sides
                    angle = (((dot[5]).to_f + (point).to_f * 360.0 / (sides).to_f) * Math::PI / 180)
                    radius = (sides == 10 && (point).remainder(2) == 1 ? (r).java_div(2) : r)
                    nextX = ((((x + ((((((radius).to_f * Math.cos(angle)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    nextY = ((((y + ((((((radius).to_f * Math.sin(angle)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if point > 0
                        self.line(previousX, previousY, nextX, nextY, dot[2])
                    end
                    previousX = nextX
                    previousY = nextY
                    point = ((((point + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            end
            i += 1
        end
        graphics.drawRGB(@pixels, 0, @width, left, top, @width, @height, true)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NONE, GDMinimap.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NONE].include?(name)
            GDMinimap.java_static_fields
            return GDMinimap.const_get(name, false) if GDMinimap.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)
autoload :GDRichText, "org/allbinary/game/layer/GDRichText" unless const_defined?(:GDRichText, false)

begin
    GDMinimap.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

