# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"

module ::Org; module Allbinary; module Game; module Layer

# One editable square-tile layer, with shared visual and platform state. 
class GDMutableGrid
    attr_accessor :columns, :rows, :size, :stride, :ids, :source, :picture, :solid, :bounds

    def jfields_org_allbinary_game_layer_GDMutableGrid
        @columns = 0 unless instance_variable_defined?(:@columns)
        @rows = 0 unless instance_variable_defined?(:@rows)
        @size = 0 unless instance_variable_defined?(:@size)
        @stride = 0 unless instance_variable_defined?(:@stride)
        @ids = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @source = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @picture = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @solid = (Array.new(0, false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        @bounds = (Array.new(0, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
    end

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_game_layer_GDMutableGrid_0(*args)
        when 7 then jnew_org_allbinary_game_layer_GDMutableGrid_7(*args)
        else raise ArgumentError, "No constructor of GDMutableGrid takes #{args.length} arguments"
        end
    end
    

    def jnew_org_allbinary_game_layer_GDMutableGrid_0()
        jfields_org_allbinary_game_layer_GDMutableGrid
    end
    

    def jnew_org_allbinary_game_layer_GDMutableGrid_7(map, resource, columns, rows, size, cells, collision)
        jfields_org_allbinary_game_layer_GDMutableGrid
        @columns = columns
        @rows = rows
        @size = size
        image = GDWorldImage.load(resource)
        @stride = image.getWidth()
        @source = (Array.new(@stride * image.getHeight(), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        image.getRGB(@source, 0, @stride, 0, 0, @stride, image.getHeight())
        @solid = (Array.new((@stride).java_idiv(size) * ((image.getHeight()).java_div(size)), false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        (collision.java_split(",")).java_for_each do |token|
            if !(token.strip.empty?)
                @solid[JavaSemanticsText.parse_int(token.strip, 10, 32)] = true
            end
        end
        @picture = (Array.new(((((columns * rows * size * size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        tokens = cells.java_split(",")
        if tokens.length != ((((columns * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            raise ::Java::Lang::IllegalArgumentException.new("Bad grid length")
        end
        @ids = (Array.new(tokens.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        i = 0
        while i < @ids.length
            @ids[i] = JavaSemanticsText.parse_int(tokens[i], 10, 32)
            self.copyCell(i)
            i += 1
        end
        self.rebuild(map)
    end
    

    def copyCell(at)
        id = @ids[at]
        across = (@stride).java_idiv(@size)
        from = ((((((id).java_idiv(across) * @stride + (id).java_rem(across)) * @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        width = ((((@columns * @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        to = ((((((at).java_idiv(@columns) * width + (at).java_rem(@columns)) * @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y = 0
        while y < @size
            if id < 0
                Arrays.fill(@picture, ((((to + y * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((to + y * width + @size) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
            else
                ::Java::Lang::System.arraycopy(@source, ((((from + y * @stride) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @picture, ((((to + y * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), @size)
            end
            y += 1
        end
    end
    

    def rebuild(map)
        map.worldImage[0].setFrame(@picture)
        rectangles = (Array.new(((((@ids.length * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        used = 0
        i = 0
        while i < @ids.length
            id = @ids[i]
            if id < 0 || !(@solid[id])
                i += 1; next
            end
            x = (i).java_rem(@columns)
            y = (i).java_idiv(@columns)
            left = (x * map.gdObject.width).java_div(@columns)
            top = (y * map.gdObject.height).java_div(@rows)
            (java_aN68691 = rectangles; java_iN68691 = (jp = used; used = ((((used + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN68691[java_iN68691] = left)
            (java_aN68733 = rectangles; java_iN68733 = (jp = used; used = ((((used + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN68733[java_iN68733] = top)
            (java_aN68775 = rectangles; java_iN68775 = (jp = used; used = ((((used + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN68775[java_iN68775] = ((((((x + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * map.gdObject.width).java_div(@columns) - left)
            (java_aN68888 = rectangles; java_iN68888 = (jp = used; used = ((((used + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN68888[java_iN68888] = ((((((y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * map.gdObject.height).java_div(@rows) - top)
            i += 1
        end
        @bounds = Arrays.copyOf(rectangles, used)
        map.tileSurfaces = Arrays.copyOf(@bounds, @bounds.length)
        r = 0
        while r < used
            map.tileSurfaces[r + 2] += map.tileSurfaces[r]
            map.tileSurfaces[r + 3] += map.tileSurfaces[r + 1]
            r = ((((r + 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def at(map, cursor)
        x = cursor.gdObject.CenterX() - map.gdObject.X()
        y = cursor.gdObject.CenterY() - map.gdObject.Y()
        if x < 0 || y < 0 || x >= map.gdObject.width || y >= map.gdObject.height
            return -1
        end
        return ((((((y * @rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(map.gdObject.height)) * @columns + (((((x * @columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_div(map.gdObject.width)
    end
    

    def id(cell)
        return (cell < 0 || cell >= @ids.length ? -1 : @ids[cell])
    end
    

    def set(map, cell, value)
        if cell < 0 || cell >= @ids.length || value < -1 || value >= @solid.length || @ids[cell] == value
            return
        end
        @ids[cell] = value
        self.copyCell(cell)
        self.rebuild(map)
    end
    

    # throws Exception
    def snap(map, cursor, cell)
        if cell < 0
            return
        end
        x = map.gdObject.X() + ((((((2 * ((cell).java_rem(@columns)) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * map.gdObject.width).java_div((((((2 * @columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        y = map.gdObject.Y() + ((((((2 * ((cell).java_idiv(@columns)) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * map.gdObject.height).java_div((((((2 * @rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        cursor.setPosition(x - (cursor.gdObject.width).java_div(2), y - (cursor.gdObject.height).java_div(2), cursor.getZP())
        cursor.updateGDObject(0)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:EMPTY, GDMutableGrid.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:EMPTY].include?(name)
            GDMutableGrid.java_static_fields
            return GDMutableGrid.const_get(name, false) if GDMutableGrid.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false)
autoload :GDWorldImage, "org/allbinary/game/layer/GDWorldImage" unless const_defined?(:GDWorldImage, false)
require "java/lang/System"

begin
    GDMutableGrid.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

