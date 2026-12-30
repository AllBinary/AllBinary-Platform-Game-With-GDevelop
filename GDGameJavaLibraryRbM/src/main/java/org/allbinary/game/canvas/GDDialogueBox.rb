# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Local queued dialogue and choices. The event sheet owns the results of each choice. 
class GDDialogueBox
    attr_accessor :lines, :ids, :labels, :starts, :ends, :initialSpeed, :openOnAdd, :anywhere, :initialPause, :escape, :initialPortrait, :closeAtEnd, :controls, :widthMode, :spacing, :style, :bounds, :current, :focused, :speed, :revealed, :priorScale, :open, :pause, :portrait, :pendingClose, :layoutDirty, :picked, :inputFrame, :openedFrame, :pickedFrame, :advancedFrame, :typedFrame, :finishedFrame
    class Line
        attr_accessor :speaker, :body, :portrait

        def jfields_org_allbinary_game_canvas_GDDialogueBox_Line
            @speaker = nil unless instance_variable_defined?(:@speaker)
            @body = nil unless instance_variable_defined?(:@body)
            @portrait = nil unless instance_variable_defined?(:@portrait)
        end
        

        def initialize(speaker, body, portrait)
            jfields_org_allbinary_game_canvas_GDDialogueBox_Line
            @speaker = speaker
            @body = body
            @portrait = portrait
        end
    end

    def jfields_org_allbinary_game_canvas_GDDialogueBox
        @lines = ::Java::Util::ArrayList.new()
        @ids = ::Java::Util::ArrayList.new()
        @labels = ::Java::Util::ArrayList.new()
        @starts = ::Java::Util::ArrayList.new()
        @ends = ::Java::Util::ArrayList.new()
        @initialSpeed = 0.0 unless instance_variable_defined?(:@initialSpeed)
        @openOnAdd = false unless instance_variable_defined?(:@openOnAdd)
        @anywhere = false unless instance_variable_defined?(:@anywhere)
        @initialPause = false unless instance_variable_defined?(:@initialPause)
        @escape = false unless instance_variable_defined?(:@escape)
        @initialPortrait = false unless instance_variable_defined?(:@initialPortrait)
        @closeAtEnd = false unless instance_variable_defined?(:@closeAtEnd)
        @controls = false unless instance_variable_defined?(:@controls)
        @widthMode = nil unless instance_variable_defined?(:@widthMode)
        @spacing = 0 unless instance_variable_defined?(:@spacing)
        @style = nil unless instance_variable_defined?(:@style)
        @bounds = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @current = 0 unless instance_variable_defined?(:@current)
        @focused = 0 unless instance_variable_defined?(:@focused)
        @speed = 0.0 unless instance_variable_defined?(:@speed)
        @revealed = 0.0 unless instance_variable_defined?(:@revealed)
        @priorScale = 1.0
        @open = false unless instance_variable_defined?(:@open)
        @pause = false unless instance_variable_defined?(:@pause)
        @portrait = false unless instance_variable_defined?(:@portrait)
        @pendingClose = false unless instance_variable_defined?(:@pendingClose)
        @layoutDirty = false unless instance_variable_defined?(:@layoutDirty)
        @picked = ""
        @inputFrame = -1
        @openedFrame = -1
        @pickedFrame = -1
        @advancedFrame = -1
        @typedFrame = -1
        @finishedFrame = -1
    end
    

    def initialize(speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style)
        speed = speed.to_f
        jfields_org_allbinary_game_canvas_GDDialogueBox
        @initialSpeed = speed
        @openOnAdd = openOnAdd
        @anywhere = anywhere
        @initialPause = pause
        @escape = escape
        @initialPortrait = portrait
        @closeAtEnd = closeAtEnd
        @controls = controls
        @widthMode = widthMode
        @spacing = spacing
        @style = style
        self.reset()
    end
    

    def reset()
        self.clear()
        @open = false
        @pause = @initialPause
        @portrait = @initialPortrait
        @speed = @initialSpeed
        @inputFrame = -1
        @openedFrame = -1
        @pickedFrame = -1
        @finishedFrame = -1
        @advancedFrame = -1
        @typedFrame = -1
        @picked = ""
    end
    

    def clear()
        @lines.clear()
        @ids.clear()
        @labels.clear()
        @current = 0
        @focused = 0
        @revealed = 0.0
        @layoutDirty = true
        @bounds = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
    end
    

    def setPause(state, pause)
        if @open && @pause != pause
            if pause
                @priorScale = state.timeScale
                state.timeScale = 0
            else
                state.timeScale = @priorScale
            end
        end
        @pause = pause
    end
    

    def setPortrait(portrait)
        @portrait = portrait
        @layoutDirty = true
    end
    

    def setSpeed(speed)
        speed = speed.to_f
        @speed = speed
        if speed <= 0.0
            self.skip()
        end
    end
    

    def open_j1(state)
        if !(@open) && @pause
            @priorScale = state.timeScale
            state.timeScale = 0
        end
        @open = true
        @openedFrame = state.frameIndex()
        @inputFrame = @openedFrame
        @pendingClose = false
        @current = 0
        self.loadLine()
    end
    java_overload_classes(:open_j1) { [GDInstructionState] }

    def open(*java_overload_args)
        return open_j1(*java_overload_args) if java_overload_args.length == 1
        return @open if java_overload_args.empty?
        raise ArgumentError, "No method open takes #{java_overload_args.length} arguments"
    end
    

    def close(state)
        if @open && @pause
            state.timeScale = @priorScale
        end
        @open = false
        @pendingClose = false
    end
    

    def addLine(state, speaker, body, portrait, replace)
        if replace
            self.clear()
        end
        @lines.add(Line.new(speaker, body, portrait))
        @pendingClose = false
        if !(@open) && (@openOnAdd || replace)
            self.open(state)
        elsif @lines.size() == 1
            self.loadLine()
        end
    end
    

    def addChoice(id, label)
        @ids.add(id)
        @labels.add(label)
        @layoutDirty = true
    end
    

    def loadLine()
        @focused = 0
        @revealed = 0.0
        @layoutDirty = true
        if @speed <= 0.0
            self.skip()
        end
    end
    

    def skip()
        if @current < @lines.size()
            @revealed = (@lines.get(@current).body.length()).to_f
        end
    end
    

    def typing()
        return @open && @current < @lines.size() && @revealed < (@lines.get(@current).body.length()).to_f
    end
    

    def waiting()
        return @open && !(self.typing()) && ((((@current + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) == @lines.size() && !(@ids.isEmpty())
    end
    

    def isOpen()
        return @open
    end
    

    def finished(frame)
        return @finishedFrame == frame
    end
    

    def advanced(frame)
        return @advancedFrame == frame
    end
    

    def typed(frame)
        return @typedFrame == frame
    end
    

    def chose(frame)
        return @pickedFrame == frame
    end
    

    def picked_j1(frame)
        return (self.chose(frame) ? @picked : "")
    end

    def picked(*java_overload_args)
        return picked_j1(*java_overload_args) if java_overload_args.length == 1
        return @picked if java_overload_args.empty?
        raise ArgumentError, "No method picked takes #{java_overload_args.length} arguments"
    end
    

    def focusedChoice()
        return (self.waiting() ? @ids.get(@focused) : "")
    end
    

    def speaker()
        return (@lines.isEmpty() ? "" : @lines.get(@current).speaker)
    end
    

    def portrait()
        return (@lines.isEmpty() ? "" : @lines.get(@current).portrait)
    end
    

    def lineIndex()
        return @current
    end
    

    def lineCount()
        return @lines.size()
    end
    

    def advance(state)
        if !(@open) || @lines.isEmpty()
            return
        end
        if self.typing()
            self.skip()
        elsif self.waiting()
            @picked = @ids.get(@focused)
            @pickedFrame = state.frameIndex()
            self.clear()
            @pendingClose = @closeAtEnd
        elsif ((((@current + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < @lines.size()
            @current = ((((@current + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @advancedFrame = state.frameIndex()
            self.loadLine()
        else
            @finishedFrame = state.frameIndex()
            self.clear()
            if @closeAtEnd
                self.close(state)
            end
        end
    end
    

    def input(state, layer)
        frame = state.frameIndex()
        if !(@open) || @inputFrame == frame
            return
        end
        @inputFrame = frame
        if @pendingClose
            self.close(state)
            return
        end
        if self.typing()
            before = (@revealed).java_d2i
            @revealed = (@lines.get(@current).body.length()).java_min(@revealed + @speed * state.dialogueDelta)
            if (@revealed).java_d2i > before
                @typedFrame = frame
            end
        end
        if !(@controls) || !(layer.isVisible()) || !(state.layerVisible(layer.gdObject.gdLayerName)) || ((jw = (frame - @openedFrame)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) < 2
            return
        end
        if @escape && state.justPressed("Escape")
            self.close(state)
            return
        end
        if self.waiting()
            if @bounds.length != ((((2 + 4 * @ids.size()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                self.choiceBounds(layer.getYP(), (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) })
            end
            hit = state.titleHit(layer, @bounds)
            if hit >= 0
                @focused = hit
                self.advance(state)
                return
            end
            if state.justPressed("Up") || state.justPressed("w")
                @focused = ((((((@focused + @ids.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(@ids.size())
            elsif state.justPressed("Down") || state.justPressed("s")
                @focused = ((((((@focused + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(@ids.size())
            end
        elsif (@anywhere ? state.hasDialogueClick() : state.clicked(layer))
            self.advance(state)
            return
        end
        if state.justPressed("Space") || state.justPressed("Return")
            self.advance(state)
        end
    end
    

    def choiceBounds(originY, measured)
        width = @style[WIDTH]
        height = @style[HEIGHT]
        margin = @style[SIDE_MARGIN]
        h = @style[BUTTON_HEIGHT]
        stack = ((((@ids.size() * (h + @spacing) - @spacing) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        gap = @style[GAP]
        top = (originY >= ((((stack + gap + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) ? ((((((((-stack) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : ((((height + gap) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        shape = (Array.new(((((2 + 4 * @ids.size()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        shape[0] = width
        shape[1] = height
        widest = 0
        jfaN74443 = measured
        jfiN74443 = 0
        while jfiN74443 < jfaN74443.length
            label = jfaN74443[jfiN74443]
            jfiN74443 += 1
            widest = [widest, label].max
        end
        i = 0
        while i < @ids.size()
            w = @style[BUTTON_WIDTH]
            if i < measured.length && @widthMode.start_with?("Fit to")
                text = ((@widthMode == "Fit to each label") ? measured[i] : widest)
                w = [((((width - 2 * margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), [@style[MINIMUM_WIDTH], ((((text + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max].min
            end
            start = ((((2 + i * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            shape[start] = ((((width - margin - w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            shape[start + 1] = ((((top + i * (h + @spacing)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            shape[start + 2] = w
            shape[start + 3] = h
            i += 1
        end
        @bounds = shape
    end
    

    def layoutBodyText(text, font, width)
        @starts.clear()
        @ends.clear()
        first = 0
        while first < text.length()
            end_ = first
            space = -1
            while end_ < text.length() && text.charAt(end_) != "\n"
                if end_ > first && font.stringWidth(text.substring(first, ((((end_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) > width
                    break
                end
                if text.charAt(end_) == " "
                    space = end_
                end
                end_ = ((((end_ + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if end_ < text.length() && text.charAt(end_) != "\n" && space > first
                end_ = space
            end
            @starts.add(first)
            @ends.add(end_)
            first = end_
            while first < text.length() && text.charAt(first) == " "
                first = ((((first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            if first < text.length() && text.charAt(first) == "\n"
                first = ((((first + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
    end
    

    def paint(graphics, x, y, width, height)
        if !(@open) || @lines.isEmpty() || width <= 0 || height <= 0
            return
        end
        line = @lines.get(@current)
        previous = graphics.getFont()
        color = graphics.getColor()
        sx = (width).to_f / (@style[WIDTH]).to_f
        sy = (height).to_f / (@style[HEIGHT]).to_f
        hasPortrait = @portrait && !(line.portrait.isEmpty()) && @style[FULL_LEFT] < @style[BODY_LEFT]
        left = (hasPortrait ? @style[BODY_LEFT] : @style[FULL_LEFT])
        textWidth = [1, ((((((((@style[BODY_WIDTH] + @style[BODY_LEFT] - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * sx)).java_d2i].max
        top = ((((y + (((@style[BODY_TOP]).to_f * sy)).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        accent = (@style[WIDTH] > 800 ? 0x296451 : 0x246181)
        begin
            normal = ::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_PLAIN, [10, (height).java_div(11)].max)
            bold = ::Javax::Microedition::Lcdui::Font.getFont(::Javax::Microedition::Lcdui::Font::FACE_SYSTEM, ::Javax::Microedition::Lcdui::Font::STYLE_BOLD, [10, (height).java_div(11)].max)
            if @layoutDirty
                self.layoutBodyText(line.body, normal, textWidth)
                widths = (Array.new(@labels.size(), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
                i = 0
                while i < widths.length
                    widths[i] = ((bold.stringWidth(@labels.get(i)) / sx).ceil).java_d2i
                    i += 1
                end
                self.choiceBounds((((y).to_f / sy)).java_d2i, widths)
                @layoutDirty = false
            end
            GDSettingsDialog.box(graphics, x, ((((y + (height).java_div(8)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, (((((height * 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(8), accent)
            GDSettingsDialog.box(graphics, ((((x + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + (height).java_div(8) + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((width - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((((((height * 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(8) - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0x162338)
            graphics.setFont(bold)
            if !(line.speaker.isEmpty())
                plate = ((((((width * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(5)).java_min(((width).java_div(4)).java_max(bold.stringWidth(line.speaker) + 40))
                GDSettingsDialog.box(graphics, ((((x + (width).java_div(16)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), y, plate, (height).java_div(4), accent)
                GDSettingsDialog.center(graphics, line.speaker, ((((x + (width).java_div(16) + (plate).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + (height).java_div(8)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            end
            if hasPortrait
                inset = ((((x + (((@style[FULL_LEFT]).to_f * sx)).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                size = ((((((((((((left - @style[FULL_LEFT]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * sx)).java_d2i - 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                GDSettingsDialog.box(graphics, inset, top, size, size, accent)
                GDSettingsDialog.center(graphics, line.portrait, ((((inset + (size).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + (size).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            end
            graphics.setFont(normal)
            i = 0
            while i < @starts.size()
                start = @starts.get(i)
                end_ = (@ends.get(i)).java_min((@revealed).java_d2i)
                if end_ <= start
                    i += 1; next
                end
                GDSettingsDialog.text(graphics, line.body.substring(start, end_), ((((x + (((left).to_f * sx)).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), top + i * normal.getHeight() + (normal.getHeight()).java_div(2), 0xffffff)
                i += 1
            end
            if self.waiting()
                graphics.setFont(bold)
                i = 0
                while i < @ids.size()
                    start = ((((2 + 4 * i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    bx = ((((x + (((@bounds[start]).to_f * sx)).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    by = ((((y + (((@bounds[start + 1]).to_f * sy)).java_d2i) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    w = (((@bounds[start + 2]).to_f * sx)).java_d2i
                    h = (((@bounds[start + 3]).to_f * sy)).java_d2i
                    GDSettingsDialog.box(graphics, bx, by, w, h, (i == @focused ? 0x8c5b26 : accent))
                    GDSettingsDialog.center(graphics, @labels.get(i), ((((bx + (w).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((by + (h).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    i += 1
                end
            elsif !(self.typing())
                GDSettingsDialog.text(graphics, ">", ((((x + width - 46) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + height - 34) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0xffdc84)
            end
        ensure
            graphics.setFont(previous)
            graphics.setColor(color)
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:WIDTH, 0)
        const_set(:HEIGHT, 1)
        const_set(:BODY_LEFT, 2)
        const_set(:BODY_TOP, 3)
        const_set(:BODY_WIDTH, 4)
        const_set(:FULL_LEFT, 5)
        const_set(:BUTTON_WIDTH, 6)
        const_set(:BUTTON_HEIGHT, 7)
        const_set(:SIDE_MARGIN, 8)
        const_set(:MINIMUM_WIDTH, 9)
        const_set(:GAP, 10)
        begin
            const_set(:EMPTY, GDDialogueBox.new(0, false, false, false, false, false, false, false, "", 0, (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY, :WIDTH, :HEIGHT, :BODY_LEFT, :BODY_TOP, :BODY_WIDTH, :FULL_LEFT, :BUTTON_WIDTH, :BUTTON_HEIGHT, :SIDE_MARGIN, :MINIMUM_WIDTH, :GAP].include?(name)
            GDDialogueBox.java_static_fields
            return GDDialogueBox.const_get(name, false) if GDDialogueBox.const_defined?(name, false)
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
    GDDialogueBox.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

