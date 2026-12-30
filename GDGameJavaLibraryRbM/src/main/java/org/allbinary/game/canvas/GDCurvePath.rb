# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
class GDCurvePath
    attr_accessor :paths, :motions
    class Track
        attr_accessor :points, :length, :x, :y, :cx, :cy

        def jfields_org_allbinary_game_canvas_GDCurvePath_Track
            @points = ::Java::Util::ArrayList.new()
            @length = 0.0 unless instance_variable_defined?(:@length)
            @x = 0.0 unless instance_variable_defined?(:@x)
            @y = 0.0 unless instance_variable_defined?(:@y)
            @cx = 0.0 unless instance_variable_defined?(:@cx)
            @cy = 0.0 unless instance_variable_defined?(:@cy)
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDCurvePath_Track
        end
        

        def add(x, y)
            x = x.to_f
            y = y.to_f
            if !(@points.isEmpty())
                self.length = ((((self.length + Math.hypot(x - @x, y - @y)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            @x = x
            @y = y
            @points.add([x, y, (self.length).to_f])
        end
        

        def cubic(a, b, c, d, e, f)
            a = a.to_f
            b = b.to_f
            c = c.to_f
            d = d.to_f
            e = e.to_f
            f = f.to_f
            startX = @x
            startY = @y
            i = 1
            while i <= 48
                t = (i).to_f / 48.0
                u = 1.0 - t
                self.add(u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f)
                i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            @cx = c
            @cy = d
        end
        

        def parse(svg)
            index = 0
            mode = "M"
            values = (Array.new(6, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
            count = 0
            while index < svg.length
                first = svg[index]
                if (first).match?(/\s/) || first == ","
                    index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    next
                end
                if (first).match?(/[[:alpha:]]/)
                    mode = first
                    index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if mode == "z" || mode == "Z"
                        self.add(@points.get(0)[0], @points.get(0)[1])
                    end
                    next
                end
                start = index
                if first == "-" || first == "+"
                    index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                while index < svg.length && (svg[index]).match?(/\d/)
                    index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                if index < svg.length && svg[index] == "."
                    index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    while index < svg.length && (svg[index]).match?(/\d/)
                        index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                end
                base = (Character.isLowerCase(mode) ? (((count).remainder(2) == 0 ? @x : @y)) : 0)
                (java_aN68104 = values; java_iN68104 = (jp = count; count = ((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN68104[java_iN68104] = base + JavaSemanticsText.parse_float(svg[start...index]))
                case (mode).upcase
                when "M", "L"
                        if count == 2
                            self.add(values[0], values[1])
                            count = 0
                        end
                        
                when "C"
                        if count == 6
                            self.cubic(values[0], values[1], values[2], values[3], values[4], values[5])
                            count = 0
                        end
                        
                when "S"
                        if count == 4
                            self.cubic(2.0 * @x - @cx, 2.0 * @y - @cy, values[0], values[1], values[2], values[3])
                            count = 0
                        end
                        
                else
                        raise ::Java::Lang::IllegalArgumentException.new("Unsupported SVG command " + mode)
                end
            end
            if count != 0 || self.length == 0
                raise ::Java::Lang::IllegalArgumentException.new("Incomplete SVG path")
            end
        end
    end
    class Motion
        attr_accessor :track, :x, :y, :repeat, :speed, :target, :acceleration, :offset, :angle

        def jfields_org_allbinary_game_canvas_GDCurvePath_Motion
            @track = nil unless instance_variable_defined?(:@track)
            @x = 0.0 unless instance_variable_defined?(:@x)
            @y = 0.0 unless instance_variable_defined?(:@y)
            @repeat = false unless instance_variable_defined?(:@repeat)
            @speed = 0.0 unless instance_variable_defined?(:@speed)
            @target = 0.0 unless instance_variable_defined?(:@target)
            @acceleration = 0.0 unless instance_variable_defined?(:@acceleration)
            @offset = 0.0 unless instance_variable_defined?(:@offset)
            @angle = 0.0 unless instance_variable_defined?(:@angle)
        end
        

        def initialize(track, layer, repeat)
            jfields_org_allbinary_game_canvas_GDCurvePath_Motion
            @track = track
            @x = layer.getXP() - track.points.get(0)[0]
            @y = layer.getYP() - track.points.get(0)[1]
            @repeat = repeat
        end
    end

    def jfields_org_allbinary_game_canvas_GDCurvePath
        @paths = ::Java::Util::HashMap.new()
        @motions = ::Java::Util::WeakHashMap.new()
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDCurvePath
    end
    

    def create(name, svg)
        track = Track.new()
        track.parse(svg)
        @paths.put(name, track)
    end
    

    def endpoint(name, horizontal)
        if !(@paths.containsKey(name))
            return 0.0
        end
        track = @paths.get(name)
        return (horizontal ? track.x : track.y)
    end
    

    def scale(name, x, y)
        x = x.to_f
        y = y.to_f
        result = Track.new()
        (@paths.get(name).points).java_for_each do |point|
            result.add(x * point[0], y * point[1])
        end
        @paths.put(name, result)
    end
    

    def assign(owner, name, repeat)
        @motions.put(owner, Motion.new(@paths.get(name), owner, repeat))
    end
    

    def position(owner, offset)
        offset = offset.to_f
        if @motions.containsKey(owner)
            @motions.get(owner).offset = offset
        end
    end
    

    def accelerate(owner, target, amount)
        target = target.to_f
        amount = amount.to_f
        if !(@motions.containsKey(owner))
            return
        end
        motion = @motions.get(owner)
        motion.target = target
        motion.acceleration = (amount).abs
    end
    

    def speed(owner)
        return (@motions.containsKey(owner) ? @motions.get(owner).speed : 0)
    end
    

    def angle(owner)
        return (@motions.containsKey(owner) ? @motions.get(owner).angle : 0)
    end
    

    # throws Exception
    def step(layer, delta)
        if !(@motions.containsKey(layer))
            return
        end
        motion = @motions.get(layer)
        change = motion.acceleration * (delta).to_f / 1000.0
        motion.speed += (-change).java_max((change).java_min(motion.target - motion.speed))
        track = motion.track
        motion.offset += motion.speed * (delta).to_f / 1000.0
        if motion.repeat
            motion.offset -= (motion.offset / (track.length).to_f).floor * (track.length).to_f
        else
            motion.offset = (0).java_max((track.length).java_min(motion.offset))
        end
        high = ((((track.points.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        low = 0
        while ((((high - low) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > 1
            middle = ((((((high + low) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)
            if track.points.get(middle)[2] < motion.offset
                low = middle
            else
                high = middle
            end
        end
        a = track.points.get(low)
        b = track.points.get(high)
        t = (motion.offset - a[2]) / (0.000001).java_max(b[2] - a[2])
        motion.angle = ((Math.atan2(b[1] - a[1], b[0] - a[0])) * 180 / Math::PI) + (((motion.speed < 0.0 ? 180 : 0))).to_f
        if motion.angle < 0.0
            motion.angle += 360.0
        end
        layer.gdObject.setX((((((motion.x + a[0] + (b[0] - a[0]) * t).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        layer.gdObject.setY((((((motion.y + a[1] + (b[1] - a[1]) * t).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        layer.updatePosition()
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end

end; end; end; end

