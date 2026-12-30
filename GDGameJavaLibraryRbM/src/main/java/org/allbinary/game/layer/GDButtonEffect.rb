# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

# State transitions for built-in sprite button effects with a single idle frame. 
class GDButtonEffect
    attr_accessor :mode, :state, :target, :easing, :start, :duration, :from, :to, :value, :color, :fromColor, :toColor, :source, :output, :width, :height, :drawWidth, :drawHeight, :thickness, :edge, :outlined, :outline

    def jfields_org_allbinary_game_layer_GDButtonEffect
        @mode = ""
        @state = ""
        @target = ""
        @easing = ""
        @start = 0 unless instance_variable_defined?(:@start)
        @duration = 0 unless instance_variable_defined?(:@duration)
        @from = 0.0 unless instance_variable_defined?(:@from)
        @to = 0.0 unless instance_variable_defined?(:@to)
        @value = 0.0 unless instance_variable_defined?(:@value)
        @color = 0xffffff
        @fromColor = 0 unless instance_variable_defined?(:@fromColor)
        @toColor = 0 unless instance_variable_defined?(:@toColor)
        @source = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @output = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @drawWidth = 0 unless instance_variable_defined?(:@drawWidth)
        @drawHeight = 0 unless instance_variable_defined?(:@drawHeight)
        @thickness = 0 unless instance_variable_defined?(:@thickness)
        @edge = 0 unless instance_variable_defined?(:@edge)
        @outlined = false unless instance_variable_defined?(:@outlined)
        @outline = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
    end

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_game_layer_GDButtonEffect_0(*args)
        when 4 then jnew_org_allbinary_game_layer_GDButtonEffect_4(*args)
        else raise ArgumentError, "No constructor of GDButtonEffect takes #{args.length} arguments"
        end
    end
    

    def jnew_org_allbinary_game_layer_GDButtonEffect_0()
        jfields_org_allbinary_game_layer_GDButtonEffect
    end
    

    def jnew_org_allbinary_game_layer_GDButtonEffect_4(mode, asset, thickness, outline)
        jfields_org_allbinary_game_layer_GDButtonEffect
        @mode = mode
        @thickness = thickness
        if !(outline.isEmpty())
            @edge = GDRichText.rgb(outline)
        end
        if mode.end_with?("ButtonAnimationName") || mode.end_with?("ButtonAngleTween")
            return
        end
        image = GDWorldImage.load(asset)
        @width = image.getWidth()
        @height = image.getHeight()
        @source = (Array.new(((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        image.getRGB(@source, 0, @width, 0, 0, @width, @height)
    end
    

    def target()
        return @target
    end
    

    def value()
        return @value
    end
    

    def color()
        return @color
    end
    

    def ease(t)
        t = t.to_f
        if ("easeOutQuad" == @easing)
            return t * (2.0 - t)
        end
        if ("easeInOutQuad" == @easing)
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t))
        end
        if ("easeOutBounce" == @easing)
            if t < 1.0 / 2.75
                return 7.5625 * t * t
            end
            shift = (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625))
            bump = t - shift / 2.75
            return 7.5625 * bump * bump + ((shift == 1.5 ? 0.75 : (shift == 2.25 ? 0.9375 : 0.984375)))
        end
        return t
    end
    

    # throws Exception
    def update(layer, next_, requested, now, easing, millis)
        changed = !((next_ == @state))
        if changed
            @duration = (@state.empty? ? 0 : millis)
            @state = next_
            @start = now
            @easing = easing
            @target = requested
            if @mode.end_with?("ButtonAnimationName")
                if !(requested.empty?) && layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested))
                    layer.resetAnimation()
                end
                return
            end
            if @mode.end_with?("ButtonColorTintTween")
                @fromColor = @color
                @toColor = GDRichText.rgb(requested)
            elsif !(@mode.end_with?("ButtonObjectEffects"))
                @from = @value
                @to = JavaSemanticsText.parse_float(requested)
            end
        elsif @duration == 0
            return
        end
        elapsed = [0, ((jw = (now - @start)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)].max
        if elapsed >= @duration
            @duration = 0
        end
        progress = (@duration == 0 ? 1 : self.ease((elapsed).to_f / (@duration).to_f))
        @value = @from + (@to - @from) * progress
        if @mode.end_with?("ButtonAngleTween")
            layer.gdObject.setAngle(((((@value).java_round).to_i + 32768) % 65536 - 32768), layer)
            return
        end
        if @mode.end_with?("ButtonScaleTween")
            layer.gdObject.scaleX = @value
            layer.gdObject.scaleY = @value
        end
        if @mode.end_with?("ButtonColorTintTween")
            @color = 0
            shift = 0
            while shift <= 16
                a = (((((@fromColor) & 0xFFFFFFFF) >> ((shift) & 31)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) & 255
                b = (((((@toColor) & 0xFFFFFFFF) >> ((shift) & 31)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) & 255
                @color |= ((((((((((a).to_f + ((((((b - a) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * progress).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) << ((shift) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
                shift = ((((shift + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        self.rasterize(layer)
    end
    

    def rasterize(layer)
        if @source.length == 0
            return
        end
        scale = @mode.end_with?("ButtonScaleTween")
        @drawWidth = (1).java_max((scale ? ((((((@width).to_f * @value).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : layer.gdObject.width))
        @drawHeight = (1).java_max((scale ? ((((((@height).to_f * @value).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : layer.gdObject.height))
        count = ((((@drawWidth * @drawHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if @output.length < count
            @output = (Array.new(count, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        end
        grey = ("BlackAndWhite" == @target)
        brightness = (@mode.end_with?("ButtonObjectEffectTween") ? @value : 1)
        red = (((@color) >> ((16) & 31) & 255)).to_f * brightness / 255.0
        green = (((@color) >> ((8) & 31) & 255)).to_f * brightness / 255.0
        blue = ((@color & 255)).to_f * brightness / 255.0
        y = 0
        while y < @drawHeight
            row = ((((((((((y * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(@drawHeight)) * @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            x = 0
            while x < @drawWidth
                px = @source[row + (((((x * @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv(@drawWidth)]
                r = [255, (((((px) >> ((16) & 31) & 255)).to_f * red)).java_d2i].min
                g = [255, (((((px) >> ((8) & 31) & 255)).to_f * green)).java_d2i].min
                b = [255, ((((px & 255)).to_f * blue)).java_d2i].min
                rgb = (grey ? (((((((((((r * 299 + g * 587 + b * 114) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(1000)) * 0x010101) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : ((((r) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | ((((g) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | b)
                @output[y * @drawWidth + x] = (px & (0xff000000 - 0x100000000)) | rgb
                x += 1
            end
            y += 1
        end
        @outlined = ("Outline" == @target)
        if @outlined
            if @outline.length != count
                @outline = (Array.new(count, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            end
            i = 0
            while i < count
                @outline[i] = (@output[i] & (0xff000000 - 0x100000000)) | @edge
                i += 1
            end
        end
    end
    

    def paint(graphics, x, y)
        if @output.length == 0
            return false
        end
        if @outlined
            step = 0
            while step < 16
                dx = ((((((@thickness).to_f * Math.cos((step * Math::PI).java_div(8))).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                dy = ((((((@thickness).to_f * Math.sin((step * Math::PI).java_div(8))).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                graphics.drawRGB(@outline, 0, @drawWidth, ((((x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @drawWidth, @drawHeight, true)
                step += 1
            end
        end
        graphics.drawRGB(@output, 0, @drawWidth, x, y, @drawWidth, @drawHeight, true)
        return true
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDButtonEffect.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDButtonEffect.java_static_fields
            return GDButtonEffect.const_get(name, false) if GDButtonEffect.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)
autoload :GDRichText, "org/allbinary/game/layer/GDRichText" unless const_defined?(:GDRichText, false)
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)

begin
    GDButtonEffect.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

