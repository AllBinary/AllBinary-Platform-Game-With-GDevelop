# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import java.util.ArrayList
# java-import java.util.HashMap
# java-import java.util.Random
# java-import org.allbinary.game.layer.GDGameLayer
# java-import org.allbinary.game.layout.GDObject

# Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
mutable struct GDDungeonGenerator <: JObject
    random_pGDDungeonGenerator::Any
    width::Int32
    height::Int32
    tiles::Any
    rooms::Any
    steps::Int32
    restarts::Int32
    GDDungeonGenerator() = new(nothing, Int32(0), Int32(0), nothing, nothing, Int32(0), Int32(0))
end

const GDDungeonGenerator_CORRIDORValue = Ref{Int32}(Int32(0))
const GDDungeonGenerator_CORRIDORSet = Ref(false)
function staticGet_CORRIDOR(::Type{GDDungeonGenerator})
    if !GDDungeonGenerator_CORRIDORSet[]
        GDDungeonGenerator_CORRIDORSet[] = true
        GDDungeonGenerator_CORRIDORValue[] = -(1 % Int32)
    end
    GDDungeonGenerator_CORRIDORValue[]
end
function staticSet_CORRIDOR(::Type{GDDungeonGenerator}, value)
    GDDungeonGenerator_CORRIDORSet[] = true
    GDDungeonGenerator_CORRIDORValue[] = value
end
const GDDungeonGenerator_FLOORValue = Ref{Int32}(Int32(0))
const GDDungeonGenerator_FLOORSet = Ref(false)
function staticGet_FLOOR(::Type{GDDungeonGenerator})
    if !GDDungeonGenerator_FLOORSet[]
        GDDungeonGenerator_FLOORSet[] = true
        GDDungeonGenerator_FLOORValue[] = -(2 % Int32)
    end
    GDDungeonGenerator_FLOORValue[]
end
function staticSet_FLOOR(::Type{GDDungeonGenerator}, value)
    GDDungeonGenerator_FLOORSet[] = true
    GDDungeonGenerator_FLOORValue[] = value
end
const GDDungeonGenerator_MAX_CELLSValue = Ref{Int32}(Int32(0))
const GDDungeonGenerator_MAX_CELLSSet = Ref(false)
function staticGet_MAX_CELLS(::Type{GDDungeonGenerator})
    if !GDDungeonGenerator_MAX_CELLSSet[]
        GDDungeonGenerator_MAX_CELLSSet[] = true
        GDDungeonGenerator_MAX_CELLSValue[] = (65536 % Int32)
    end
    GDDungeonGenerator_MAX_CELLSValue[]
end
function staticSet_MAX_CELLS(::Type{GDDungeonGenerator}, value)
    GDDungeonGenerator_MAX_CELLSSet[] = true
    GDDungeonGenerator_MAX_CELLSValue[] = value
end

function initFieldsGDDungeonGenerator(this::GDDungeonGenerator)
    
    
    
    
    this.rooms = AllBinary.newArrayList()
    
    
    nothing
end


function initGDDungeonGenerator(this::GDDungeonGenerator, width, height, random::jOverloadType(:Random))
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        initFieldsGDDungeonGenerator(this)
        if width < (3 % Int32) || height < (3 % Int32) || width > jDivide(staticGet_MAX_CELLS(GDDungeonGenerator), height)
            throw(jNewException("IllegalArgumentException", "Invalid dungeon grid"))
        end
        this.width = width
        this.height = height
        this.tiles = jNewArray(Int32, width * height, Int32(0))
        this.random_pGDDungeonGenerator = random
        nothing
end

function newGDDungeonGenerator(width, height, random::jOverloadType(:Random))
    initializeJavaClass(GDDungeonGenerator)
    this = GDDungeonGenerator()
    initGDDungeonGenerator(this, width, height, random)
    this
end


function range(this::GDDungeonGenerator, min, max)
        min = jAs(Int32, min)
        max = jAs(Int32, max)
        return min + AllBinary.nextInt(this.random_pGDDungeonGenerator, Base.max((1 % Int32), max - min + (1 % Int32)))
end


