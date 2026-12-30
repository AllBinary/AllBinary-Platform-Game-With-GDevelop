# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.game.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Canvas

# Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
class GDDungeonGenerator
    attr_accessor :random, :width, :height, :tiles, :rooms, :steps, :restarts

    def jfields_org_allbinary_game_canvas_GDDungeonGenerator
        @random = nil unless instance_variable_defined?(:@random)
        @width = 0 unless instance_variable_defined?(:@width)
        @height = 0 unless instance_variable_defined?(:@height)
        @tiles = nil unless instance_variable_defined?(:@tiles)
        @rooms = ::Java::Util::ArrayList.new()
        @steps = 0 unless instance_variable_defined?(:@steps)
        @restarts = 0 unless instance_variable_defined?(:@restarts)
    end
    

    def initialize(width, height, random)
        jfields_org_allbinary_game_canvas_GDDungeonGenerator
        if width < 3 || height < 3 || width > (MAX_CELLS).java_idiv(height)
            raise ::Java::Lang::IllegalArgumentException.new("Invalid dungeon grid")
        end
        @width = width
        @height = height
        @tiles = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        @random = random
    end
    

    def range(min, max)
        return ((((min + @random.nextInt([1, ((((max - min + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def free(x, y, w, h)
        row = ((((y - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while row <= ((((y + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            col = ((((x - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while col <= ((((x + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if @tiles[row * @width + col] != 0
                    return false
                end
                col = ((((col + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            row = ((((row + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return true
    end
    

    def rooms_j9(count, minW, maxW, minH, maxH, attempts, thickness, loop, extra)
        if minW > ((((@width - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) || minH > ((((@height - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            return
        end
        attempt = 0
        while attempt < attempts && @rooms.size() < count
            w = self.range([1, minW].max, [((((@width - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), maxW].min)
            h = self.range([1, minH].max, [((((@height - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), maxH].min)
            x = self.range(1, ((((@width - w - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            y = self.range(1, ((((@height - h - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if !(self.free(x, y, w, h))
                attempt = ((((attempt + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
            end
            @rooms.add([x, y, w, h])
            row = y
            while row < ((((y + h) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                col = x
                while col < ((((x + w) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    @tiles[row * @width + col] = @rooms.size()
                    col += 1
                end
                row += 1
            end
            attempt = ((((attempt + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        size = @rooms.size()
        if size < 2
            return
        end
        i = 1
        while i < size
            self.join(((((i - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), i, thickness)
            i += 1
        end
        if loop && size > 2
            self.join(((((size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, thickness)
        end
        i = 0
        while i < extra
            start = @random.nextInt(size)
            self.join(start, ((((((start + self.range(1, ((((size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(size), thickness)
            i += 1
        end
    end

    def rooms(*java_overload_args)
        return rooms_j9(*java_overload_args) if java_overload_args.length == 9
        return @rooms if java_overload_args.empty?
        raise ArgumentError, "No method rooms takes #{java_overload_args.length} arguments"
    end
    

    def join(from, to, thickness)
        a = @rooms.get(from)
        b = @rooms.get(to)
        x = ((((a[0] + (a[2]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        y = ((((a[1] + (a[3]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        targetX = ((((b[0] + (b[2]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        targetY = ((((b[1] + (b[3]).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        horizontal = @random.nextBoolean()
        size = [1, [thickness, [@width, @height].min].min].max
        while x != targetX || y != targetY
            if x != targetX && (horizontal || y == targetY)
                x = ((((x + (x < targetX ? 1 : -1)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            else
                y = ((((y + (y < targetY ? 1 : -1)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            row = [1, ((((y - (size).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            while row < [((((@height - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + ((((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                col = [1, ((((x - (size).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                while col < [((((@width - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((x + ((((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                    cell = ((((row * @width + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if @tiles[cell] == 0
                        @tiles[cell] = GDDungeonGenerator::CORRIDOR
                    end
                    col += 1
                end
                row += 1
            end
            @steps = ((((@steps + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def cave(fraction, brush, border)
        fraction = fraction.to_f
        margin = [1, border].max
        if margin > (((((([@width, @height].min - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)
            return
        end
        target = [(((((@width - 2 * margin) * (@height - 2 * margin)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((((1).java_min(fraction) * (@tiles.length).to_f).java_round) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
        frontier = (Array.new(@tiles.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        queued = (Array.new(@tiles.length, false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        center = (((((@height).java_div(2) * @width + (@width).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        head = center
        frontier[0] = head
        queued[head] = true
        active = 1
        carved = 0
        retraced = 0
        directions = [1, -1, @width, ((((-@width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
        size = [1, [brush, [@width, @height].min].min].max
        while carved < target && active > 0
            if retraced >= ((((size * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                index = @random.nextInt(active)
                head = frontier[index]
                (java_aN71294 = frontier; java_iN71294 = index; java_aN71294[java_iN71294] = frontier[(active = ((((active - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))])
                if @tiles[head] != 0
                    next
                end
                @restarts = ((((@restarts + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            previous = carved
            x = (head).java_rem(@width)
            y = (head).java_idiv(@width)
            row = [margin, ((((y - (size).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
            while row < [((((@height - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + ((((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                col = [margin, ((((x - (size).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max
                while col < [((((@width - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((x + ((((((size + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_div(2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].min
                    cell = ((((row * @width + col) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if @tiles[cell] != 0
                        col += 1; next
                    end
                    @tiles[cell] = GDDungeonGenerator::FLOOR
                    carved = ((((carved + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    jfaN71754 = directions
                    jfiN71754 = 0
                    while jfiN71754 < jfaN71754.length
                        delta = jfaN71754[jfiN71754]
                        jfiN71754 += 1
                        next_ = ((((cell + delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        nx = (next_).java_rem(@width)
                        ny = (next_).java_idiv(@width)
                        if !(queued[next_]) && @tiles[next_] == 0 && nx >= margin && nx < ((((@width - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) && ny >= margin && ny < ((((@height - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                            (java_aN72134 = frontier; java_iN72134 = (jp = active; active = ((((active + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN72134[java_iN72134] = next_)
                            queued[next_] = true
                        end
                    end
                    col += 1
                end
                row += 1
            end
            @steps = ((((@steps + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            retraced = (previous == carved ? ((((retraced + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) : 0)
            next_ = ((((head + directions[@random.nextInt(4)]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (next_).java_rem(@width) < margin || (next_).java_rem(@width) >= ((((@width - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) || (next_).java_idiv(@width) < margin || (next_).java_idiv(@width) >= ((((@height - margin) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                head = center
                @restarts = ((((@restarts + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            else
                head = next_
            end
        end
    end
    

    def neighbors(cell)
        count = 0
        dy = -1
        while dy <= 1
            dx = -1
            while dx <= 1
                x = (((((cell).java_rem(@width) + dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                y = (((((cell).java_idiv(@width) + dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if (dx == 0 && dy == 0) || x < 0 || y < 0 || x >= @width || y >= @height
                    dx = ((((dx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); next
                end
                adjacent = @tiles[y * @width + x]
                if adjacent != 0
                    count = ((((count + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                dx = ((((dx + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            dy = ((((dy + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return count
    end
    

    def entrance(cell)
        return @tiles[cell] == GDDungeonGenerator::CORRIDOR && (@tiles[cell - 1] > 0 || @tiles[cell + 1] > 0 || @tiles[cell - @width] > 0 || @tiles[cell + @width] > 0)
    end
    

    def self.enabled(value)
        return "yes".casecmp?(value) || "true".casecmp?(value) || ("1" == value)
    end
    

    # throws Exception
    def self.generate(call, cave, objects, images)
        tile = ((call.n(1)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        width = ((call.n(2)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        height = ((call.n(3)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        if tile <= 0 || width < 3 || height < 3 || width > (MAX_CELLS).java_idiv(height) || tile > (2147483647).java_idiv([width, height].max)
            return false
        end
        map = GDDungeonGenerator.new(width, height, call.state.instanceRandom)
        layer = GDInstructionOperands.unquote(call.p((cave ? 6 : 8)))
        clear = GDDungeonGenerator.enabled(call.p((cave ? 11 : 19)))
        floor = call.p(5)
        wall = call.p((cave ? 12 : 20))
        if !(objects.containsKey(floor)) || (!(cave) && !(objects.containsKey(call.p(6))))
            return false
        end
        if cave
            map.cave(call.n(8), ((call.n(9)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), ((call.n(10)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        else
            map.rooms(((call.n(7)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), ((call.n(9)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), ((call.n(10)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), ((call.n(11)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), ((call.n(12)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), ((call.n(15)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), ((call.n(17)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), GDDungeonGenerator.enabled(call.p(16)), ((call.n(18)).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }))
        end
        call.variables.set(call.scene, "__DungeonGenerator.StepsTaken", map.steps)
        call.variables.set(call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts)
        state = call.state
        if state.dungeonLayers.add(layer)
            state.centerWorldView(layer, ((((((width * tile) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - call.util.SceneWindowWidth())).java_div(2), ((((((height * tile) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - call.util.SceneWindowHeight())).java_div(2))
            preview = call.numericVariable(call.scene, "ZoomTarget")
            if preview > 0.0
                state.setCameraZoom(layer, preview)
            end
        end
        i = 0
        while i < map.rooms.size()
            bounds = map.rooms.get(i)
            room = GDDungeonGenerator.place(state, objects.get(floor), images.get(floor), layer, ((((tile * bounds[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((tile * bounds[1]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((tile * bounds[2]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((tile * bounds[3]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomID", ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomWidth", bounds[2])
            state.variables.set(room.gdObject, "__DungeonGenerator.RoomHeight", bounds[3])
            state.variables.set(room.gdObject, "__DungeonGenerator.Visited", true)
            i += 1
        end
        cell = 0
        while cell < map.tiles.length
            kind = map.tiles[cell]
            if kind > 0
                cell += 1; next
            end
            name = nil
            if kind == GDDungeonGenerator::FLOOR
                name = floor
            elsif kind == GDDungeonGenerator::CORRIDOR
                name = call.p(6)
            elsif objects.containsKey(wall) && map.neighbors(cell) != 0
                name = wall
            elsif !(clear) && objects.containsKey(call.p(4))
                name = call.p(4)
            else
                cell += 1; next
            end
            item = GDDungeonGenerator.place(state, objects.get(name), images.get(name), layer, ((((tile * ((cell).java_rem(width))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((tile * ((cell).java_idiv(width))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), tile, tile)
            if kind == GDDungeonGenerator::CORRIDOR
                state.variables.set(item.gdObject, "__DungeonGenerator.IsRoomEntrance", (map.entrance(cell) ? 1 : 0))
            elsif kind == GDDungeonGenerator::FLOOR && GDDungeonGenerator.enabled(call.p(13))
                state.variables.set(item.gdObject, "__DungeonGenerator.Neighbors", map.neighbors(cell))
            end
            cell += 1
        end
        return true
    end
    

    # throws Exception
    def self.place(state, factory, image, layer, x, y, width, height)
        item = factory.createSized(state, x, y, layer, width, height, (image.empty? ? ::Org::Allbinary::Game::Layout::GDObject::NO_SHARED_FRAME : state.worldImage(image)))
        item.setTextGeometry(width, height)
        item.viewZoom = state.cameraZoom(layer)
        item.viewOriginX = state.cameraLeft(layer)
        item.viewOriginY = state.cameraTop(layer)
        return item
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:MAX_CELLS, 65536)
        begin
            const_set(:CORRIDOR, -1)
            const_set(:FLOOR, -2)
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:CORRIDOR, :FLOOR, :MAX_CELLS].include?(name)
            GDDungeonGenerator.java_static_fields
            return GDDungeonGenerator.const_get(name, false) if GDDungeonGenerator.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Java; module Util; autoload :ArrayList, "java/util/ArrayList" unless const_defined?(:ArrayList, false); end; end
module ::Java; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Java; module Util; autoload :Random, "java/util/Random" unless const_defined?(:Random, false); end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :GDGameLayer, "org/allbinary/game/layer/GDGameLayer" unless const_defined?(:GDGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layout; autoload :GDObject, "org/allbinary/game/layout/GDObject" unless const_defined?(:GDObject, false); end; end; end; end
autoload :GDExtensionObjectList, "org/allbinary/game/canvas/GDExtensionObjectList" unless const_defined?(:GDExtensionObjectList, false)
autoload :GDInstruction, "org/allbinary/game/canvas/GDInstruction" unless const_defined?(:GDInstruction, false)
autoload :GDInstructionOperands, "org/allbinary/game/canvas/GDInstructionOperands" unless const_defined?(:GDInstructionOperands, false)
autoload :GDInstructionState, "org/allbinary/game/canvas/GDInstructionState" unless const_defined?(:GDInstructionState, false)

begin
    GDDungeonGenerator.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

