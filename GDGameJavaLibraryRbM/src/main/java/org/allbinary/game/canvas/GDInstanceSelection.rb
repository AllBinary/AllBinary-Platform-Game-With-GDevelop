# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Picks are scoped by the generated condition/action IDs, including parent event picks. 
class GDInstanceSelection
    attr_accessor :members

    def jfields_org_allbinary_game_canvas_GDInstanceSelection
        @members = ::Java::Util::IdentityHashMap.new()
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDInstanceSelection
    end
    

    def reset()
        @members.clear()
    end
    

    def include(layer)
        @members.put(layer, true)
    end
    

    def includes(layer)
        return true.equals(@members.get(layer))
    end
    

    def consider(layer)
        if !(@members.containsKey(layer))
            @members.put(layer, false)
        end
    end
    

    def restrict(layers)
        i = ((((layers.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while i >= 0
            layer = layers.get(i)
            if false.equals(@members.get(layer))
                layers.remove(i)
            end
            i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    # throws Exception
    def choose(layers, random)
        live = 0
        (layers).java_for_each do |layer|
            self.consider(layer)
            if !(layer.isDestroyed())
                live = ((((live + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        if live == 0
            return false
        end
        index = random.nextInt(live)
        (layers).java_for_each do |layer|
            if !(layer.isDestroyed()) && (jp = index; index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp) == 0
                self.include(layer)
                return true
            end
        end
        return false
    end
    

    # throws Exception
    def facing(subjects, targets, tolerance, inverted)
        tolerance = tolerance.to_f
        matched = false
        if !(inverted)
            (targets).java_for_each do |layer|
                self.consider(layer)
            end
        end
        (subjects).java_for_each do |first|
            self.consider(first)
            if first.isDestroyed()
                next
            end
            subject = first.gdObject
            x = subject.X() + subject.width * 0.5
            y = subject.Y() + subject.height * 0.5
            any = false
            (targets).java_for_each do |second|
                if first == second || second.isDestroyed()
                    next
                end
                target = second.gdObject
                dx = target.X() + target.width * 0.5 - x
                dy = target.Y() + target.height * 0.5 - y
                angle = ((Math.atan2(dy, dx)) * 180 / Math::PI)
                delta = Math.IEEEremainder(subject.Angle() - angle, 360.0)
                if (delta).abs <= tolerance * 0.5
                    any = true
                    if !(inverted)
                        self.include(second)
                    end
                end
            end
            if any != inverted
                self.include(first)
                matched = true
            end
        end
        return matched
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :IdentityHashMap, "java/util/IdentityHashMap" unless const_defined?(:IdentityHashMap, false); end; end
module ::Java; module Util; autoload :Random, "java/util/Random" unless const_defined?(:Random, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end

end; end; end; end

