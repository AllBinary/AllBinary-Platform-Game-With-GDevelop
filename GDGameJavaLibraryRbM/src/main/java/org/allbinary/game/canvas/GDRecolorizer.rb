# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
class GDRecolorizer
    attr_accessor :rules, :sources, :rendered
    class Hsl
        attr_accessor :hue, :saturation, :lightness

        def jfields_org_allbinary_game_canvas_GDRecolorizer_Hsl
            @hue = 0.0 unless instance_variable_defined?(:@hue)
            @saturation = 0.0 unless instance_variable_defined?(:@saturation)
            @lightness = 0.0 unless instance_variable_defined?(:@lightness)
        end
        

        def initialize(color)
            jfields_org_allbinary_game_canvas_GDRecolorizer_Hsl
            self.set(color)
        end
        

        def set(color)
            r = (((color) >> ((16) & 31) & 255)).to_f / 255.0
            g = (((color) >> ((8) & 31) & 255)).to_f / 255.0
            b = ((color & 255)).to_f / 255.0
            high = (r).java_max((g).java_max(b))
            low = (r).java_min((g).java_min(b))
            range = high - low
            @lightness = (high + low) / 2.0
            if range == 0.0
                @hue = 0.0
                @saturation = 0.0
            else
                @saturation = range / ((@lightness > 0.5 ? 2.0 - high - low : high + low))
                if high == r
                    @hue = (g - b) / range + (((g < b ? 6 : 0))).to_f
                elsif high == g
                    @hue = (b - r) / range + 2.0
                else
                    @hue = (r - g) / range + 4.0
                end
                @hue /= 6.0
            end
        end
    end
    class Rule
        attr_accessor :from, :to, :hueScope, :saturationScope, :lightnessScope

        def jfields_org_allbinary_game_canvas_GDRecolorizer_Rule
            @from = nil unless instance_variable_defined?(:@from)
            @to = nil unless instance_variable_defined?(:@to)
            @hueScope = 0.0 unless instance_variable_defined?(:@hueScope)
            @saturationScope = 0.0 unless instance_variable_defined?(:@saturationScope)
            @lightnessScope = 0.0 unless instance_variable_defined?(:@lightnessScope)
        end
        

        def initialize(from, to, hue, saturation, lightness)
            hue = hue.to_f
            saturation = saturation.to_f
            lightness = lightness.to_f
            jfields_org_allbinary_game_canvas_GDRecolorizer_Rule
            @from = Hsl.new(from)
            @to = Hsl.new(to)
            @hueScope = (0).java_max(hue / 360.0)
            @saturationScope = (0).java_max(saturation / 100.0)
            @lightnessScope = (0).java_max(lightness / 100.0)
        end
        

        def self.clamp(value)
            value = value.to_f
            return (0).java_max((1).java_min(value))
        end
        

        def self.wrap(value)
            value = value.to_f
            return value - (value).floor
        end
        

        def matches(pixel)
            difference = Rule.wrap(pixel.hue - @from.hue + 0.5) - 0.5
            return (@hueScope >= 0.5 || (difference).abs <= @hueScope) && (pixel.saturation - @from.saturation).abs <= @saturationScope && (pixel.lightness - @from.lightness).abs <= @lightnessScope
        end
        

        def rgb(pixel)
            hue = 360.0 * ((pixel.saturation == 0.0 ? @to.hue : Rule.wrap(pixel.hue - @from.hue + @to.hue)))
            saturation = (pixel.lightness > 0.999 ? @to.saturation : Rule.clamp(pixel.saturation + @to.saturation - @from.saturation))
            lightness = Rule.clamp(pixel.lightness + @to.lightness - @from.lightness)
            return GDInstructionOperands.channel(hue, saturation, lightness, 0) << 16 | GDInstructionOperands.channel(hue, saturation, lightness, 8) << 8 | GDInstructionOperands.channel(hue, saturation, lightness, 4)
        end
    end

    def jfields_org_allbinary_game_canvas_GDRecolorizer
        @rules = nil unless instance_variable_defined?(:@rules)
        @sources = nil unless instance_variable_defined?(:@sources)
        @rendered = ::Java::Util::HashMap.new()
    end

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_game_canvas_GDRecolorizer_0(*args)
        when 3 then jnew_org_allbinary_game_canvas_GDRecolorizer_3(*args)
        else raise ArgumentError, "No constructor of GDRecolorizer takes #{args.length} arguments"
        end
    end
    

    def jnew_org_allbinary_game_canvas_GDRecolorizer_0()
        jfields_org_allbinary_game_canvas_GDRecolorizer
        @rules = Array.new(0, nil)
        @sources = Array.new(0) { Array.new(0, nil) }
    end
    

    def jnew_org_allbinary_game_canvas_GDRecolorizer_3(previous, sources, rule)
        jfields_org_allbinary_game_canvas_GDRecolorizer
        @sources = sources
        @rules = Array.new(((((previous.rules.length + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
        ::Java::Lang::System.arraycopy(previous.rules, 0, @rules, 0, previous.rules.length)
        @rules[previous.rules.length] = rule
    end
    

    def self.apply(pixels, rules)
        pixel = Hsl.new(0)
        i = 0
        while i < pixels.length
            color = pixels[i]
            if (((color) & 0xFFFFFFFF) >> ((24) & 31)) == 0
                i += 1; next
            end
            pixel.set(color)
            j = ((((rules.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while j >= 0
                if rules[j].matches(pixel)
                    pixels[i] = (color & (0xff000000 - 0x100000000)) | rules[j].rgb(pixel)
                    break
                end
                j = ((((j - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            i += 1
        end
    end
    

    def frame(animation, frame)
        frames = @sources[[0, [animation, ((((@sources.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min].max]
        source = frames[Math.floorMod(frame, frames.length)]
        if !(@rendered.containsKey(source))
            image = source.getSource()
            width = image.getWidth()
            height = image.getHeight()
            pixels = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            image.getRGB(pixels, 0, width, 0, 0, width, height)
            GDRecolorizer.apply(pixels, @rules)
            mapped = ::Org::Allbinary::Game::Layer::GDWorldImage.new(image)
            mapped.setFrame(pixels)
            @rendered.put(source, mapped)
        end
        return @rendered.get(source)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDRecolorizer.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDRecolorizer.java_static_fields
            return GDRecolorizer.const_get(name, false) if GDRecolorizer.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false); end; end; end; end
autoload :GDInstructionOperands, "org/allbinary/game/canvas/GDInstructionOperands" unless const_defined?(:GDInstructionOperands, false)
require "java/lang/System"

begin
    GDRecolorizer.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

