# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Native periodic ObjectSpawner behavior. Capacity is lifetime remaining, maximum is concurrently alive. 
class GDObjectSpawner
    attr_accessor :children, :maximum, :offsetX, :offsetY, :last, :full, :unlimited, :capacity, :period, :spawned

    def jfields_org_allbinary_game_canvas_GDObjectSpawner
        @children = ::Java::Util::ArrayList.new()
        @maximum = 0 unless instance_variable_defined?(:@maximum)
        @offsetX = 0 unless instance_variable_defined?(:@offsetX)
        @offsetY = 0 unless instance_variable_defined?(:@offsetY)
        @last = 0 unless instance_variable_defined?(:@last)
        @full = false unless instance_variable_defined?(:@full)
        @unlimited = false unless instance_variable_defined?(:@unlimited)
        @capacity = 0 unless instance_variable_defined?(:@capacity)
        @period = 0.0 unless instance_variable_defined?(:@period)
        @spawned = false unless instance_variable_defined?(:@spawned)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDObjectSpawner
    end
    

    def configure(period, capacity, maximum, offsetX, offsetY, unlimited)
        period = period.to_f
        @period = period
        @capacity = capacity
        @maximum = maximum
        @offsetX = offsetX
        @offsetY = offsetY
        @unlimited = unlimited
    end
    

    def capacity()
        return @capacity
    end
    

    def period()
        return @period
    end
    

    def active()
        return @children.size()
    end
    

    # throws Exception
    def spawn(state, owner, target)
        @spawned = false
        now = state.sceneTime()
        i = ((((@children.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while i >= 0
            child = @children.get(i)
            if child.isDestroyed() || !(target.instances.contains(child))
                @children.remove(i)
            end
            i = ((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        if @maximum > 0 && @children.size() >= @maximum
            @full = true
            return
        end
        if @full || now < @last
            @last = now
            @full = false
        end
        if (!(@unlimited) && @capacity <= 0) || (((jw = (now - @last)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)).to_f <= 1000.0 * @period
            return
        end
        child = target.create(state, owner.gdObject.BoundingBoxCenterX() + @offsetX, owner.gdObject.BoundingBoxCenterY() + @offsetY, owner.gdObject.gdLayerName)
        child.linkedGDGameLayerList.add(owner)
        owner.linkedGDGameLayerList.add(child)
        @children.add(child)
        if !(@unlimited)
            @capacity = ((((@capacity - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        @last = now
        @spawned = true
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
autoload :GDExtensionObjectList, "org/allbinary/game/canvas/GDExtensionObjectList" unless const_defined?(:GDExtensionObjectList, false)
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

end; end; end; end