function free(this::GDDungeonGenerator, x, y, w, h)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        w = jAs(Int32, w)
        h = jAs(Int32, h)
        let
            local row::Int32 = y - (1 % Int32)
            while row <= y + h
            let
                local col::Int32 = x - (1 % Int32)
                while col <= x + w
                if this.tiles[row * this.width + col + 1] != (0 % Int32)
                    return false
                end
                    col += Int32(1)
                end
            end
                row += Int32(1)
            end
        end
        return true
end


function rooms(this::GDDungeonGenerator, count, minW, maxW, minH, maxH, attempts, thickness, loop, extra)
        minW = jAs(Int32, minW)
        maxW = jAs(Int32, maxW)
        minH = jAs(Int32, minH)
        maxH = jAs(Int32, maxH)
        thickness = jAs(Int32, thickness)
        if minW > this.width - (2 % Int32) || minH > this.height - (2 % Int32)
            return
        end
        let
            local attempt::Int32 = (0 % Int32)
            while attempt < attempts && AllBinary.size(this.rooms) < count
            local w::Int32 = AllBinary.range(this, Base.max((1 % Int32), minW), Base.min(this.width - (2 % Int32), maxW))
            local h::Int32 = AllBinary.range(this, Base.max((1 % Int32), minH), Base.min(this.height - (2 % Int32), maxH))
            local x::Int32 = AllBinary.range(this, (1 % Int32), this.width - w - (1 % Int32))
            local y::Int32 = AllBinary.range(this, (1 % Int32), this.height - h - (1 % Int32))
            if !AllBinary.free(this, x, y, w, h)
                @goto jNext3
            end
            AllBinary.add(this.rooms, Int32[x, y, w, h])
            let
                local row::Int32 = y
                while row < y + h
                let
                    local col::Int32 = x
                    while col < x + w
                    this.tiles[row * this.width + col + 1] = AllBinary.size(this.rooms)
                        col += Int32(1)
                    end
                end
                    row += Int32(1)
                end
            end
                @label jNext3
                attempt += Int32(1)
            end
        end
        local size::Int32 = AllBinary.size(this.rooms)
        if size < (2 % Int32)
            return
        end
        let
            local i::Int32 = (1 % Int32)
            while i < size
            AllBinary.join(this, i - (1 % Int32), i, thickness)
                i += Int32(1)
            end
        end
        if loop && size > (2 % Int32)
            AllBinary.join(this, size - (1 % Int32), (0 % Int32), thickness)
        end
        let
            i = (0 % Int32)
            while i < extra
            local start::Int32 = AllBinary.nextInt(this.random_pGDDungeonGenerator, size)
            AllBinary.join(this, start, (start + AllBinary.range(this, (1 % Int32), size - (1 % Int32))) % size, thickness)
                i += Int32(1)
            end
        end
        nothing
end


function join(this::GDDungeonGenerator, from, to, thickness)
        from = jAs(Int32, from)
        to = jAs(Int32, to)
        thickness = jAs(Int32, thickness)
        local a = jArrayLocal(Int32, AllBinary.get(this.rooms, from))
        local b = jArrayLocal(Int32, AllBinary.get(this.rooms, to))
        local x::Int32 = a[(0 % Int32) + 1] + jDivide(a[(2 % Int32) + 1], (2 % Int32))
        local y::Int32 = a[(1 % Int32) + 1] + jDivide(a[(3 % Int32) + 1], (2 % Int32))
        local targetX::Int32 = b[(0 % Int32) + 1] + jDivide(b[(2 % Int32) + 1], (2 % Int32))
        local targetY::Int32 = b[(1 % Int32) + 1] + jDivide(b[(3 % Int32) + 1], (2 % Int32))
        local horizontal::Bool = AllBinary.nextBoolean(this.random_pGDDungeonGenerator)
        local size::Int32 = Base.max((1 % Int32), Base.min(thickness, Base.min(this.width, this.height)))
        while x != targetX || y != targetY
            if x != targetX && (horizontal || y == targetY)
                x += (x < targetX ? (1 % Int32) : -(1 % Int32))
            else
                y += (y < targetY ? (1 % Int32) : -(1 % Int32))
            end
            let
                local row::Int32 = Base.max((1 % Int32), y - jDivide(size, (2 % Int32)))
                while row < Base.min(this.height - (1 % Int32), y + jDivide((size + (1 % Int32)), (2 % Int32)))
                let
                    local col::Int32 = Base.max((1 % Int32), x - jDivide(size, (2 % Int32)))
                    while col < Base.min(this.width - (1 % Int32), x + jDivide((size + (1 % Int32)), (2 % Int32)))
                    local cell::Int32 = row * this.width + col
                    if this.tiles[cell + 1] == (0 % Int32)
                        this.tiles[cell + 1] = staticGet_CORRIDOR(GDDungeonGenerator)
                    end
                        col += Int32(1)
                    end
                end
                    row += Int32(1)
                end
            end
            this.steps += Int32(1)
        end
        nothing
