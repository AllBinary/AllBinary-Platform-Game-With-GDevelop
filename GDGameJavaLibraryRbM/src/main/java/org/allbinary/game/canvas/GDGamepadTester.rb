# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Passive GamepadTester row. Only the local input adapter updates controller state. 
class GDGamepadTester
    attr_accessor :state, :controls, :sceneWidth, :sceneHeight, :width, :height, :player
    class Control
        attr_accessor :name, :frame, :button, :x, :y, :image

        def jfields_org_allbinary_game_canvas_GDGamepadTester_Control
            @name = nil unless instance_variable_defined?(:@name)
            @frame = nil unless instance_variable_defined?(:@frame)
            @button = nil unless instance_variable_defined?(:@button)
            @x = 0 unless instance_variable_defined?(:@x)
            @y = 0 unless instance_variable_defined?(:@y)
            @image = nil unless instance_variable_defined?(:@image)
        end
        

        def initialize(state, spec)
            jfields_org_allbinary_game_canvas_GDGamepadTester_Control
            @name = spec[0]
            @frame = spec[1]
            @image = state.worldImage(spec[2])[0]
            @x = (JavaSemanticsText.parse_float(spec[3])).java_d2i
            @y = (JavaSemanticsText.parse_float(spec[4])).java_d2i
            if @name.end_with?("_Button")
                @button = @name[0...((((@name.length - 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            elsif ("LeftTrigger" == @name)
                @button = "LT"
            elsif ("RightTrigger" == @name)
                @button = "RT"
            else
                @button = @name
            end
        end
    end

    def jfields_org_allbinary_game_canvas_GDGamepadTester
        @state = nil unless instance_variable_defined?(:@state)
        @controls = ::Java::Util::ArrayList.new()
        @sceneWidth = 0 unless instance_variable_defined?(:@sceneWidth)
        @sceneHeight = 0 unless instance_variable_defined?(:@sceneHeight)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @player = 0 unless instance_variable_defined?(:@player)
    end
    

    def initialize(state, player, specs, width, height, sceneWidth, sceneHeight)
        jfields_org_allbinary_game_canvas_GDGamepadTester
        @state = state
        @player = player
        @width = width
        @height = height
        @sceneWidth = sceneWidth
        @sceneHeight = sceneHeight
        jfaN67159 = specs
        jfiN67159 = 0
        while jfiN67159 < jfaN67159.length
            spec = jfaN67159[jfiN67159]
            jfiN67159 += 1
            if spec.length == 5 && !(spec[2].isEmpty())
                @controls.add(Control.new(state, spec))
            end
        end
    end
    

    def connected()
        return !(@state.gamepadType(@player).isEmpty())
    end
    

    def direction()
        if @state.buttonHeld(@player, "Right")
            return "Right"
        end
        if @state.buttonHeld(@player, "Left")
            return "Left"
        end
        if @state.buttonHeld(@player, "Down")
            return "Down"
        end
        if @state.buttonHeld(@player, "Up")
            return "Up"
        end
        return "Default"
    end
    

    def offset(right, vertical)
        return (TRAVEL * @state.axisValue(@player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal"))).java_round
    end
    

    def draw(graphics, control, left, top, scale, alpha, direction)
        scale = scale.to_f
        if ("Dpad" == control.name) && !((direction == control.frame))
            return
        end
        down = @state.buttonHeld(@player, control.button)
        x = control.x
        y = control.y
        w = CELL
        h = CELL
        if ("Cursor" == control.frame)
            right = ("RightStick" == control.name)
            w = MARKER
            h = MARKER
            x = ((((x + ((((((CELL - w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2) + self.offset(right, false)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y = ((((y + ((((((CELL - h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2) + self.offset(right, true)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        elsif ("Bar" == control.frame)
            if !(down)
                return
            end
            x = ((((x + 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y = ((((y + 90) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            w = 72
            h = 6
        end
        screenX = ((((left + ((((((x).to_f * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        screenY = ((((top + ((((((y).to_f * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        screenW = ((((((w).to_f * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        screenH = ((((((h).to_f * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if down && !(("Bar" == control.frame))
            graphics.setColor((0xfff7bd53 - 0x100000000))
            graphics.fillRect(screenX, screenY, screenW, screenH)
        end
        if alpha == 255 && screenW == control.image.getSource().getWidth() && screenH == control.image.getSource().getHeight()
            graphics.drawImage(control.image.getSource(), screenX, screenY, ::Javax::Microedition::Lcdui::Graphics::LEFT | ::Javax::Microedition::Lcdui::Graphics::TOP)
        else
            control.image.draw(graphics, screenX, screenY, 0, screenW, screenH, ((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | WHITE)
        end
    end
    

    def paint(graphics, layer, x, y)
        alpha = ((layer.gdObject.opacity).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        if alpha <= 0
            return
        end
        availableWidth = graphics.getClipWidth()
        availableHeight = graphics.getClipHeight()
        scale = (@sceneWidth > 0 && @sceneHeight > 0 && availableWidth > 0 && availableHeight > 0 ? (1.0).java_min(((availableWidth).to_f / (@sceneWidth).to_f).java_min((availableHeight).to_f / (@sceneHeight).to_f)) : 1)
        left = ((((((x).to_f * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top = ((((((y).to_f * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        oldColor = graphics.getColor()
        oldFont = graphics.getFont()
        begin
            online = self.connected()
            graphics.setColor((online ? (0xff404040 - 0x100000000) : (0xff292929 - 0x100000000)))
            graphics.fillRect(left, top, ((((((@width).to_f * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((((@height).to_f * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            direction = self.direction()
            (@controls).java_for_each do |control|
                self.draw(graphics, control, left, top, scale, alpha, direction)
            end
            center = ((((left + (((((65.0 * scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            graphics.setColor((online ? (0xffe4e4e4 - 0x100000000) : (0xff989898 - 0x100000000)))
            graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, [12, ((46.0 * scale)).java_d2i].max))
            graphics.drawString("P" + (@player).to_s, center, ((((top + ((53.0 * scale)).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ::Javax::Microedition::Lcdui::Graphics::HCENTER | ::Javax::Microedition::Lcdui::Graphics::TOP)
            graphics.setFont(::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_PLAIN, [9, ((16.0 * scale)).java_d2i].max))
            graphics.drawString((online ? "Connected" : "Disconnected"), center, ((((top + ((123.0 * scale)).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ::Javax::Microedition::Lcdui::Graphics::HCENTER | ::Javax::Microedition::Lcdui::Graphics::TOP)
        ensure
            graphics.setFont(oldFont)
            graphics.setColor(oldColor)
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:CELL, 100)
        const_set(:MARKER, 16)
        const_set(:TRAVEL, 34)
        const_set(:WHITE, 0xffffff)
        begin
            const_set(:NONE, Array.new(0, nil))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NONE, :CELL, :MARKER, :TRAVEL, :WHITE].include?(name)
            GDGamepadTester.java_static_fields
            return GDGamepadTester.const_get(name, false) if GDGamepadTester.const_defined?(name, false)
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
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

begin
    GDGamepadTester.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

