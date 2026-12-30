# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"

module ::Org; module Allbinary; module Game; module Layer

# Projects the imported Tiled layers and per-cell animation sequences. 
class GDTiledScene
    attr_accessor :maps, :atlas, :frame, :stride, :width, :height, :fps, :elapsed, :lastIndex, :lastMode, :lastFile, :lastFrame, :tick, :file, :mode, :index, :speed
    class MapData
        attr_accessor :layers, :animated, :tileSize

        def jfields_org_allbinary_game_layer_GDTiledScene_MapData
            @layers = nil unless instance_variable_defined?(:@layers)
            @animated = false unless instance_variable_defined?(:@animated)
            @tileSize = 0 unless instance_variable_defined?(:@tileSize)
        end
        

        def initialize(tileSize, animated, layers)
            jfields_org_allbinary_game_layer_GDTiledScene_MapData
            @tileSize = tileSize
            @animated = animated
            @layers = Array.new(layers.length, nil)
            i = 0
            while i < layers.length
                tokens = layers[i].split(",")
                @layers[i] = (Array.new(tokens.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
                k = 0
                while k < tokens.length
                    @layers[i][k] = JavaSemanticsText.parse_int(tokens[k], 10, 32)
                    k += 1
                end
                i += 1
            end
        end
    end

    def jfields_org_allbinary_game_layer_GDTiledScene
        @maps = ::Java::Util::HashMap.new()
        @atlas = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @frame = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @stride = 0 unless instance_variable_defined?(:@stride)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @fps = 0.0 unless instance_variable_defined?(:@fps)
        @elapsed = 0.0 unless instance_variable_defined?(:@elapsed)
        @lastIndex = -1
        @lastMode = ""
        @lastFile = ""
        @lastFrame = -1
        @tick = 0 unless instance_variable_defined?(:@tick)
        @file = ""
        @mode = ""
        @index = 0 unless instance_variable_defined?(:@index)
        @speed = 0.0 unless instance_variable_defined?(:@speed)
    end

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_game_layer_GDTiledScene_0(*args)
        when 5 then jnew_org_allbinary_game_layer_GDTiledScene_5(*args)
        else raise ArgumentError, "No constructor of GDTiledScene takes #{args.length} arguments"
        end
    end
    

    def jnew_org_allbinary_game_layer_GDTiledScene_0()
        jfields_org_allbinary_game_layer_GDTiledScene
    end
    

    def jnew_org_allbinary_game_layer_GDTiledScene_5(file, mode, index, fps, speed)
        fps = fps.to_f
        speed = speed.to_f
        jfields_org_allbinary_game_layer_GDTiledScene
        @file = file
        @mode = mode
        @index = index
        @fps = fps
        @speed = speed
    end
    

    # throws Exception
    def add(file, texture, w, h, tileSize, animated, layers)
        if @atlas.length == 0
            source = GDWorldImage.load(texture)
            @stride = source.getWidth()
            @atlas = (Array.new(@stride * source.getHeight(), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
            source.getRGB(@atlas, 0, @stride, 0, 0, @stride, source.getHeight())
            @width = w
            @height = h
            @frame = (Array.new(((((w * h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        end
        if @width != w || @height != h
            raise ::Java::Lang::IllegalArgumentException.new("Inconsistent map size " + (file).java_text)
        end
        @maps.put(file, MapData.new(tileSize, animated, layers))
    end
    

    def update(image, milliseconds)
        map = @maps.get(@file)
        if map == nil
            raise ::Java::Lang::IllegalArgumentException.new("Unknown Tiled map " + (@file).java_text)
        end
        if map.animated && @speed > 0.0 && @fps > 0.0
            @elapsed += (milliseconds).to_f * 0.001 * @fps * @speed
            frames = (@elapsed).java_d2i
            @tick = ((((@tick + frames) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            @elapsed -= (frames).to_f
        end
        if @tick == @lastFrame && @index == @lastIndex && (@mode == @lastMode) && (@file == @lastFile)
            return
        end
        Arrays.fill(@frame, 0)
        i = 0
        while i < map.layers.length
            layer = map.layers[i]
            if (("index" == @mode) ? i != @index : ("visible" == @mode) && layer[0] == 0)
                i += 1; next
            end
            size = map.tileSize
            offset = 1
            while offset < layer.length
                x = layer[(jp = offset; offset = ((((offset + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]
                y = layer[(jp = offset; offset = ((((offset + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]
                flags = layer[(jp = offset; offset = ((((offset + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]
                count = layer[(jp = offset; offset = ((((offset + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp)]
                sample = offset + Math.floorMod(@tick, count) * 2
                u = layer[sample]
                v = layer[sample + 1]
                offset = ((((offset + count * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                dy = 0
                while dy < size
                    if ((((y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0 || ((((y + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= @height
                        dy += 1; next
                    end
                    iy = ((flags & 2) == 0 ? dy : ((((size - 1 - dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    dx = 0
                    while dx < size
                        if ((((x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < 0 || ((((x + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= @width
                            dx += 1; next
                        end
                        ix = ((flags & 4) == 0 ? dx : ((((size - 1 - dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        pixel = ((flags & 1) == 0 ? @atlas[(v + iy) * @stride + u + ix] : @atlas[(v + ix) * @stride + u + iy])
                        if ((pixel) & 0xFFFFFFFF) >> ((24) & 31) != 0
                            @frame[(y + dy) * @width + x + dx] = pixel
                        end
                        dx += 1
                    end
                    dy += 1
                end
            end
            i += 1
        end
        @lastFrame = @tick
        @lastIndex = @index
        @lastMode = @mode
        @lastFile = @file
        image.setFrame(@frame)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDTiledScene.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDTiledScene.java_static_fields
            return GDTiledScene.const_get(name, false) if GDTiledScene.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)

begin
    GDTiledScene.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

