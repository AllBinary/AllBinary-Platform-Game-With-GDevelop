# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Local weapon HUD. The firing behavior remains the source of ammunition counts. 
class GDWeaponHud
    attr_accessor :slots, :hotkeys, :width, :height, :bounds, :selected, :changedFrame, :lastInput, :flashUntil, :flashColor, :remaining, :duration
    class Slot
        attr_accessor :name, :magazine, :capacity, :reserve, :locked

        def jfields_org_allbinary_game_canvas_GDWeaponHud_Slot
            @name = ""
            @magazine = 0 unless instance_variable_defined?(:@magazine)
            @capacity = 0 unless instance_variable_defined?(:@capacity)
            @reserve = 0 unless instance_variable_defined?(:@reserve)
            @locked = false unless instance_variable_defined?(:@locked)
        end

        def initialize
            jfields_org_allbinary_game_canvas_GDWeaponHud_Slot
        end
    end

    def jfields_org_allbinary_game_canvas_GDWeaponHud
        @slots = ::Java::Util::ArrayList.new()
        @hotkeys = false unless instance_variable_defined?(:@hotkeys)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @bounds = (Array.new(2, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @selected = 0 unless instance_variable_defined?(:@selected)
        @changedFrame = -1
        @lastInput = -1
        @flashUntil = 0 unless instance_variable_defined?(:@flashUntil)
        @flashColor = 0 unless instance_variable_defined?(:@flashColor)
        @remaining = 0.0 unless instance_variable_defined?(:@remaining)
        @duration = 0.0 unless instance_variable_defined?(:@duration)
    end
    

    def initialize(width, height, hotkeys)
        jfields_org_allbinary_game_canvas_GDWeaponHud
        @width = width
        @height = height
        @hotkeys = hotkeys
    end
    

    def setSlot(index, name, magazine, capacity, reserve, locked)
        if index < 1 || index > 64
            return
        end
        while @slots.size() < index
            @slots.add(Slot.new())
        end
        slot = @slots.get(((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        slot.name = name
        slot.locked = locked
        GDWeaponHud.ammo(slot, magazine, capacity, reserve)
        if @selected == 0 && !(locked)
            @selected = index
        end
        @bounds = (Array.new(((((2 + @slots.size() * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        step = (@width).java_idiv(@slots.size())
        i = 0
        while i < @slots.size()
            at = ((((2 + 4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @bounds[at] = ((((step * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @bounds[at + 1] = (((((@height * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(3)
            @bounds[at + 2] = ((((step - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @bounds[at + 3] = (@height).java_div(3)
            i += 1
        end
    end
    

    def self.ammo(slot, magazine, capacity, reserve)
        slot.capacity = [1, capacity].max
        slot.magazine = [slot.capacity, magazine].min
        slot.reserve = reserve
    end
    

    def select(index, frame)
        if index < 1 || index > @slots.size() || @selected == index || @slots.get(((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).locked
            return
        end
        @selected = index
        @changedFrame = frame
    end
    

    def selected()
        return @selected
    end
    

    def changed(state, layer)
        frame = state.frameIndex()
        if @lastInput != frame && state.layerVisible(layer.gdObject.gdLayerName)
            @lastInput = frame
            hit = state.titleHit(layer, @bounds)
            if hit >= 0
                self.select(((((hit + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
            elsif @hotkeys
                if state.justPressed("q") && !(@slots.isEmpty())
                    self.select((((((@selected).java_rem(@slots.size()) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), frame)
                end
                i = 1
                while i <= @slots.size()
                    if state.justPressed("Num" + (i).to_s)
                        self.select(i, frame)
                    end
                    i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            end
        end
        return @changedFrame == frame
    end
    

    def ammo(magazine, capacity, reserve)
        if @selected > 0
            GDWeaponHud.ammo(@slots.get(((((@selected - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), magazine, capacity, reserve)
        end
    end
    

    def reload(remaining, duration)
        remaining = remaining.to_f
        duration = duration.to_f
        @remaining = (0).java_max(remaining)
        @duration = (0).java_max(duration)
    end
    

    def flash(now, empty)
        @flashUntil = ((jw = (now + FLASH_MILLIS)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        @flashColor = (empty ? LOW : TEXT)
    end
    

    def paint(graphics, x, y, now)
        if @selected == 0
            return
        end
        slot = @slots.get(((((@selected - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        color = graphics.getColor()
        accent = (now < @flashUntil ? @flashColor : (slot.magazine >= 0 && ((((slot.magazine * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= slot.capacity ? LOW : ACTIVE))
        GDSettingsDialog.box(graphics, x, y, @width, @height, PANEL)
        label = (slot.magazine < 0 ? "Unlimited" : (slot.magazine).to_s + " / " + (((slot.reserve < 0 ? "Unlimited" : slot.reserve))).java_text)
        GDSettingsDialog.text(graphics, slot.name, ((((x + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + (@height).java_div(6)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), TEXT)
        GDSettingsDialog.text(graphics, label, ((((x + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + (((((@height * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(5)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), accent)
        fill = (@remaining > 0.0 && @duration > 0.0 ? (0).java_max(1.0 - @remaining / @duration) : (slot.magazine < 0 ? 1 : (slot.magazine).to_f / (slot.capacity).to_f))
        graphics.setColor((0xff000000 - 0x100000000) | accent)
        graphics.fillRect(((((x + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + (((((@height * 11) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(20)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((((((@width - 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * fill)).java_d2i, 4)
        i = 0
        while i < @slots.size()
            at = ((((2 + 4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            left = ((((x + @bounds[at]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top = ((((y + @bounds[at + 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            w = @bounds[at + 2]
            h = @bounds[at + 3]
            GDSettingsDialog.box(graphics, left, top, w, h, (@selected == ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) ? accent : DISABLED))
            GDSettingsDialog.text(graphics, (@slots.get(i).locked ? "-" : (((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).to_s), ((((left + (w).java_div(2) - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + (h).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (@selected == ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) ? PANEL : TEXT))
            i += 1
        end
        graphics.setColor(color)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:PANEL, 0x142231)
        const_set(:TEXT, 0xf3f6ff)
        const_set(:ACTIVE, 0x52dcff)
        const_set(:LOW, 0xff9455)
        const_set(:DISABLED, 0x405063)
        const_set(:FLASH_MILLIS, 120)
        begin
            const_set(:EMPTY, GDWeaponHud.new(0, 0, false))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY, :PANEL, :TEXT, :ACTIVE, :LOW, :DISABLED, :FLASH_MILLIS].include?(name)
            GDWeaponHud.java_static_fields
            return GDWeaponHud.const_get(name, false) if GDWeaponHud.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDSettingsDialog, "org/allbinary/game/canvas/GDSettingsDialog" unless const_defined?(:GDSettingsDialog, false)

begin
    GDWeaponHud.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

