# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
class GDUpgradePicker
    attr_accessor :cards, :originalTitle, :originalSubtitle, :originalRerollText, :originalCount, :spacing, :pause, :darken, :escape, :lastFrame, :pickedFrame, :rerollFrame, :picked, :focused, :bounds, :opened, :previousScale, :title, :subtitle, :rerollText, :rerolls
    class Card
        attr_accessor :id, :title, :description, :icon, :rarity, :badge, :stat

        def jfields_org_allbinary_game_canvas_GDUpgradePicker_Card
            @id = nil unless instance_variable_defined?(:@id)
            @title = nil unless instance_variable_defined?(:@title)
            @description = nil unless instance_variable_defined?(:@description)
            @icon = nil unless instance_variable_defined?(:@icon)
            @rarity = nil unless instance_variable_defined?(:@rarity)
            @badge = nil unless instance_variable_defined?(:@badge)
            @stat = nil unless instance_variable_defined?(:@stat)
        end
        

        def initialize(id, title, description, icon, rarity, badge, stat)
            jfields_org_allbinary_game_canvas_GDUpgradePicker_Card
            @id = id
            @title = title
            @description = description
            @icon = icon
            @rarity = rarity
            @badge = badge
            @stat = stat
        end
        

        def color()
            if "Legendary".casecmp?(@rarity)
                return 0xffbd42
            end
            if "Epic".casecmp?(@rarity)
                return 0xc48aff
            end
            if "Rare".casecmp?(@rarity)
                return 0x61c9ff
            end
            return 0x7be3b2
        end
    end

    def jfields_org_allbinary_game_canvas_GDUpgradePicker
        @cards = ::Java::Util::ArrayList.new()
        @originalTitle = nil unless instance_variable_defined?(:@originalTitle)
        @originalSubtitle = nil unless instance_variable_defined?(:@originalSubtitle)
        @originalRerollText = nil unless instance_variable_defined?(:@originalRerollText)
        @originalCount = 0 unless instance_variable_defined?(:@originalCount)
        @spacing = 0 unless instance_variable_defined?(:@spacing)
        @pause = false unless instance_variable_defined?(:@pause)
        @darken = false unless instance_variable_defined?(:@darken)
        @escape = false unless instance_variable_defined?(:@escape)
        @lastFrame = -1
        @pickedFrame = -1
        @rerollFrame = -1
        @picked = ""
        @focused = 0 unless instance_variable_defined?(:@focused)
        @bounds = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @opened = false unless instance_variable_defined?(:@opened)
        @previousScale = 1.0
        @title = nil unless instance_variable_defined?(:@title)
        @subtitle = nil unless instance_variable_defined?(:@subtitle)
        @rerollText = nil unless instance_variable_defined?(:@rerollText)
        @rerolls = 0 unless instance_variable_defined?(:@rerolls)
    end
    

    def initialize(title, subtitle, rerollText, rerolls, spacing, pause, darken, escape)
        jfields_org_allbinary_game_canvas_GDUpgradePicker
        @originalTitle = title
        @originalSubtitle = subtitle
        @originalRerollText = rerollText
        @originalCount = [0, rerolls].max
        @spacing = [0, spacing].max
        @pause = pause
        @darken = darken
        @escape = escape
        self.reset()
    end
    

    def reset()
        self.clear()
        @title = @originalTitle
        @subtitle = @originalSubtitle
        @rerollText = @originalRerollText
        @rerolls = @originalCount
        @opened = false
        @lastFrame = -1
        @pickedFrame = -1
        @rerollFrame = -1
        @picked = ""
    end
    

    def clear()
        @cards.clear()
        @focused = 0
        @bounds = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
    end
    

    def add(id, title, description, icon, rarity, badge, stat)
        @cards.add(Card.new(id, title, description, icon, rarity, badge, stat))
    end
    

    def count()
        return @cards.size()
    end
    

    def isOpen()
        return @opened
    end
    

    def rerolled(frame)
        return @rerollFrame == frame
    end
    

    def wasPicked(frame)
        return @pickedFrame == frame
    end
    

    def picked_j2(frame, id)
        return self.wasPicked(frame) && (@picked == id)
    end

    def picked(*java_overload_args)
        return picked_j2(*java_overload_args) if java_overload_args.length == 2
        return @picked if java_overload_args.empty?
        raise ArgumentError, "No method picked takes #{java_overload_args.length} arguments"
    end
    

    def open(state)
        if !(@opened) && @pause
            @previousScale = state.timeScale
            state.timeScale = 0
        end
        @opened = true
        @lastFrame = state.frameIndex()
        @focused = 0
    end
    

    def close(state)
        if @opened && @pause
            state.timeScale = @previousScale
        end
        @opened = false
    end
    

    def layout(width, height)
        count = @cards.size()
        length = ((((2 + 4 * (count + 1)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @bounds.length == length && @bounds[0] == width && @bounds[1] == height
            return
        end
        @bounds = (Array.new(length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @bounds[0] = width
        @bounds[1] = height
        gap = [@spacing, (width).java_idiv((((((3 * (count + 1)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))].min
        cardWidth = ((((((width - (count + 1) * gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_idiv([1, count].max)
        i = 0
        while i < count
            start = ((((2 + 4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @bounds[start] = ((((gap + i * (cardWidth + gap)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @bounds[start + 1] = (height).java_div(5)
            @bounds[start + 2] = cardWidth
            @bounds[start + 3] = (((((height * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(5)
            i += 1
        end
        @bounds[length - 4] = (width).java_div(3)
        @bounds[length - 3] = (((((height * 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(6)
        @bounds[length - 2] = (width).java_div(3)
        @bounds[length - 1] = (height).java_div(8)
    end
    

    def input(state, layer)
        frame = state.frameIndex()
        if !(@opened) || @lastFrame == frame || @cards.isEmpty() || !(layer.isVisible())
            return
        end
        @lastFrame = frame
        self.layout(layer.gdObject.width, layer.gdObject.height)
        hit = state.titleHit(layer, @bounds)
        count = @cards.size()
        if @escape && state.justPressed("Escape")
            self.close(state)
            return
        end
        selection = hit
        if selection < 0
            i = 0
            while i < [4, count].min
                if state.justPressed("Num" + ((((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_s)
                    selection = i
                    break
                end
                i += 1
            end
        end
        if @rerolls > 0 && (hit == count || (selection < 0 && state.justPressed("r")))
            @rerolls = ((((@rerolls - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @rerollFrame = frame
            return
        end
        if selection < 0
            if state.justPressed("Right") || state.justPressed("d")
                @focused = ((((((@focused + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(count)
            elsif state.justPressed("Left") || state.justPressed("a")
                @focused = ((((((@focused + count - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(count)
            end
            if state.justPressed("Space") || state.justPressed("Return")
                selection = @focused
            end
        end
        if selection >= 0 && selection < count
            @picked = @cards.get(selection).id
            @pickedFrame = frame
            self.close(state)
        end
    end
    

    def self.description(graphics, text, center, y, width)
        font = graphics.getFont()
        start = 0
        row = 0
        while row < 3 && start < text.length
            end_ = text.length
            while end_ > ((((start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && font.stringWidth(text[start...end_]) > width
                end_ = ((((end_ - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if end_ < text.length
                space = text.lastIndexOf(" ", end_)
                if space > start
                    end_ = space
                end
            end
            GDSettingsDialog.center(graphics, text[start...end_], center, y + row * font.getHeight())
            start = end_
            while start < text.length && text[start] == " "
                start = ((((start + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            row = ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def paint(graphics, x, y, width, height)
        if !(@opened) || width <= 0 || height <= 0
            return
        end
        self.layout(width, height)
        font = graphics.getFont()
        color = graphics.getColor()
        begin
            if @darken
                GDSettingsDialog.box(graphics, x, y, width, height, 0x141a30)
            end
            graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, [12, (height).java_div(16)].max))
            GDSettingsDialog.center(graphics, @title, ((((x + (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + (height).java_div(15)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            regular = ::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_PLAIN, [10, (height).java_div(30)].max)
            graphics.setFont(regular)
            GDSettingsDialog.center(graphics, @subtitle, ((((x + (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + (height).java_div(7)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            i = 0
            while i < @cards.size()
                card = @cards.get(i)
                offset = ((((2 + 4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                left = ((((x + @bounds[offset]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                top = ((((y + @bounds[offset + 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                w = @bounds[offset + 2]
                h = @bounds[offset + 3]
                center = ((((left + (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box(graphics, left, top, w, h, (i == @focused ? 0xffffff : card.color()))
                GDSettingsDialog.box(graphics, ((((left + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((w - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((h - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (i == @focused ? 0x394575 : 0x283253))
                GDSettingsDialog.text(graphics, ((((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_s + "  " + (card.rarity).java_text, ((((left + 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + (h).java_div(10)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), card.color())
                GDSettingsDialog.center(graphics, card.badge, center, ((((top + (h).java_div(4)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, [11, [(w).java_div(10), (h).java_div(13)].min].max))
                GDSettingsDialog.center(graphics, card.title, center, ((((top + (((((h * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(5)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                graphics.setFont(regular)
                GDUpgradePicker.description(graphics, card.description, center, ((((top + (((((h * 11) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(20)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((w - 26) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                GDSettingsDialog.center(graphics, card.stat, center, ((((top + (((((h * 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(8)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                i += 1
            end
            button = ((((@bounds.length - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            GDSettingsDialog.box(graphics, ((((x + @bounds[button]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[button + 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @bounds[button + 2], @bounds[button + 3], (@rerolls > 0 ? 0x395d90 : 0x3e4353))
            GDSettingsDialog.center(graphics, (@rerollText).java_text + " (" + (@rerolls).to_s + ")", ((((x + (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @bounds[button + 1] + (@bounds[button + 3]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        ensure
            graphics.setFont(font)
            graphics.setColor(color)
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDUpgradePicker.new("", "", "", 0, 0, false, false, false))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDUpgradePicker.java_static_fields
            return GDUpgradePicker.const_get(name, false) if GDUpgradePicker.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDSettingsDialog, "org/allbinary/game/canvas/GDSettingsDialog" unless const_defined?(:GDSettingsDialog, false)

begin
    GDUpgradePicker.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

