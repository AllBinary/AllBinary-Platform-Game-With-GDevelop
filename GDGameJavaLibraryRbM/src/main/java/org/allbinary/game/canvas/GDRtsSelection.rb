# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Tracks the drag preview independently of the committed selection. 
class GDRtsSelection
    attr_accessor :selected, :preview, :startX, :startY, :dragging, :additive, :subtractive

    def jfields_org_allbinary_game_canvas_GDRtsSelection
        @selected = ::Java::Util::HashSet.new()
        @preview = ::Java::Util::HashSet.new()
        @startX = 0 unless instance_variable_defined?(:@startX)
        @startY = 0 unless instance_variable_defined?(:@startY)
        @dragging = false unless instance_variable_defined?(:@dragging)
        @additive = false unless instance_variable_defined?(:@additive)
        @subtractive = false unless instance_variable_defined?(:@subtractive)
    end

    def initialize
        jfields_org_allbinary_game_canvas_GDRtsSelection
    end
    

    def reset()
        @selected.clear()
        @preview.clear()
        @dragging = false
    end
    

    def contains(unit, pending)
        return ((pending ? @preview : @selected)).contains(unit)
    end
    

    # throws Exception
    def update(state, units, painter, x, y, button, add, subtract, color)
        painter.control().beginFrame()
        pressed = state.pointerDown(button)
        if pressed && !(@dragging)
            @dragging = true
            @startX = x
            @startY = y
            @additive = state.held(add)
            @subtractive = state.held(subtract)
            if !(@additive) && !(@subtractive)
                @selected.clear()
            end
        end
        if !(@dragging)
            return
        end
        left = [@startX, x].min
        right = [@startX, x].max
        top = [@startY, y].min
        bottom = [@startY, y].max
        box = left != right && top != bottom
        if pressed && box
            painter.control().rectangle(left, top, right, bottom, color)
        end
        @preview.clear()
        (units).java_for_each do |unit|
            if unit.isDestroyed()
                @selected.remove(unit)
                next
            end
            anyType = unit.gdObject
            centerX = anyType.CenterX() - unit.spriteOriginX()
            centerY = anyType.CenterY() - unit.spriteOriginY()
            contains = (box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : unit.pathContains(x, y))
            if contains
                @preview.add(unit)
            end
        end
        if !(pressed)
            if @subtractive
                @selected.removeAll(@preview)
            else
                @selected.addAll(@preview)
            end
            @preview.clear()
            @dragging = false
        end
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashSet, "java/util/HashSet" unless const_defined?(:HashSet, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

end; end; end; end

