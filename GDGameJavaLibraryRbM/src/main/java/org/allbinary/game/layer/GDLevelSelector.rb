# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

# Grid and map buttons use the authored tile order, including snake layouts. 
class GDLevelSelector
    attr_accessor :positions, :total, :slots, :atlas, :showStars, :stars, :unlocked, :chosen, :page

    def jfields_org_allbinary_game_layer_GDLevelSelector
        @positions = nil unless instance_variable_defined?(:@positions)
        @total = 0 unless instance_variable_defined?(:@total)
        @slots = 0 unless instance_variable_defined?(:@slots)
        @atlas = nil unless instance_variable_defined?(:@atlas)
        @showStars = false unless instance_variable_defined?(:@showStars)
        @stars = Array.new(0, nil)
        @unlocked = 0 unless instance_variable_defined?(:@unlocked)
        @chosen = 0 unless instance_variable_defined?(:@chosen)
        @page = 0 unless instance_variable_defined?(:@page)
    end

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_game_layer_GDLevelSelector_0(*args)
        when 5 then jnew_org_allbinary_game_layer_GDLevelSelector_5(*args)
        else raise ArgumentError, "No constructor of GDLevelSelector takes #{args.length} arguments"
        end
    end
    

    def jnew_org_allbinary_game_layer_GDLevelSelector_0()
        jfields_org_allbinary_game_layer_GDLevelSelector
        @positions = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @total = 0
        @slots = 0
        @atlas = Array.new(0, nil)
        @showStars = false
    end
    

    def jnew_org_allbinary_game_layer_GDLevelSelector_5(resource, count, available, showStars, positions)
        jfields_org_allbinary_game_layer_GDLevelSelector
        @positions = positions
        @total = count
        @unlocked = available
        @slots = (((((positions.length).java_div(2) - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        @showStars = showStars
        @atlas = [GDWorldImage.load(resource)]
    end
    

    def setStars(values)
        @stars = values
    end
    

    def goToLevel(level)
        if @slots > 0
            @page = ([0, (((([level, @total].min - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max).java_idiv(@slots)
        end
    end
    

    def click(x, y)
        i = 0
        while i < ((((@slots + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dx = ((((x - @positions[i * 2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            dy = ((((y - @positions[i * 2 + 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            size = (i < @slots ? 96 : 64)
            if dx < 0 || dy < 0 || dx >= size || dy >= size
                i += 1; next
            end
            if i == @slots
                @page = [0, ((((@page - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            elsif i > @slots
                if (((((@page + 1) * @slots) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < @total
                    @page = ((((@page + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
            else
                level = ((((@page * @slots + i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if level <= @unlocked && level <= @total
                    @chosen = level
                end
            end
            return
            i += 1
        end
    end
    

    def region(graphics, index, width, height, x, y)
        graphics.drawRegion(@atlas[0], (index).remainder(10) * 96, (((((index).java_div(10) * 96) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, height, 0, x, y, ::Javax::Microedition::Lcdui::Graphics::TOP | ::Javax::Microedition::Lcdui::Graphics::LEFT)
    end
    

    def paint(graphics, x, y)
        i = 0
        while i < @slots
            level = ((((@page * @slots + i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if level > @total
                break
            end
            left = ((((x + @positions[2 * i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top = ((((y + @positions[2 * i + 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            self.region(graphics, (level <= @unlocked ? level : 0), 96, 96, left, top)
            if @showStars
                score = (level <= @stars.length && @stars[level - 1].is_a?(Number) ? (@stars[level - 1]).to_i : 0)
                self.region(graphics, ((((@total + 1 + [0, [3, score].min].max) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 91, 35, ((((left + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + 98) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            end
            i += 1
        end
        if @total > @slots
            self.region(graphics, ((((@total + 7 + @page) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 96, 40, ((((x + @positions[@positions.length - 2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @positions[@positions.length - 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            i = 0
            while i < 2
                offset = ((((2 * (@slots + i)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                self.region(graphics, ((((@total + 5 + i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 64, 64, ((((x + @positions[offset]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @positions[offset + 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                i += 1
            end
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NONE, GDLevelSelector.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NONE].include?(name)
            GDLevelSelector.java_static_fields
            return GDLevelSelector.const_get(name, false) if GDLevelSelector.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)

begin
    GDLevelSelector.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

