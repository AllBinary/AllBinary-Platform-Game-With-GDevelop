# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

# Unscaled single-frame scene images, projected around the sprite center. 
class GDWorldImage
    attr_accessor :source, :width, :height, :original, :suppliedFrame, :rotated, :lastWidth, :lastHeight, :lastAngle, :panelPixels, :panelWidth, :panelHeight, :panelBorders, :tiledPanel, :lastAlpha, :translucent, :repeated, :lastTint
    class Source
        

        # throws Exception
        def load(resource)
            return ::Javax::Microedition::Lcdui::Image.createImage("/" + (resource).java_text)
        end
    end

    def jfields_org_allbinary_game_layer_GDWorldImage
        @source = nil unless instance_variable_defined?(:@source)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @original = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @suppliedFrame = false unless instance_variable_defined?(:@suppliedFrame)
        @rotated = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @lastWidth = 0 unless instance_variable_defined?(:@lastWidth)
        @lastHeight = 0 unless instance_variable_defined?(:@lastHeight)
        @lastAngle = -1
        @panelPixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @panelWidth = 0 unless instance_variable_defined?(:@panelWidth)
        @panelHeight = 0 unless instance_variable_defined?(:@panelHeight)
        @panelBorders = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @tiledPanel = false unless instance_variable_defined?(:@tiledPanel)
        @lastAlpha = 255
        @translucent = Array.new(0, nil)
        @repeated = Array.new(0, nil)
        @lastTint = (0xffffffff - 0x100000000)
    end

    def initialize(*args)
        case args.length
        when 1 then jnew_org_allbinary_game_layer_GDWorldImage_1(*args)
        else raise ArgumentError, "No constructor of GDWorldImage takes #{args.length} arguments"
        end
    end

    def jnew_org_allbinary_game_layer_GDWorldImage_1(*java_overload_args)
        return jnew_org_allbinary_game_layer_GDWorldImage_1_1(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String))
        return jnew_org_allbinary_game_layer_GDWorldImage_1_2(*java_overload_args)
    end
    

    def setFrame(pixels)
        java_monitor.synchronize do
        if pixels.length != ((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            raise ::Java::Lang::IllegalArgumentException.new("Incorrect frame dimensions")
        end
        if @original.length != pixels.length
            @original = (Array.new(pixels.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        end
        ::Java::Lang::System.arraycopy(pixels, 0, @original, 0, pixels.length)
        @suppliedFrame = true
        @lastAngle = -1
        end
    end
    

    def self.install(loader)
        @@loader = loader
    end
    

    # throws Exception
    def self.load(resource)
        return @@loader.load(resource)
    end
    

    def jnew_org_allbinary_game_layer_GDWorldImage_1_1(resource)
        jfields_org_allbinary_game_layer_GDWorldImage
        @source = GDWorldImage.load(resource)
        @width = @source.getWidth()
        @height = @source.getHeight()
    end
    

    def getSource()
        return @source
    end
    

    def jnew_org_allbinary_game_layer_GDWorldImage_1_2(image)
        jfields_org_allbinary_game_layer_GDWorldImage
        @source = image
        @width = image.getWidth()
        @height = image.getHeight()
    end
    

    def filter(type, amount, color)
        pixels = (Array.new(((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        result = (Array.new(pixels.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @source.getRGB(pixels, 0, @width, 0, 0, @width, @height)
        size = [1, [amount, [@width, @height].max].min].max
        pixelate = (type == "Pixelate")
        y = 0
        while y < @height
            x = 0
            while x < @width
                index = ((((y * @width + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if pixelate
                    sx = [((((@width - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((x).java_idiv(size) * size + (size).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                    sy = [((((@height - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((((y).java_idiv(size) * size + (size).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                    result[index] = pixels[sy * @width + sx]
                else
                    result[index] = pixels[index]
                    if (((pixels[index]) & 0xFFFFFFFF) >> ((24) & 31)) > 0
                        x += 1; next
                    end
                    row = [0, ((((y - size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                    while row <= [((((@height - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                        col = [0, ((((x - size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                        while col <= [((((@width - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((x + size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                            if (((((col - x) * (col - x) + (row - y) * (row - y)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= ((((size * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && (((pixels[row * @width + col]) & 0xFFFFFFFF) >> ((24) & 31)) > 0
                                result[index] = color
                                break
                            end
                            col = ((((col + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        end
                        if result[index] == color
                            break
                        end
                        row = ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    end
                end
                x += 1
            end
            y += 1
        end
        return GDWorldImage.new(::Javax::Microedition::Lcdui::Image.createRGBImage(result, @width, @height, true))
    end
    

    def self.panelCoordinate(position, span, sourceSpan, start, end_, tiled)
        first = [0, [start, [sourceSpan, span].min].min].max
        last = [0, [end_, (((([sourceSpan, span].min - first) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min].max
        if position < first
            return position
        end
        if position >= ((((span - last) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            return ((((sourceSpan - (span - position)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        center = ((((sourceSpan - first - last) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if center <= 0
            return [first, ((((sourceSpan - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
        end
        return ((((first + ((tiled ? ((((((position - first) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(center) : ((((((position - first) * center) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv((((((span - first - last) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def panel(graphics, x, y, w, h, borders, tiled)
        if w <= 0 || h <= 0 || ((jw = (w * h)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) > 4194304
            return
        end
        if @panelWidth != w || @panelHeight != h || !(@panelBorders).equal?(borders) || @tiledPanel != tiled
            if @original.length == 0
                @original = (Array.new(((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
                @source.getRGB(@original, 0, @width, 0, 0, @width, @height)
            end
            if @panelPixels.length != ((((w * h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                @panelPixels = (Array.new(((((w * h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            end
            row = 0
            while row < h
                sy = GDWorldImage.panelCoordinate(row, h, @height, borders[1], borders[3], tiled)
                col = 0
                while col < w
                    sx = GDWorldImage.panelCoordinate(col, w, @width, borders[0], borders[2], tiled)
                    @panelPixels[row * w + col] = @original[sy * @width + sx]
                    col += 1
                end
                row += 1
            end
            @panelWidth = w
            @panelHeight = h
            @panelBorders = borders
            @tiledPanel = tiled
        end
        graphics.drawRGB(@panelPixels, 0, w, x, y, w, h, true)
    end
    

    def tileImage(opacity)
        if opacity >= 255
            return @source
        end
        if @lastAlpha != opacity
            tinted = (Array.new(((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            @source.getRGB(tinted, 0, @width, 0, 0, @width, @height)
            i = 0
            while i < tinted.length
                alpha = ((((((((tinted[i]) & 0xFFFFFFFF) >> ((24) & 31)) * opacity) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255)
                tinted[i] = (tinted[i] & 0xffffff) | (((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000))
                i += 1
            end
            @translucent = [::Javax::Microedition::Lcdui::Image.createRGBImage(tinted, @width, @height, true)]
            @lastAlpha = opacity
        end
        return @translucent[0]
    end
    

    def repeatedTile()
        if @repeated.length == 0
            width = (((((256).java_idiv(@width) * @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            height = (((((256).java_idiv(@height) * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            sourcePixels = (Array.new(((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            @source.getRGB(sourcePixels, 0, @width, 0, 0, @width, @height)
            pixels = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            y = 0
            while y < height
                x = 0
                while x < width
                    ::Java::Lang::System.arraycopy(sourcePixels, ((((((y).java_rem(@height)) * @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), pixels, ((((y * width + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @width)
                    x = ((((x + @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                y += 1
            end
            @repeated = [::Javax::Microedition::Lcdui::Image.createRGBImage(pixels, width, height, true)]
        end
        return @repeated[0]
    end
    

    def tile(graphics, x, y, w, h, offsetX, offsetY, opacity)
        if opacity <= 0
            return
        end
        repeat = !(@suppliedFrame) && opacity >= 255 && @width > 0 && @height > 0 && @width <= 128 && @height <= 128 && ((jw = (w * h)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) > ((jw = (256 * 256)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        tile = (@suppliedFrame ? @source : (repeat ? self.repeatedTile() : self.tileImage(opacity)))
        tileWidth = tile.getWidth()
        tileHeight = tile.getHeight()
        left = (x).java_max(graphics.getClipX())
        top = (y).java_max(graphics.getClipY())
        right = (((((x + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_min(graphics.getClipX() + graphics.getClipWidth())
        bottom = (((((y + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_min(graphics.getClipY() + graphics.getClipHeight())
        row = top
        while row < bottom
            sy = Math.floorMod(((((row - y + offsetY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tileHeight)
            rows = [((((tileHeight - sy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((bottom - row) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
            col = left
            while col < right
                sx = Math.floorMod(((((col - x + offsetX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tileWidth)
                columns = [((((tileWidth - sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((right - col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                if @suppliedFrame
                    graphics.drawRGB(@original, ((((sy * tileWidth + sx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tileWidth, col, row, columns, rows, true)
                else
                    graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, ::Javax::Microedition::Lcdui::Graphics::LEFT | ::Javax::Microedition::Lcdui::Graphics::TOP)
                end
                col = ((((col + columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            row = ((((row + rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def region(graphics, x, y, maskX, maskY, maskWidth, maskHeight)
        left = [x, maskX].max
        top = [y, maskY].max
        right = [((((x + @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((maskX + maskWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
        bottom = [((((y + @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((maskY + maskHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
        if left < right && top < bottom
            graphics.drawRegion(@source, ((((left - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, left, top, ::Javax::Microedition::Lcdui::Graphics::LEFT | ::Javax::Microedition::Lcdui::Graphics::TOP)
        end
    end
    

    def self.tint(pixel, tint)
        if tint == (0xffffffff - 0x100000000)
            return pixel
        end
        alpha = ((((((((pixel) & 0xFFFFFFFF) >> ((24) & 31)) * (((tint) & 0xFFFFFFFF) >> ((24) & 31))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(255)
        red = (((pixel) >> ((16) & 31) & 255) * ((tint) >> ((16) & 31) & 255)).java_div(255)
        green = (((pixel) >> ((8) & 31) & 255) * ((tint) >> ((8) & 31) & 255)).java_div(255)
        blue = ((pixel & 255) * (tint & 255)).java_div(255)
        return ((((alpha) << ((24) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | ((((red) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | ((((green) << ((8) & 31)) + 0x80000000) % 0x100000000 - 0x80000000) | blue
    end
    

    def draw_j6(graphics, x, y, angle, w, h)
        self.draw(graphics, x, y, angle, w, h, (0xffffffff - 0x100000000))
    end
    java_overload_classes(:draw_j6) { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil, nil, nil] }
    

    def draw_j7(graphics, x, y, angle, w, h, tint)
        java_monitor.synchronize do
        if w <= 0 || h <= 0
            return
        end
        heading = Math.floorMod(angle, 360)
        if @suppliedFrame && heading == 0 && w == @width && h == @height && tint == (0xffffffff - 0x100000000)
            graphics.drawRGB(@original, 0, w, x, y, w, h, true)
            return
        end
        if !(@suppliedFrame) && ((tint == (0xffffffff - 0x100000000) && heading == 0 && w == @width && h == @height) || ((jw = (w * h)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808) > 1048576)
            left = (x).java_max(graphics.getClipX())
            top = (y).java_max(graphics.getClipY())
            right = (((((x + @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_min(graphics.getClipX() + graphics.getClipWidth())
            bottom = (((((y + @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_min(graphics.getClipY() + graphics.getClipHeight())
            if left < right && top < bottom
                graphics.drawRegion(@source, ((((left - x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((top - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((right - left) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((bottom - top) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, left, top, ::Javax::Microedition::Lcdui::Graphics::LEFT | ::Javax::Microedition::Lcdui::Graphics::TOP)
            end
            return
        end
        columns = (heading == 0 ? w : ((Math.hypot(w, h)).ceil).java_d2i)
        rows = (heading == 0 ? h : columns)
        drawX = ((((x + ((((((w - columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        drawY = ((((y + ((((((h - rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if ((((drawX + columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= graphics.getClipX() || ((((drawY + rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) <= graphics.getClipY() || drawX >= graphics.getClipX() + graphics.getClipWidth() || drawY >= graphics.getClipY() + graphics.getClipHeight()
            return
        end
        if @original.length == 0
            @original = (Array.new(((((@width * @height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            @source.getRGB(@original, 0, @width, 0, 0, @width, @height)
        end
        if @rotated.length != ((((columns * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @rotated = (Array.new(((((columns * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        end
        if @lastAngle != heading || @lastWidth != w || @lastHeight != h || @lastTint != tint
            cos = Math.cos(((heading) * Math::PI / 180))
            sin = Math.sin(((heading) * Math::PI / 180))
            row = 0
            while row < rows
                dy = (row).to_f + 0.5 - (rows).to_f * 0.5
                col = 0
                while col < columns
                    dx = (col).to_f + 0.5 - (columns).to_f * 0.5
                    sx = (((@width).to_f * 0.5 + (cos * dx + sin * dy) * (@width).to_f / (w).to_f).floor).java_d2i
                    sy = (((@height).to_f * 0.5 + (-sin * dx + cos * dy) * (@height).to_f / (h).to_f).floor).java_d2i
                    @rotated[row * columns + col] = (sx < 0 || sy < 0 || sx >= @width || sy >= @height ? 0 : GDWorldImage.tint(@original[sy * @width + sx], tint))
                    col += 1
                end
                row += 1
            end
            @lastWidth = w
            @lastHeight = h
            @lastAngle = heading
            @lastTint = tint
        end
        graphics.drawRGB(@rotated, 0, columns, drawX, drawY, columns, rows, true)
        end
    end
    java_overload_classes(:draw_j7) { [::Javax::Microedition::Lcdui::Graphics, nil, nil, nil, nil, nil, nil] }

    def draw(*java_overload_args)
        return draw_j6(*java_overload_args) if java_overload_args.length == 6
        return draw_j7(*java_overload_args) if java_overload_args.length == 7
        raise ArgumentError, "No method draw takes #{java_overload_args.length} arguments"
    end

    def self.loader()
        GDWorldImage.java_static_fields unless @java_static_fields_started
        return defined?(@@loader) ? @@loader : nil
    end

    def self.loader=(value)
        GDWorldImage.java_static_fields unless @java_static_fields_started
        @@loader = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@loader = Source.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDWorldImage.java_static_fields
            return GDWorldImage.const_get(name, false) if GDWorldImage.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
require "java/lang/System"

begin
    GDWorldImage.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

