# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# CharacterSelector carousel. The selected item is distinct from the currently focused card. 
class GDCharacterSelector
    attr_accessor :cards, :labels, :bounds, :animations, :focused, :selected, :lockedChoice, :selectedFrame, :lockedFrame, :inputFrame
    class Card
        attr_accessor :id, :name, :description, :animation, :stats, :images, :locked, :price

        def jfields_org_allbinary_game_canvas_GDCharacterSelector_Card
            @id = nil unless instance_variable_defined?(:@id)
            @name = nil unless instance_variable_defined?(:@name)
            @description = nil unless instance_variable_defined?(:@description)
            @animation = nil unless instance_variable_defined?(:@animation)
            @stats = (Array.new(3, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            @images = Array.new(0, nil)
            @locked = false unless instance_variable_defined?(:@locked)
            @price = 0 unless instance_variable_defined?(:@price)
        end
        

        def initialize(id, name, description, animation)
            jfields_org_allbinary_game_canvas_GDCharacterSelector_Card
            @id = id
            @name = name
            @description = description
            @animation = animation
        end
    end

    def jfields_org_allbinary_game_canvas_GDCharacterSelector
        @cards = ::Java::Util::ArrayList.new()
        @labels = nil unless instance_variable_defined?(:@labels)
        @bounds = nil unless instance_variable_defined?(:@bounds)
        @animations = nil unless instance_variable_defined?(:@animations)
        @focused = 0 unless instance_variable_defined?(:@focused)
        @selected = ""
        @lockedChoice = ""
        @selectedFrame = -1
        @lockedFrame = -1
        @inputFrame = -1
    end
    

    def initialize(labels, bounds, animations)
        jfields_org_allbinary_game_canvas_GDCharacterSelector
        @labels = labels
        @bounds = bounds
        @animations = animations
    end
    

    def reset()
        @cards.clear()
        @focused = 0
        @selected = ""
        @lockedChoice = ""
        @selectedFrame = -1
        @lockedFrame = -1
        @inputFrame = -1
    end
    

    def find(id)
        index = 0
        while index < @cards.size()
            if (id == @cards.get(index).id)
                return index
            end
            index += 1
        end
        return -1
    end
    

    # throws Exception
    def add(state, card)
        jfaN67365 = @animations
        jfiN67365 = 0
        while jfiN67365 < jfaN67365.length
            frames = jfaN67365[jfiN67365]
            jfiN67365 += 1
            if frames.length > 1 && frames[0].equals(card.animation)
                card.images = Array.new(((((frames.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
                i = 1
                while i < frames.length
                    card.images[i - 1] = state.worldImage(frames[i])[0]
                    i += 1
                end
                break
            end
        end
        index = self.find(card.id)
        if index < 0
            @cards.add(card)
        else
            @cards.set(index, card)
        end
    end
    

    def confirm(card, frame)
        if card.locked
            @lockedChoice = card.id
            @lockedFrame = frame
        else
            @selected = card.id
            @selectedFrame = frame
        end
    end
    

    def input(state, layer)
        frame = state.frameIndex()
        if @inputFrame == frame || @cards.isEmpty() || !(layer.isVisible())
            return
        end
        @inputFrame = frame
        hit = state.titleHit(layer, @bounds)
        if hit == 0 || state.justPressed("Left") || state.justPressed("a")
            @focused = ((((((@focused + @cards.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(@cards.size())
        elsif hit == 1 || state.justPressed("Right") || state.justPressed("d")
            @focused = ((((((@focused + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(@cards.size())
        end
        if hit == 2 || state.justPressed("Return") || state.justPressed("Space") || state.justPressed("NumpadReturn")
            self.confirm(@cards.get(@focused), frame)
        end
    end
    

    # throws Exception
    def process(data, layer, operation)
        frame = data.state.frameIndex()
        if ("WasItemSelected" == operation) || ("WasLockedItemChosen" == operation)
            self.input(data.state, layer)
            return (("WasItemSelected" == operation) ? @selectedFrame == frame : @lockedFrame == frame)
        end
        id = data.text(data.p(1))
        if ("AddItem" == operation)
            self.add(data.state, Card.new(id, data.text(data.p(2)), data.text(data.p(3)), data.text(data.p(4))))
            return true
        end
        index = self.find(id)
        if index < 0
            return false
        end
        card = @cards.get(index)
        case operation
        when "SetItemStats"
                i = 0
                while i < card.stats.length
                    card.stats[i] = [0, [100, (((data.n(((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_round).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })].min].max
                    i += 1
                end
                
        when "LockItem"
                card.locked = "yes".casecmp?(data.p(2)) || "true".casecmp?(data.p(2))
                card.price = ((data.n(3)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
                
        when "SelectItem"
                @selected = id
                @focused = index
                
        when "FocusItem"
                @focused = index
                
        when "ChooseItem"
                self.confirm(card, frame)
                
        when "IsItemLocked"
                return card.locked
        else
                return false
        end
        return true
    end
    

    def selected()
        return @selected
    end
    

    def lockedChoice()
        return @lockedChoice
    end
    

    def focused()
        return (@cards.isEmpty() ? "" : @cards.get(@focused).id)
    end
    

    def self.button(g, bounds, index, x, y, label)
        start = ((((2 + index * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        left = ((((x + bounds[start]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top = ((((y + bounds[start + 1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        width = bounds[start + 2]
        height = bounds[start + 3]
        GDSettingsDialog.box(g, left, top, width, height, 0x3967a0)
        GDSettingsDialog.center(g, label, ((((left + (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + (height).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    

    def paint(g, x, y)
        if @cards.isEmpty()
            return
        end
        original = g.getFont()
        color = g.getColor()
        begin
            center = ((((x + (@bounds[0]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            GDSettingsDialog.box(g, x, y, @bounds[0], @bounds[1], 0x14263e)
            g.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 32))
            GDSettingsDialog.center(g, @labels[0], center, ((((y + 66) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            delta = -1
            while delta <= 1
                if (delta).abs >= @cards.size()
                    delta = ((((delta + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                end
                card = @cards.get(Math.floorMod(((((@focused + delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @cards.size()))
                mid = ((((center + delta * 258) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                top = ((((y + 128 + 28 * (delta).abs) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                width = (delta == 0 ? 268 : 190)
                height = (delta == 0 ? 362 : 304)
                GDSettingsDialog.box(g, ((((mid - (width).java_div(2) - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((width + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((height + 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (delta == 0 ? 0xe9c064 : 0x344869))
                GDSettingsDialog.box(g, ((((mid - (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), top, width, height, 0x223957)
                if card.images.length > 0
                    image = card.images[(((((((::Time.now.to_f * 1000).to_i).java_div(120))).java_rem(card.images.length))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })]
                    size = (delta == 0 ? 128 : 92)
                    imageWidth = image.getSource().getWidth()
                    imageHeight = image.getSource().getHeight()
                    largest = [1, [imageWidth, imageHeight].max].max
                    w = (((((imageWidth * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(largest)
                    h = (((((imageHeight * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(largest)
                    image.draw(g, ((((mid - (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + 20 + ((((((size - h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, w, h)
                end
                g.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 21))
                GDSettingsDialog.center(g, card.name, mid, ((((top + height - 176) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                g.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_PLAIN, 15))
                GDSettingsDialog.center(g, card.description, mid, ((((top + height - 148) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                i = 0
                while i < card.stats.length
                    row = ((((top + height - 112 + 27 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    start = ((((mid - (width).java_div(2) + 82) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    GDSettingsDialog.center(g, @labels[i + 1], ((((mid - (width).java_div(2) + 44) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), row)
                    GDSettingsDialog.box(g, start, ((((row - 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((width - 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 10, 0x14263e)
                    GDSettingsDialog.box(g, start, ((((row - 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((((width - 100) * card.stats[i]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(100), 10, 0x50d6bc)
                    i += 1
                end
                if card.locked || (@selected == card.id)
                    GDSettingsDialog.center(g, (card.locked ? (@labels[6]).java_text + " " + (card.price).to_s : @labels[5]), mid, ((((top + height - 24) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                end
                delta = ((((delta + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            g.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, 23))
            GDCharacterSelector.button(g, @bounds, 0, x, y, "<")
            GDCharacterSelector.button(g, @bounds, 1, x, y, ">")
            GDCharacterSelector.button(g, @bounds, 2, x, y, (@cards.get(@focused).locked ? @labels[6] : @labels[4]))
        ensure
            g.setFont(original)
            g.setColor(color)
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDCharacterSelector.new(Array.new(0, nil), (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }, Array.new(0, nil)))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDCharacterSelector.java_static_fields
            return GDCharacterSelector.const_get(name, false) if GDCharacterSelector.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false); end; end; end; end
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDSettingsDialog, "org/allbinary/game/canvas/GDSettingsDialog" unless const_defined?(:GDSettingsDialog, false)
require "java/lang/System"

begin
    GDCharacterSelector.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

