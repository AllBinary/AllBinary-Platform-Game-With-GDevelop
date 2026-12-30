# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Score and retry controls for the GameOverDialog extension. 
class GDGameOverDialog
    attr_accessor :header, :highScore, :retry, :maximum, :bounds, :ready, :scoreLabel, :challenge
    alias_method :retry_, :retry
    alias_method :retry_=, :retry=

    def jfields_org_allbinary_game_canvas_GDGameOverDialog
        @header = nil unless instance_variable_defined?(:@header)
        @highScore = nil unless instance_variable_defined?(:@highScore)
        @retry = nil unless instance_variable_defined?(:@retry)
        @maximum = 0 unless instance_variable_defined?(:@maximum)
        @bounds = nil unless instance_variable_defined?(:@bounds)
        @ready = false unless instance_variable_defined?(:@ready)
        @scoreLabel = ""
        @challenge = ""
    end
    

    def initialize(header, highScore, retry_, maximum, bounds)
        jfields_org_allbinary_game_canvas_GDGameOverDialog
        @header = header
        @highScore = highScore
        @retry = retry_
        @maximum = maximum
        @bounds = bounds
    end
    

    def reset()
        @ready = false
    end
    

    def setScore(score)
        @scoreLabel = "You got " + (score).to_s + " points!"
        @challenge = (score < @maximum ? "Can you get " + (@maximum).to_s + " points?" : @highScore)
        @ready = true
    end
    

    def retryClicked(state, layer)
        return @ready && layer.isVisible() && state.titleHit(layer, @bounds) == 0
    end
    

    def paint(graphics, x, y, width, height)
        if !(@ready) || width <= 0 || height <= 0 || @bounds[0] <= 0 || @bounds[1] <= 0
            return
        end
        font = graphics.getFont()
        color = graphics.getColor()
        begin
            center = ((((x + (width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b)
            graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, [12, (height).java_div(11)].max))
            GDSettingsDialog.center(graphics, @header, center, ((((y + (height).java_div(4)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_PLAIN, [10, (height).java_div(16)].max))
            GDSettingsDialog.center(graphics, @scoreLabel, center, ((((y + (((((height * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(5)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            GDSettingsDialog.center(graphics, @challenge, center, ((((y + (((((height * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(5)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            left = ((((x + (((((@bounds[2] * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(@bounds[0])) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top = ((((y + (((((@bounds[3] * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(@bounds[1])) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            w = (((((@bounds[4] * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(@bounds[0])
            h = (((((@bounds[5] * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(@bounds[1])
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2)
            GDSettingsDialog.center(graphics, @retry, ((((left + (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + (h).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        ensure
            graphics.setFont(font)
            graphics.setColor(color)
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDGameOverDialog.new("", "", "", 0, (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDGameOverDialog.java_static_fields
            return GDGameOverDialog.const_get(name, false) if GDGameOverDialog.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Font, "javax/microedition/lcdui/Font" unless const_defined?(:Font, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)
autoload :GDSettingsDialog, "org/allbinary/game/canvas/GDSettingsDialog" unless const_defined?(:GDSettingsDialog, false)

begin
    GDGameOverDialog.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

