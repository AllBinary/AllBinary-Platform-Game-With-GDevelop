# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer

# A vertical ScrollableText surface with a fixed track and a draggable thumb. 
class GDScrollView
    attr_accessor :width, :height, :track, :thumb, :stride, :limit, :pixels, :view, :pointer, :start, :initial, :thumbDrag, :page, :offset

    def jfields_org_allbinary_game_layer_GDScrollView
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @track = 0 unless instance_variable_defined?(:@track)
        @thumb = 0 unless instance_variable_defined?(:@thumb)
        @stride = 0 unless instance_variable_defined?(:@stride)
        @limit = 0 unless instance_variable_defined?(:@limit)
        @pixels = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @view = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @pointer = -1
        @start = 0 unless instance_variable_defined?(:@start)
        @initial = 0 unless instance_variable_defined?(:@initial)
        @thumbDrag = false unless instance_variable_defined?(:@thumbDrag)
        @page = false unless instance_variable_defined?(:@page)
        @offset = 0 unless instance_variable_defined?(:@offset)
    end

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_game_layer_GDScrollView_0(*args)
        when 5 then jnew_org_allbinary_game_layer_GDScrollView_5(*args)
        else raise ArgumentError, "No constructor of GDScrollView takes #{args.length} arguments"
        end
    end
    

    def jnew_org_allbinary_game_layer_GDScrollView_0()
        jfields_org_allbinary_game_layer_GDScrollView
    end
    

    def jnew_org_allbinary_game_layer_GDScrollView_5(asset, width, height, track, thumb)
        jfields_org_allbinary_game_layer_GDScrollView
        atlas = GDWorldImage.load(asset)
        @width = width
        @height = height
        @track = track
        @thumb = thumb
        @stride = atlas.getWidth()
        @limit = atlas.getHeight() - height
        if @limit < 0 || @stride < ((((width + track) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) || thumb > height
            raise ::Java::Lang::IllegalArgumentException.new(asset)
        end
        @pixels = (Array.new(@stride * atlas.getHeight(), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @view = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        atlas.getRGB(@pixels, 0, @stride, 0, 0, @stride, atlas.getHeight())
    end
    

    def position()
        return @offset
    end
    

    def range()
        return @limit
    end
    

    def thumbY(position)
        return (@limit == 0 ? 0 : ((position).to_f * ((((((@height - @thumb) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f / (@limit).to_f).java_round_i)
    end
    

    def drag(id, x, y, currentY, released)
        if @limit == 0 || x < 0 || y < 0 || x >= @width || y >= @height
            return
        end
        if @pointer == -1
            @pointer = id
            @initial = @offset
            @start = y
            @thumbDrag = @track > 0 && x >= ((((@width - @track) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            top = self.thumbY(@offset)
            @page = @thumbDrag && (y < top || y >= ((((top + @thumb) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        end
        if @pointer != id
            return
        end
        if @page
            if released
                @offset = (currentY < self.thumbY(@initial) ? 0 : @limit)
            end
        else
            delta = ((((currentY - @start) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            change = (@thumbDrag ? ((delta).to_f * (@limit).to_f / ([1, ((((@height - @thumb) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max).to_f).java_round_i : ((((-delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            @offset = [0, [@limit, ((((@initial + change) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min].max
        end
        if released
            @pointer = -1
        end
    end
    

    def end_()
        @pointer = -1
    end
    

    def paint(graphics, x, y)
        position = @offset
        top = self.thumbY(position)
        textWidth = ((((@width - @track) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        row = 0
        while row < @height
            dest = ((((row * @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            ::Java::Lang::System.arraycopy(@pixels, (((((position + row) * @stride) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @view, dest, textWidth)
            if @track == 0
                row += 1; next
            end
            ::Java::Lang::System.arraycopy(@pixels, ((((row * @stride + textWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @view, ((((dest + textWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @track)
            if row >= top && row < ((((top + @thumb) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                start = (((((row - top) * @stride + @width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                col = 0
                while col < @track
                    color = @pixels[start + col]
                    if (((color) & 0xFFFFFFFF) >> ((24) & 31)) > 127
                        @view[dest + textWidth + col] = color
                    end
                    col += 1
                end
            end
            row += 1
        end
        graphics.drawRGB(@view, 0, @width, x, y, @width, @height, true)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDScrollView.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDScrollView.java_static_fields
            return GDScrollView.const_get(name, false) if GDScrollView.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)
require "java/lang/System"

begin
    GDScrollView.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