end


function cave(this::GDDungeonGenerator, fraction, brush, border)
        fraction = jAs(Float64, fraction)
        brush = jAs(Int32, brush)
        border = jAs(Int32, border)
        local margin::Int32 = Base.max((1 % Int32), border)
        if margin > jDivide((jSub(Base.min(this.width, this.height), (1 % Int32))), (2 % Int32))
            return
        end
        local target::Int32 = Base.min((this.width - (2 % Int32) * margin) * (this.height - (2 % Int32) * margin), jNarrow(Int32, jMath_round(jMul(Base.min((1 % Int32), fraction), jArrayLength(this.tiles)))))
        local frontier = jArrayLocal(Int32, jNewArray(Int32, jArrayLength(this.tiles), Int32(0)))
        local queued = jArrayLocal(Bool, jNewArray(Bool, jArrayLength(this.tiles), false))
        local center::Int32 = jDivide(this.height, (2 % Int32)) * this.width + jDivide(this.width, (2 % Int32))
        local head::Int32 = center
        frontier[(0 % Int32) + 1] = head
        queued[head + 1] = true
        local active::Int32 = (1 % Int32)
        local carved::Int32 = (0 % Int32)
        local retraced::Int32 = (0 % Int32)
        local directions = jArrayLocal(Int32, Int32[(1 % Int32), -(1 % Int32), this.width, -this.width])
        local size::Int32 = Base.max((1 % Int32), Base.min(brush, Base.min(this.width, this.height)))
        while carved < target && active > (0 % Int32)
            if retraced >= size * (4 % Int32)
                local index::Int32 = AllBinary.nextInt(this.random_pGDDungeonGenerator, active)
                head = frontier[index + 1]
                frontier[index + 1] = frontier[(active -= Int32(1)) + 1]
                if this.tiles[head + 1] != (0 % Int32)
                    continue
                end
                this.restarts += Int32(1)
            end
            local previous::Int32 = carved
            local x::Int32 = head % this.width
            local y::Int32 = jDivide(head, this.width)
            let
                local row::Int32 = Base.max(margin, y - jDivide(size, (2 % Int32)))
                while row < Base.min(this.height - margin, y + jDivide((size + (1 % Int32)), (2 % Int32)))
                let
                    local col::Int32 = Base.max(margin, x - jDivide(size, (2 % Int32)))
                    while col < Base.min(this.width - margin, x + jDivide((size + (1 % Int32)), (2 % Int32)))
                    local cell::Int32 = row * this.width + col
                    if this.tiles[cell + 1] != (0 % Int32)
                        @goto jNext13
                    end
                    this.tiles[cell + 1] = staticGet_FLOOR(GDDungeonGenerator)
                    carved += Int32(1)
                    for delta in jIterable(directions)
                        local next::Int32 = cell + delta
                        local nx::Int32 = next % this.width
                        local ny::Int32 = jDivide(next, this.width)
                        if !queued[next + 1] && this.tiles[next + 1] == (0 % Int32) && nx >= margin && nx < this.width - margin && ny >= margin && ny < this.height - margin
                            frontier[(let old = active; active += Int32(1); old end) + 1] = next
                            queued[next + 1] = true
                        end
                    end
                        @label jNext13
                        col += Int32(1)
                    end
                end
                    row += Int32(1)
                end
            end
            this.steps += Int32(1)
            retraced = (previous == carved ? retraced + (1 % Int32) : (0 % Int32))
            next = head + directions[AllBinary.nextInt(this.random_pGDDungeonGenerator, (4 % Int32)) + 1]
            if next % this.width < margin || next % this.width >= this.width - margin || jDivide(next, this.width) < margin || jDivide(next, this.width) >= this.height - margin
                head = center
                this.restarts += Int32(1)
            else
                head = next
            end
        end
        nothing
