# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
class GDEventForces
    attr_accessor :motions
    class Motion
        attr_accessor :vx, :vy, :xFraction, :yFraction, :angleFraction, :impulseFrame, :frameX, :frameY

        def jfields_org_allbinary_game_canvas_GDEventForces_Motion
            @vx = 0.0 unless instance_variable_defined?(:@vx)
            @vy = 0.0 unless instance_variable_defined?(:@vy)
            @xFraction = 0.0 unless instance_variable_defined?(:@xFraction)
            @yFraction = 0.0 unless instance_variable_defined?(:@yFraction)
            @angleFraction = 0.0 unless instance_variable_defined?(:@angleFraction)
            @impulseFrame = -1
            @frameX = 0.0 unless instance_variable_defined?(:@frameX)
            @frameY = 0.0 unless instance_variable_defined?(:@frameY)
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDEventForces_Motion
        end
    end

    def jfields_org_allbinary_game_canvas_GDEventForces
        @motions = ::Java::Util::WeakHashMap.new()
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDEventForces
    end
    

    def setVelocity(layer, x, y)
        x = x.to_f
        y = y.to_f
        motion = Motion.new()
        motion.vx = x
        motion.vy = y
        @motions.put(layer.gdObject, motion)
    end
    

    def add(layer, degrees, speed)
        degrees = degrees.to_f
        speed = speed.to_f
        if !(@motions.containsKey(layer.gdObject))
            @motions.put(layer.gdObject, Motion.new())
        end
        motion = @motions.get(layer.gdObject)
        motion.vx += Math.cos(((degrees) * Math::PI / 180)) * speed
        motion.vy += Math.sin(((degrees) * Math::PI / 180)) * speed
    end
    

    def speed(layer)
        if !(@motions.containsKey(layer.gdObject))
            return 0.0
        end
        motion = @motions.get(layer.gdObject)
        return Math.hypot(motion.vx, motion.vy)
    end
    

    def angle(layer)
        if !(@motions.containsKey(layer.gdObject))
            return layer.gdObject.ForceAngle()
        end
        motion = @motions.get(layer.gdObject)
        return ((360.0 + ((Math.atan2(motion.vy, motion.vx)) * 180 / Math::PI))).java_rem(360.0)
    end
    

    def reflectNormal(layer, nx, ny)
        nx = nx.to_f
        ny = ny.to_f
        if !(@motions.containsKey(layer.gdObject))
            return
        end
        motion = @motions.get(layer.gdObject)
        dot = motion.vx * nx + motion.vy * ny
        if dot >= 0.0
            return
        end
        motion.vx -= 2.0 * dot * nx
        motion.vy -= 2.0 * dot * ny
        motion.xFraction = 0.0
        motion.yFraction = 0.0
    end
    

    def reflect(layer, horizontal, sign)
        if !(@motions.containsKey(layer.gdObject))
            return
        end
        motion = @motions.get(layer.gdObject)
        if horizontal
            motion.vx = (sign).to_f * (motion.vx).abs
            motion.xFraction = 0.0
        else
            motion.vy = (sign).to_f * (motion.vy).abs
            motion.yFraction = 0.0
        end
    end
    

    def stop(layer)
        @motions.remove(layer.gdObject)
        layer.StopForce()
    end
    

    # throws Exception
    def impulse(layer, degrees, speed, elapsed)
        degrees = degrees.to_f
        speed = speed.to_f
        if elapsed <= 0 || layer.isDestroyed()
            return
        end
        if !(@motions.containsKey(layer.gdObject))
            @motions.put(layer.gdObject, Motion.new())
        end
        motion = @motions.get(layer.gdObject)
        distance = speed * (elapsed).to_f / 1000.0
        self.advance(layer, motion, Math.cos(((degrees) * Math::PI / 180)) * distance, Math.sin(((degrees) * Math::PI / 180)) * distance, elapsed)
    end
    

    def component(layer, horizontal, frame)
        motion = @motions.get(layer.gdObject)
        if motion == nil
            return 0.0
        end
        base = (horizontal ? motion.vx : motion.vy)
        if motion.impulseFrame != frame
            return base
        end
        return base + ((horizontal ? motion.frameX : motion.frameY))
    end
    

    def impulseXY_j4(layer, vx, vy, elapsed)
        vx = vx.to_f
        vy = vy.to_f
        self.moveBy(layer, vx * (elapsed).to_f / 1000.0, vy * (elapsed).to_f / 1000.0, elapsed)
    end
    java_overload_classes(:impulseXY_j4) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil, nil, nil] }
    

    def impulseXY_j5(layer, vx, vy, elapsed, frame)
        vx = vx.to_f
        vy = vy.to_f
        self.impulseXY(layer, vx, vy, elapsed)
        motion = @motions.get(layer.gdObject)
        if motion.impulseFrame != frame
            motion.frameX = 0.0
            motion.frameY = 0.0
            motion.impulseFrame = frame
        end
        motion.frameX += vx
        motion.frameY += vy
    end
    java_overload_classes(:impulseXY_j5) { [::Org::Allbinary::Game::Layer::GDGameLayer, nil, nil, nil, nil] }

    def impulseXY(*java_overload_args)
        return impulseXY_j4(*java_overload_args) if java_overload_args.length == 4
        return impulseXY_j5(*java_overload_args) if java_overload_args.length == 5
        raise ArgumentError, "No method impulseXY takes #{java_overload_args.length} arguments"
    end
    

    def moveBy(layer, dx, dy, elapsed)
        dx = dx.to_f
        dy = dy.to_f
        if !(@motions.containsKey(layer.gdObject))
            @motions.put(layer.gdObject, Motion.new())
        end
        self.advance(layer, @motions.get(layer.gdObject), dx, dy, elapsed)
    end
    

    # throws Exception
    def rotate(layer, degrees)
        degrees = degrees.to_f
        if !(@motions.containsKey(layer.gdObject))
            @motions.put(layer.gdObject, Motion.new())
        end
        motion = @motions.get(layer.gdObject)
        motion.angleFraction += degrees
        turn = (((((motion.angleFraction).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        motion.angleFraction -= (turn).to_f
        if turn != 0
            layer.gdObject.setAngle((((((layer.gdObject.Angle() + turn)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }) + 32768) % 65536 - 32768), layer)
        end
    end
    

    def advance(layer, motion, x, y, elapsed)
        x = x.to_f
        y = y.to_f
        motion.xFraction += x
        motion.yFraction += y
        dx = (((((motion.xFraction).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        dy = (((((motion.yFraction).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        motion.xFraction -= (dx).to_f
        motion.yFraction -= (dy).to_f
        layer.setPosition(layer.getXP() + dx, layer.getYP() + dy, layer.getZP())
        layer.updateGDObject(elapsed)
    end
    

    # throws Exception
    def step(layers, elapsed)
        if elapsed <= 0
            return
        end
        i = 0
        while i < layers.size()
            layer = layers.get(i)
            if !(@motions.containsKey(layer.gdObject)) || layer.isDestroyed()
                i += 1; next
            end
            motion = @motions.get(layer.gdObject)
            self.advance(layer, motion, motion.vx * (elapsed).to_f / 1000.0, motion.vy * (elapsed).to_f / 1000.0, elapsed)
            i += 1
        end
    end
    

    def reset()
        @motions.clear()
    end
end

module ::Java; module Util; autoload :WeakHashMap, "java/util/WeakHashMap" unless const_defined?(:WeakHashMap, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

end; end; end; end

