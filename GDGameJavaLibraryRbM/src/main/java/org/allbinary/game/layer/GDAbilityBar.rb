# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

# Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
class GDAbilityBar
    attr_accessor :slots, :icons, :startX, :startY, :stepX, :stepY, :size, :width, :height, :stride, :pixels, :useKeys, :time
    class Slot
        attr_accessor :id, :name, :key, :icon, :interval, :deadline, :maximum, :charges, :locked, :highlighted, :triggered, :held

        def jfields_org_allbinary_game_layer_GDAbilityBar_Slot
            @id = ""
            @name = ""
            @key = ""
            @icon = 0 unless instance_variable_defined?(:@icon)
            @interval = 0 unless instance_variable_defined?(:@interval)
            @deadline = 0 unless instance_variable_defined?(:@deadline)
            @maximum = 0 unless instance_variable_defined?(:@maximum)
            @charges = 0 unless instance_variable_defined?(:@charges)
            @locked = false unless instance_variable_defined?(:@locked)
            @highlighted = false unless instance_variable_defined?(:@highlighted)
            @triggered = false unless instance_variable_defined?(:@triggered)
            @held = false unless instance_variable_defined?(:@held)
        end

        def initialize
            jfields_org_allbinary_game_layer_GDAbilityBar_Slot
        end
        

        def reset()
            @deadline = 0
            @charges = @maximum
        end
        

        def advance(now)
            @triggered = false
            if @deadline == 0 || @deadline > now
                return
            end
            if @maximum > 0 && @charges < @maximum
                @charges = ((((@charges + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            @deadline = (@charges < @maximum ? ((jw = (now + @interval)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) : 0)
        end
        

        def trigger(now)
            if @locked || @triggered || ((@maximum == 0 ? @deadline > now : @charges == 0))
                return
            end
            if @maximum > 0
                @charges = ((((@charges - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if @interval > 0 && @deadline == 0
                @deadline = ((jw = (now + @interval)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
            end
            @triggered = true
        end
    end

    def jfields_org_allbinary_game_layer_GDAbilityBar
        @slots = ::Java::Util::ArrayList.new()
        @icons = ::Java::Util::ArrayList.new()
        @startX = 0 unless instance_variable_defined?(:@startX)
        @startY = 0 unless instance_variable_defined?(:@startY)
        @stepX = 0 unless instance_variable_defined?(:@stepX)
        @stepY = 0 unless instance_variable_defined?(:@stepY)
        @size = 0 unless instance_variable_defined?(:@size)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @stride = 0 unless instance_variable_defined?(:@stride)
        @pixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @useKeys = false unless instance_variable_defined?(:@useKeys)
        @time = 0 unless instance_variable_defined?(:@time)
    end

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_game_layer_GDAbilityBar_0(*args)
        when 10 then jnew_org_allbinary_game_layer_GDAbilityBar_10(*args)
        else raise ArgumentError, "No constructor of GDAbilityBar takes #{args.length} arguments"
        end
    end
    

    def jnew_org_allbinary_game_layer_GDAbilityBar_0()
        jfields_org_allbinary_game_layer_GDAbilityBar
    end
    

    def jnew_org_allbinary_game_layer_GDAbilityBar_10(atlas, names, width, height, x, y, size, spacing, vertical, keys)
        jfields_org_allbinary_game_layer_GDAbilityBar
        @width = width
        @height = height
        @startX = x
        @startY = y
        @size = size
        @stepX = (vertical ? 0 : ((((size + spacing) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @stepY = (vertical ? ((((size + spacing) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : 0)
        @useKeys = keys
        (names.java_split(",")).java_for_each do |icon|
            @icons.add(icon)
        end
        image = GDWorldImage.load(atlas)
        @stride = image.getWidth()
        @pixels = (Array.new(@stride * image.getHeight(), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        image.getRGB(@pixels, 0, @stride, 0, 0, @stride, image.getHeight())
    end
    

    def slot(id)
        (@slots).java_for_each do |slot|
            if slot.id.equals(id)
                return slot
            end
        end
        raise ::Java::Lang::IllegalArgumentException.new("Unknown ability " + (id).java_text)
    end
    

    def add(id, name, icon, key, seconds, maximum)
        seconds = seconds.to_f
        if (self).equal?(GDAbilityBar::EMPTY)
            raise ::Java::Lang::IllegalStateException.new("Uninitialized ability bar")
        end
        found = false
        (@slots).java_for_each do |existing|
            if existing.id.equals(id)
                found = true
                break
            end
        end
        slot = (found ? self.slot(id) : Slot.new())
        slot.id = id
        slot.name = name
        slot.key = key
        slot.icon = @icons.indexOf(icon)
        if slot.icon < 0
            raise ::Java::Lang::IllegalArgumentException.new("Missing ability icon " + (icon).java_text)
        end
        slot.interval = [0, (seconds * 1000.0).java_round].max
        slot.maximum = [0, maximum].max
        slot.reset()
        if !(found)
            @slots.add(slot)
        end
    end
    

    def reset()
        (@slots).java_for_each do |item|
            item.reset()
        end
    end
    

    def lock(id, locked)
        self.slot(id).locked = locked
    end
    

    def highlight(id, active)
        self.slot(id).highlighted = active
    end
    

    def triggered(id)
        return self.slot(id).triggered
    end
    

    def locked(id)
        return self.slot(id).locked
    end
    

    def charges(id)
        return self.slot(id).charges
    end
    

    def count()
        return @slots.size()
    end
    

    def key(index)
        return @slots.get(index).key
    end
    

    def keys()
        return @useKeys
    end
    

    def remaining(id)
        return [0, ((jw = (self.slot(id).deadline - @time)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)].max
    end
    

    def begin_(now)
        @time = now
        (@slots).java_for_each do |item|
            item.advance(now)
        end
    end
    

    def input(index, held, pressed)
        slot = @slots.get(index)
        if pressed || (held && !(slot.held))
            slot.trigger(@time)
        end
        slot.held = held
    end
    

    def at(x, y)
        index = 0
        while index < @slots.size()
            dx = ((((x - @startX - index * @stepX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dy = ((((y - @startY - index * @stepY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if dx >= 0 && dx < @size && dy >= 0 && dy < @size
                return index
            end
            index += 1
        end
        return -1
    end
    

    def click(x1, y1, x2, y2)
        index = self.at(x1, y1)
        if index >= 0 && index == self.at(x2, y2)
            @slots.get(index).trigger(@time)
        end
    end
    

    def draw(graphics, index, x, y, rows)
        start = ((((@size - rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if rows > 0
            offset = (((((@height + (index).java_div(4) * @size + start) * @stride + (index).remainder(4) * @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            graphics.drawRGB(@pixels, offset, @stride, x, ((((y + start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @size, rows, true)
        end
    end
    

    def label(graphics, value, kind, x, y)
        first = ((((@height + @size * (((((((@icons.size() + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(4))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        i = 0
        while i < value.length
            glyph = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ".indexOf((value[i]).upcase)
            if glyph < 0
                i += 1; next
            end
            offset = (((((first + (kind + (glyph).java_div(10)) * 30) * @stride + (glyph).remainder(10) * 28) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            graphics.drawRGB(@pixels, offset, @stride, ((((x + i * 16) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, 28, 30, true)
            i += 1
        end
    end
    

    def paint(graphics, x, y)
        graphics.drawRGB(@pixels, 0, @stride, x, y, @width, @height, true)
        index = 0
        while index < @slots.size()
            slot = @slots.get(index)
            left = ((((x + @startX + index * @stepX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top = ((((y + @startY + index * @stepY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.draw(graphics, slot.icon, left, top, @size)
            if slot.highlighted
                self.draw(graphics, ((((@icons.size() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), left, top, @size)
            end
            if slot.locked
                self.draw(graphics, @icons.size(), left, top, @size)
            end
            remaining = [0, ((jw = (slot.deadline - @time)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)].max
            if remaining > 0 && slot.interval > 0
                self.draw(graphics, ((((@icons.size() + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), left, top, (((([@size, (((jw = (remaining * @size)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)).java_div(slot.interval)].min) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                self.label(graphics, (((((jw = (remaining + 999)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))).java_div(1000)).to_s, 5, ((((left + (@size).java_div(2) - 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + (@size).java_div(2) - 12) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            end
            if @useKeys
                self.label(graphics, slot.key, 0, left, ((((top - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            end
            if slot.maximum > 0
                self.label(graphics, (slot.charges).to_s, 4, ((((left + @size - 29) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + @size - 31) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            end
            index += 1
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDAbilityBar.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDAbilityBar.java_static_fields
            return GDAbilityBar.const_get(name, false) if GDAbilityBar.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)

begin
    GDAbilityBar.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