end


function neighbors(this::GDDungeonGenerator, cell)
        cell = jAs(Int32, cell)
        local count::Int32 = (0 % Int32)
        let
            local dy::Int32 = -(1 % Int32)
            while dy <= (1 % Int32)
            let
                local dx::Int32 = -(1 % Int32)
                while dx <= (1 % Int32)
                local x::Int32 = cell % this.width + dx
                local y::Int32 = jDivide(cell, this.width) + dy
                if (dx == (0 % Int32) && dy == (0 % Int32)) || x < (0 % Int32) || y < (0 % Int32) || x >= this.width || y >= this.height
                    @goto jNext16
                end
                local adjacent::Int32 = this.tiles[y * this.width + x + 1]
                if adjacent != (0 % Int32)
                    count += Int32(1)
                end
                    @label jNext16
                    dx += Int32(1)
                end
            end
                dy += Int32(1)
            end
        end
        return count
end


function entrance(this::GDDungeonGenerator, cell)
        cell = jAs(Int32, cell)
        return this.tiles[cell + 1] == staticGet_CORRIDOR(GDDungeonGenerator) && (this.tiles[cell - (1 % Int32) + 1] > (0 % Int32) || this.tiles[cell + (1 % Int32) + 1] > (0 % Int32) || this.tiles[cell - this.width + 1] > (0 % Int32) || this.tiles[cell + this.width + 1] > (0 % Int32))
end


function enabled(::Type{GDDungeonGenerator}, value)
        return jEqualsIgnoreCase("yes", value) || jEqualsIgnoreCase("true", value) || ("1" == value)
end


