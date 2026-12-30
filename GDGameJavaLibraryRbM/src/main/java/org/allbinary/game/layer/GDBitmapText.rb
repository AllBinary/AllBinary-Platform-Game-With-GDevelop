# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "java/lang/JavaString"

module ::Org; module Allbinary; module Game; module Layer

# Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
class GDBitmapText
    attr_accessor :glyphs, :lineHeight, :wrap, :atlasWidth, :scale, :atlas, :pixels, :mask, :width, :height, :tint, :text, :recolor, :outlined, :buttonThickness, :buttonColor, :buttonPixels

    def jfields_org_allbinary_game_layer_GDBitmapText
        @glyphs = ::Java::Util::HashMap.new()
        @lineHeight = 0 unless instance_variable_defined?(:@lineHeight)
        @wrap = 0 unless instance_variable_defined?(:@wrap)
        @atlasWidth = 0 unless instance_variable_defined?(:@atlasWidth)
        @scale = 0.0 unless instance_variable_defined?(:@scale)
        @atlas = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @pixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @mask = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @tint = 0 unless instance_variable_defined?(:@tint)
        @text = ""
        @recolor = true
        @outlined = ""
        @buttonThickness = 0 unless instance_variable_defined?(:@buttonThickness)
        @buttonColor = 0 unless instance_variable_defined?(:@buttonColor)
        @buttonPixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
    end

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_game_layer_GDBitmapText_0(*args)
        when 6 then jnew_org_allbinary_game_layer_GDBitmapText_6(*args)
        else raise ArgumentError, "No constructor of GDBitmapText takes #{args.length} arguments"
        end
    end
    

    def buttonOutline(thickness, color)
        if (self).equal?(GDBitmapText::EMPTY)
            return
        end
        edge = (thickness > 0 && !(color.empty?) ? GDRichText.rgb(color) : 0)
        if @buttonThickness == thickness && @buttonColor == edge
            return
        end
        @buttonThickness = thickness
        @buttonColor = edge
        @recolor = true
    end
    

    def jnew_org_allbinary_game_layer_GDBitmapText_0()
        jfields_org_allbinary_game_layer_GDBitmapText
    end
    

    def jnew_org_allbinary_game_layer_GDBitmapText_6(asset, metrics, scale, wrap, tint, initial)
        scale = scale.to_f
        jfields_org_allbinary_game_layer_GDBitmapText
        image = GDWorldImage.load(asset)
        @atlasWidth = image.getWidth()
        @atlas = (Array.new(@atlasWidth * image.getHeight(), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        image.getRGB(@atlas, 0, @atlasWidth, 0, 0, @atlasWidth, image.getHeight())
        @scale = scale
        @wrap = wrap
        @tint = tint
        fields = metrics.java_split(",")
        @lineHeight = JavaSemanticsText.parse_int(fields[0], 10, 32)
        i = 1
        while ((((i + 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < fields.length
            glyph = (Array.new(7, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            k = 0
            while k < 7
                glyph[k] = JavaSemanticsText.parse_int(fields[i + k + 1], 10, 32)
                k += 1
            end
            @glyphs.put(JavaSemanticsText.parse_int(fields[i], 10, 32), glyph)
            i = ((((i + 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        value = ::Java::Lang::StringBuilder.new()
        if !(initial.empty?)
            (initial.java_split(",")).java_for_each do |code|
                value.append((((JavaSemanticsText.parse_int(code, 10, 32)) & 0xFFFF).chr(::Encoding::UTF_8)))
            end
        end
        self.setText(value.to_s)
    end
    

    def text()
        return @text
    end
    

    def tint()
        return @tint
    end
    

    def width()
        return @width
    end
    

    def height()
        return @height
    end
    

    def setTint(color)
        if !(self).equal?(GDBitmapText::EMPTY) && @tint != color
            @tint = color
            @recolor = true
        end
    end
    

    def wordWidth(start)
        length = 0
        i = start
        while i < @text.length && !((@text[i]).match?(/\s/))
            glyph = @glyphs.get((@text[i]).ord)
            if !(glyph).equal?(nil)
                length = ((((length + glyph[6]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            i = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return length
    end
    

    def colorGlyphs(symbols, rgb)
        @outlined = ((rgb & 0xffffff) == 0xffffff ? symbols : "")
        i = 0
        while i < symbols.length
            glyph = @glyphs.get((symbols[i]).ord)
            if (glyph).equal?(nil)
                i += 1; next
            end
            y = 0
            while y < glyph[3]
                start = (((((glyph[1] + y) * @atlasWidth + glyph[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                x = 0
                while x < glyph[2]
                    @atlas[start + x] = (@atlas[start + x] & (0xff000000 - 0x100000000)) | (rgb & 0xffffff)
                    x += 1
                end
                y += 1
            end
            i += 1
        end
    end
    

    def setText(value)
        if (self).equal?(GDBitmapText::EMPTY) || (@text == value)
            return
        end
        @text = value
        maxWidth = 0
        pass = 0
        while pass < 2
            x = 0
            y = 0
            i = 0
            while i < value.length()
                letter = value.charAt(i)
                if letter == "\n"
                    x = 0
                    y = ((((y + @lineHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    i += 1; next
                end
                glyph = @glyphs.get((letter).ord)
                if (glyph).equal?(nil)
                    i += 1; next
                end
                if @wrap > 0 && x > 0 && i > 0 && (value.charAt(((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).match?(/\s/) && ((((((x + self.wordWidth(i)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * @scale > (@wrap).to_f
                    x = 0
                    y = ((((y + @lineHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                if pass == 1
                    if @outlined.indexOf(letter) >= 0
                        self.outline(glyph, ((((x + glyph[4]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + glyph[5]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    end
                    self.drawGlyph(glyph, ((((x + glyph[4]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + glyph[5]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                end
                maxWidth = [maxWidth, ((((x + glyph[4] + glyph[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                x = ((((x + glyph[6]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                i += 1
            end
            if pass == 0
                @width = [1, (((maxWidth).to_f * @scale).ceil).java_d2i].max
                @height = [1, ((((((((y + @lineHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f * @scale).ceil).java_d2i].max
                @mask = (Array.new(((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
                @pixels = (Array.new(@mask.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            end
            pass += 1
        end
        @recolor = true
    end
    

    def drawGlyph(glyph, dx, dy)
        left = ((((((dx).to_f * @scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        top = ((((((dy).to_f * @scale).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y = 0
        while (y).to_f < (glyph[3]).to_f * @scale && ((((top + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < @height
            if ((((top + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0
                y = ((((y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
            end
            x = 0
            while (x).to_f < (glyph[2]).to_f * @scale && ((((left + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < @width
                if ((((left + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0
                    x = ((((x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                end
                pixel = @atlas[(glyph[1] + (((y).to_f / @scale)).java_d2i) * @atlasWidth + glyph[0] + (((x).to_f / @scale)).java_d2i]
                if (((pixel) & 0xFFFFFFFF) >> ((24) & 31)) != 0
                    @mask[(top + y) * @width + left + x] = pixel
                end
                x = ((((x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            y = ((((y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def outline(glyph, dx, dy)
        left = (((dx).to_f * @scale)).java_d2i
        top = (((dy).to_f * @scale)).java_d2i
        y = 0
        while (y).to_f < (glyph[3]).to_f * @scale
            x = 0
            while (x).to_f < (glyph[2]).to_f * @scale
                pixel = @atlas[(glyph[1] + (((y).to_f / @scale)).java_d2i) * @atlasWidth + glyph[0] + (((x).to_f / @scale)).java_d2i]
                if (((pixel) & 0xFFFFFFFF) >> ((24) & 31)) < 128
                    x += 1; next
                end
                row = [0, ((((top + y - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                while row <= [((((@height - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top + y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                    col = [0, ((((left + x - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                    while col <= [((((@width - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((left + x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                        index = ((((row * @width + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if @mask[index] == 0
                            @mask[index] = (0xff202020 - 0x100000000)
                        end
                        col = ((((col + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                    row = ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                x += 1
            end
            y += 1
        end
    end
    

    def paint(graphics, x, y)
        if @pixels.length == 0
            return
        end
        if @recolor
            if @buttonThickness > 0 && @buttonPixels.length != @mask.length
                @buttonPixels = (Array.new(@mask.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            end
            i = 0
            while i < @mask.length
                pixel = @mask[i]
                if @buttonThickness > 0
                    @buttonPixels[i] = (pixel & (0xff000000 - 0x100000000)) | (@buttonColor & 0xffffff)
                end
                red = (((((pixel) & 0xFFFFFFFF) >> ((16) & 31)) & 255) * ((((@tint) & 0xFFFFFFFF) >> ((16) & 31)) & 255)).java_div(255)
                green = (((((pixel) & 0xFFFFFFFF) >> ((8) & 31)) & 255) * ((((@tint) & 0xFFFFFFFF) >> ((8) & 31)) & 255)).java_div(255)
                blue = ((pixel & 255) * (@tint & 255)).java_div(255)
                @pixels[i] = (pixel & (0xff000000 - 0x100000000)) | (((((red) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | (((((green) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)) | blue
                i += 1
            end
            @recolor = false
        end
        if @buttonThickness > 0
            step = 0
            while step < 16
                dx = ((((((@buttonThickness).to_f * Math.cos((step * Math::PI).java_div(8))).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                dy = ((((((@buttonThickness).to_f * Math.sin((step * Math::PI).java_div(8))).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                graphics.drawRGB(@buttonPixels, 0, @width, ((((x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @width, @height, true)
                step += 1
            end
        end
        graphics.drawRGB(@pixels, 0, @width, x, y, @width, @height, true)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDBitmapText.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDBitmapText.java_static_fields
            return GDBitmapText.const_get(name, false) if GDBitmapText.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :GDRichText, "org/allbinary/game/layer/GDRichText" unless const_defined?(:GDRichText, false)
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)

begin
    GDBitmapText.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

