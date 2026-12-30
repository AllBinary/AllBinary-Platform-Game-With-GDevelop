# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Native implementation of the supplied Absorbus event functions. 
class GDAbsorbus
    

    def initialize()
    end
    

    def self.selected(candidates, picked, slot, newest)
        if slot >= 0 && slot < picked.length && candidates.contains(picked[slot])
            return picked[slot]
        end
        jfaN65861 = picked
        jfiN65861 = 0
        while jfiN65861 < jfaN65861.length
            candidate = jfaN65861[jfiN65861]
            jfiN65861 += 1
            if candidate != nil && candidates.contains(candidate)
                return candidate
            end
        end
        return candidates.get((newest ? ((((candidates.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : 0))
    end
    

    # throws Exception
    def self.execute(data, action, picked, sourceSlot, targetSlot)
        place = (action == "Absorbus::PlaceImage")
        remove = (action == "Absorbus::RemoveWithImage")
        sources = ::Java::Util::ArrayList.new()
        targets = ::Java::Util::ArrayList.new()
        data.collect(data.p(1), sources)
        data.collect(data.p((place || remove ? 2 : 3)), targets)
        if sources.isEmpty() || targets.isEmpty()
            return false
        end
        first = GDAbsorbus.selected(sources, picked, sourceSlot, place)
        if first.isDestroyed()
            return false
        end
        if remove
            attached = false
            (targets).java_for_each do |image|
                if !(image.isDestroyed()) && data.state.attached(image, first)
                    image.setDestroyed(true)
                    attached = true
                end
            end
            if attached
                first.setDestroyed(true)
            end
            return attached
        end
        second = GDAbsorbus.selected(targets, picked, targetSlot, place)
        if second == first || second.isDestroyed()
            return false
        end
        if place
            scale = first.gdObject.width / REFERENCE_DIAMETER
            second.gdObject.scaleX = scale
            second.gdObject.scaleY = scale
            second.setScalable()
            GDAbsorbus.center(second, first.gdObject.CenterX(), first.gdObject.CenterY())
            return true
        end
        physics = data.state.physics()
        if !(physics.ready())
            return false
        end
        dx = second.gdObject.CenterX() - first.gdObject.CenterX()
        dy = second.gdObject.CenterY() - first.gdObject.CenterY()
        vx = physics.velocity(first, true)
        vy = physics.velocity(first, false)
        otherX = physics.velocity(second, true)
        otherY = physics.velocity(second, false)
        if (action == "Absorbus::AreGoingNearer")
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0
        end
        diameter = first.gdObject.width
        other = second.gdObject.width
        reduced = (0).java_max(2 * Math.hypot(dx, dy) - diameter)
        if reduced >= other || diameter <= 0.0
            return false
        end
        original = diameter * diameter
        transferred = other * other - reduced * reduced
        total = original + transferred
        GDAbsorbus.resize(physics, first, (((((Math.sqrt(total)).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        GDAbsorbus.resize(physics, second, (((((reduced).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        physics.velocity(first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total)
        return true
    end
    

    # throws Exception
    def self.center(layer, x, y)
        layer.setPosition(layer.getXP() + x - layer.gdObject.CenterX(), layer.getYP() + y - layer.gdObject.CenterY(), layer.getZP())
        layer.updateGDObject(0)
    end
    

    # throws Exception
    def self.resize(physics, layer, size)
        anyType = layer.gdObject
        x = anyType.CenterX()
        y = anyType.CenterY()
        anyType.scaleX *= (size).to_f / (1).java_max(anyType.width)
        anyType.scaleY *= (size).to_f / (1).java_max(anyType.height)
        anyType.updateSize(size, size)
        layer.updateSize()
        layer.setScalable()
        GDAbsorbus.center(layer, x, y)
        physics.resizeCircle(layer, size)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:REFERENCE_DIAMETER, 124.0)
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:REFERENCE_DIAMETER].include?(name)
            GDAbsorbus.java_static_fields
            return GDAbsorbus.const_get(name, false) if GDAbsorbus.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)
autoload :GDPhysicsWorld, "org/allbinary/game/canvas/GDPhysicsWorld" unless const_defined?(:GDPhysicsWorld, false)

begin
    GDAbsorbus.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