function generate(::Type{GDDungeonGenerator}, call::jOverloadType(:GDInstruction), cave, objects::jOverloadType(:HashMap), images::jOverloadType(:HashMap))
        local tile::Int32 = jNarrow(Int32, AllBinary.n(call, (1 % Int32)))
        local width::Int32 = jNarrow(Int32, AllBinary.n(call, (2 % Int32)))
        local height::Int32 = jNarrow(Int32, AllBinary.n(call, (3 % Int32)))
        if tile <= (0 % Int32) || width < (3 % Int32) || height < (3 % Int32) || width > jDivide(staticGet_MAX_CELLS(GDDungeonGenerator), height) || tile > jDivide(staticGet_MAX_VALUE(Integer), Base.max(width, height))
            return false
        end
        local map = AllBinary.newGDDungeonGenerator(width, height, call.state.instanceRandom)
        local layer = AllBinary.unquote(GDInstructionOperands, AllBinary.p(call, (cave ? (6 % Int32) : (8 % Int32))))
        local clear::Bool = AllBinary.enabled(GDDungeonGenerator, AllBinary.p(call, (cave ? (11 % Int32) : (19 % Int32))))
        local floor = AllBinary.p(call, (5 % Int32))
        local wall = AllBinary.p(call, (cave ? (12 % Int32) : (20 % Int32)))
        if !AllBinary.containsKey(objects, floor) || (!cave && !AllBinary.containsKey(objects, AllBinary.p(call, (6 % Int32))))
            return false
        end
        if cave
            AllBinary.cave(map, AllBinary.n(call, (8 % Int32)), jNarrow(Int32, AllBinary.n(call, (9 % Int32))), jNarrow(Int32, AllBinary.n(call, (10 % Int32))))
        else
            AllBinary.rooms(map, jNarrow(Int32, AllBinary.n(call, (7 % Int32))), jNarrow(Int32, AllBinary.n(call, (9 % Int32))), jNarrow(Int32, AllBinary.n(call, (10 % Int32))), jNarrow(Int32, AllBinary.n(call, (11 % Int32))), jNarrow(Int32, AllBinary.n(call, (12 % Int32))), jNarrow(Int32, AllBinary.n(call, (15 % Int32))), jNarrow(Int32, AllBinary.n(call, (17 % Int32))), AllBinary.enabled(GDDungeonGenerator, AllBinary.p(call, (16 % Int32))), jNarrow(Int32, AllBinary.n(call, (18 % Int32))))
        end
        AllBinary.set(call.variables, call.scene, "__DungeonGenerator.StepsTaken", map.steps)
        AllBinary.set(call.variables, call.scene, "__DungeonGenerator.WalkerRestarts", map.restarts)
        local state = call.state
        if AllBinary.add(state.dungeonLayers, layer)
            AllBinary.centerWorldView(state, layer, jDivide((jSub(width * tile, AllBinary.SceneWindowWidth(call.util))), (2 % Int32)), jDivide((jSub(height * tile, AllBinary.SceneWindowHeight(call.util))), (2 % Int32)))
            local preview::Float64 = AllBinary.numericVariable(call, call.scene, "ZoomTarget")
            if preview > 0.0
                AllBinary.setCameraZoom(state, layer, preview)
            end
        end
        let
            local i::Int32 = (0 % Int32)
            while i < AllBinary.size(map.rooms)
            local bounds = jArrayLocal(Int32, AllBinary.get(map.rooms, i))
            local room = AllBinary.place(GDDungeonGenerator, state, AllBinary.get(objects, floor), AllBinary.get(images, floor), layer, tile * bounds[(0 % Int32) + 1], tile * bounds[(1 % Int32) + 1], tile * bounds[(2 % Int32) + 1], tile * bounds[(3 % Int32) + 1])
            AllBinary.set(state.variables, room.gdObject, "__DungeonGenerator.RoomID", i + (1 % Int32))
            AllBinary.set(state.variables, room.gdObject, "__DungeonGenerator.RoomWidth", bounds[(2 % Int32) + 1])
            AllBinary.set(state.variables, room.gdObject, "__DungeonGenerator.RoomHeight", bounds[(3 % Int32) + 1])
            AllBinary.set(state.variables, room.gdObject, "__DungeonGenerator.Visited", true)
                i += Int32(1)
            end
        end
        let
            local cell::Int32 = (0 % Int32)
            while cell < jArrayLength(map.tiles)
            local kind::Int32 = map.tiles[cell + 1]
            if kind > (0 % Int32)
                @goto jNext18
            end
            local name = nothing
            if kind == staticGet_FLOOR(GDDungeonGenerator)
                name = floor
            elseif kind == staticGet_CORRIDOR(GDDungeonGenerator)
                name = AllBinary.p(call, (6 % Int32))
            elseif AllBinary.containsKey(objects, wall) && AllBinary.neighbors(map, cell) != (0 % Int32)
                name = wall
            elseif !clear && AllBinary.containsKey(objects, AllBinary.p(call, (4 % Int32)))
                name = AllBinary.p(call, (4 % Int32))
            else
                @goto jNext18
            end
            local item = AllBinary.place(GDDungeonGenerator, state, AllBinary.get(objects, name), AllBinary.get(images, name), layer, tile * (cell % width), tile * (jDivide(cell, width)), tile, tile)
            if kind == staticGet_CORRIDOR(GDDungeonGenerator)
                AllBinary.set(state.variables, item.gdObject, "__DungeonGenerator.IsRoomEntrance", (AllBinary.entrance(map, cell) ? (1 % Int32) : (0 % Int32)))
            elseif kind == staticGet_FLOOR(GDDungeonGenerator) && AllBinary.enabled(GDDungeonGenerator, AllBinary.p(call, (13 % Int32)))
                AllBinary.set(state.variables, item.gdObject, "__DungeonGenerator.Neighbors", AllBinary.neighbors(map, cell))
            end
                @label jNext18
                cell += Int32(1)
            end
        end
        return true
end


function place(::Type{GDDungeonGenerator}, state::jOverloadType(:GDInstructionState), factory::jOverloadType(:GDExtensionObjectList), image, layer, x, y, width, height)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        local item = AllBinary.createSized(factory, state, x, y, layer, width, height, (Base.isempty(image) ? staticGet_NO_SHARED_FRAME(GDObject) : AllBinary.worldImage(state, image)))
        AllBinary.setTextGeometry(item, width, height)
        item.viewZoom = AllBinary.cameraZoom(state, layer)
        item.viewOriginX = AllBinary.cameraLeft(state, layer)
        item.viewOriginY = AllBinary.cameraTop(state, layer)
        return item
end

