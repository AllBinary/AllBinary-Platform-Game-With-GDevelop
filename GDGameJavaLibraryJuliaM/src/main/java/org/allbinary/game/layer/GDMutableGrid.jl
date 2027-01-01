# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.Arrays
# java-import javax.microedition.lcdui.Image

# One editable square-tile layer, with shared visual and platform state. 
mutable struct GDMutableGrid <: JObject
    columns_pGDMutableGrid::Int32
    rows_pGDMutableGrid::Int32
    size_pGDMutableGrid::Int32
    stride_pGDMutableGrid::Int32
    ids_pGDMutableGrid::Any
    source_pGDMutableGrid::Any
    picture_pGDMutableGrid::Any
    solid_pGDMutableGrid::Any
    bounds::Any
    GDMutableGrid() = new(Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, nothing, nothing, nothing)
end

const GDMutableGrid_EMPTYValue = Ref{Any}(nothing)
const GDMutableGrid_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDMutableGrid})
    initializeJavaClass(GDMutableGrid)
    if !GDMutableGrid_EMPTYSet[]
        GDMutableGrid_EMPTYSet[] = true
        GDMutableGrid_EMPTYValue[] = AllBinary.newGDMutableGrid()
    end
    GDMutableGrid_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDMutableGrid}, value)
    initializeJavaClass(GDMutableGrid)
    GDMutableGrid_EMPTYSet[] = true
    GDMutableGrid_EMPTYValue[] = value
end
const GDMutableGrid_javaInit = JClassInit()
function initializeJavaClass(::Type{GDMutableGrid})
    GDMutableGrid_javaInit.state[] == 2 && return nothing
    jInitialize!(GDMutableGrid_javaInit, GDMutableGrid) do
        GDMutableGrid_EMPTYValue[] = nothing
        GDMutableGrid_EMPTYSet[] = true
        GDMutableGrid_EMPTYValue[] = AllBinary.newGDMutableGrid()
    end
    nothing
end


function initFieldsGDMutableGrid(this::GDMutableGrid)
    
    
    
    
    this.ids_pGDMutableGrid = jNewArray(Int32, (0 % Int32), Int32(0))
    this.source_pGDMutableGrid = jNewArray(Int32, (0 % Int32), Int32(0))
    this.picture_pGDMutableGrid = jNewArray(Int32, (0 % Int32), Int32(0))
    this.solid_pGDMutableGrid = jNewArray(Bool, (0 % Int32), false)
    this.bounds = jNewArray(Int32, (0 % Int32), Int32(0))
    nothing
end


function initGDMutableGrid(this::GDMutableGrid)
        initFieldsGDMutableGrid(this)
        nothing
        nothing
end

function newGDMutableGrid()
    initializeJavaClass(GDMutableGrid)
    this = GDMutableGrid()
    initGDMutableGrid(this)
    this
end


function initGDMutableGrid(this::GDMutableGrid, map::jOverloadType(:GDGameLayer), resource, columns, rows, size, cells, collision)
        columns = jAs(Int32, columns)
        rows = jAs(Int32, rows)
        size = jAs(Int32, size)
        initFieldsGDMutableGrid(this)
        this.columns_pGDMutableGrid = columns
        this.rows_pGDMutableGrid = rows
        this.size_pGDMutableGrid = size
        local image = AllBinary.load(GDWorldImage, resource)
        this.stride_pGDMutableGrid = AllBinary.getWidth(image)
        this.source_pGDMutableGrid = jNewArray(Int32, jMul(this.stride_pGDMutableGrid, AllBinary.getHeight(image)), Int32(0))
        AllBinary.getRGB(image, this.source_pGDMutableGrid, (0 % Int32), this.stride_pGDMutableGrid, (0 % Int32), (0 % Int32), this.stride_pGDMutableGrid, AllBinary.getHeight(image))
        this.solid_pGDMutableGrid = jNewArray(Bool, jMul(jDivide(this.stride_pGDMutableGrid, size), (jDivide(AllBinary.getHeight(image), size))), false)
        for token in jIterable(jSplit(collision, ","))
            if !Base.isempty(jTrim(token))
                this.solid_pGDMutableGrid[jParseInteger(Int32, jTrim(token)) + 1] = true
            end
        end
        this.picture_pGDMutableGrid = jNewArray(Int32, columns * rows * size * size, Int32(0))
        local tokens = jSplit(cells, ",")
        if jArrayLength(tokens) != columns * rows
            throw(jNewException("IllegalArgumentException", "Bad grid length"))
        end
        this.ids_pGDMutableGrid = jNewArray(Int32, jArrayLength(tokens), Int32(0))
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(this.ids_pGDMutableGrid)
            let jA = this.ids_pGDMutableGrid, jI = i; jA[jI + 1] = jParseInteger(Int32, tokens[i + 1]); end
            AllBinary.copyCell(this, i)
                i += Int32(1)
            end
        end
        AllBinary.rebuild(this, map)
        nothing
end

function newGDMutableGrid(map::jOverloadType(:GDGameLayer), resource, columns, rows, size, cells, collision)
    initializeJavaClass(GDMutableGrid)
    this = GDMutableGrid()
    initGDMutableGrid(this, map, resource, columns, rows, size, cells, collision)
    this
end


function copyCell(this::GDMutableGrid, at)
        at = jAs(Int32, at)
        local id::Int32 = this.ids_pGDMutableGrid[at + 1]
        local across::Int32 = jDivide(this.stride_pGDMutableGrid, this.size_pGDMutableGrid)
        local from::Int32 = (jDivide(id, across) * this.stride_pGDMutableGrid + id % across) * this.size_pGDMutableGrid
        local width::Int32 = this.columns_pGDMutableGrid * this.size_pGDMutableGrid
        local to::Int32 = (jDivide(at, this.columns_pGDMutableGrid) * width + at % this.columns_pGDMutableGrid) * this.size_pGDMutableGrid
        let
            local y::Int32 = (0 % Int32)
            while y < this.size_pGDMutableGrid
            if id < (0 % Int32)
                AllBinary.fill(Arrays, this.picture_pGDMutableGrid, to + y * width, to + y * width + this.size_pGDMutableGrid, (0 % Int32))
            else
                jArraycopy(this.source_pGDMutableGrid, from + y * this.stride_pGDMutableGrid, this.picture_pGDMutableGrid, to + y * width, this.size_pGDMutableGrid)
            end
                y += Int32(1)
            end
        end
        nothing
end


function rebuild(this::GDMutableGrid, map::jOverloadType(:GDGameLayer))
        AllBinary.setFrame(map.worldImage[(0 % Int32) + 1], this.picture_pGDMutableGrid)
        local rectangles = jArrayLocal(Int32, jNewArray(Int32, jArrayLength(this.ids_pGDMutableGrid) * (4 % Int32), Int32(0)))
        local used::Int32 = (0 % Int32)
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(this.ids_pGDMutableGrid)
            local id::Int32 = this.ids_pGDMutableGrid[i + 1]
            if id < (0 % Int32) || !this.solid_pGDMutableGrid[id + 1]
                @goto jNext4
            end
            local x::Int32 = i % this.columns_pGDMutableGrid
            local y::Int32 = jDivide(i, this.columns_pGDMutableGrid)
            local left::Int32 = jDivide(jMul(x, map.gdObject.width), this.columns_pGDMutableGrid)
            local top::Int32 = jDivide(jMul(y, map.gdObject.height), this.rows_pGDMutableGrid)
            rectangles[(let old = used; used += Int32(1); old end) + 1] = left
            rectangles[(let old = used; used += Int32(1); old end) + 1] = top
            rectangles[(let old = used; used += Int32(1); old end) + 1] = jSub(jDivide(jMul((x + (1 % Int32)), map.gdObject.width), this.columns_pGDMutableGrid), left)
            rectangles[(let old = used; used += Int32(1); old end) + 1] = jSub(jDivide(jMul((y + (1 % Int32)), map.gdObject.height), this.rows_pGDMutableGrid), top)
                @label jNext4
                i += Int32(1)
            end
        end
        this.bounds = AllBinary.copyOf(Arrays, rectangles, used)
        map.tileSurfaces = AllBinary.copyOf(Arrays, this.bounds, jArrayLength(this.bounds))
        let
            local r::Int32 = (0 % Int32)
            while r < used
            map.tileSurfaces[r + (2 % Int32) + 1] = jCompound(jAdd, map.tileSurfaces[r + (2 % Int32) + 1], map.tileSurfaces[r + 1])
            map.tileSurfaces[r + (3 % Int32) + 1] = jCompound(jAdd, map.tileSurfaces[r + (3 % Int32) + 1], map.tileSurfaces[r + (1 % Int32) + 1])
                r += (4 % Int32)
            end
        end
        nothing
end


function at(this::GDMutableGrid, map::jOverloadType(:GDGameLayer), cursor::jOverloadType(:GDGameLayer))
        local x::Int32 = jSub(AllBinary.CenterX(cursor.gdObject), AllBinary.X(map.gdObject))
        local y::Int32 = jSub(AllBinary.CenterY(cursor.gdObject), AllBinary.Y(map.gdObject))
        if x < (0 % Int32) || y < (0 % Int32) || x >= map.gdObject.width || y >= map.gdObject.height
            return -(1 % Int32)
        end
        return jAs(Int32, jAdd(jMul((jDivide(y * this.rows_pGDMutableGrid, map.gdObject.height)), this.columns_pGDMutableGrid), jDivide(x * this.columns_pGDMutableGrid, map.gdObject.width)))
end


function id(this::GDMutableGrid, cell)
        return (cell < (0 % Int32) || cell >= jArrayLength(this.ids_pGDMutableGrid) ? -(1 % Int32) : this.ids_pGDMutableGrid[cell + 1])
end


function set(this::GDMutableGrid, map::jOverloadType(:GDGameLayer), cell, value)
        cell = jAs(Int32, cell)
        if cell < (0 % Int32) || cell >= jArrayLength(this.ids_pGDMutableGrid) || value < -(1 % Int32) || value >= jArrayLength(this.solid_pGDMutableGrid) || this.ids_pGDMutableGrid[cell + 1] == value
            return
        end
        this.ids_pGDMutableGrid[cell + 1] = value
        AllBinary.copyCell(this, cell)
        AllBinary.rebuild(this, map)
        nothing
end


function snap(this::GDMutableGrid, map::jOverloadType(:GDGameLayer), cursor::jOverloadType(:GDGameLayer), cell)
        cell = jAs(Int32, cell)
        if cell < (0 % Int32)
            return
        end
        local x::Int32 = jAdd(AllBinary.X(map.gdObject), jDivide(jMul(((2 % Int32) * (cell % this.columns_pGDMutableGrid) + (1 % Int32)), map.gdObject.width), ((2 % Int32) * this.columns_pGDMutableGrid)))
        local y::Int32 = jAdd(AllBinary.Y(map.gdObject), jDivide(jMul(((2 % Int32) * (jDivide(cell, this.columns_pGDMutableGrid)) + (1 % Int32)), map.gdObject.height), ((2 % Int32) * this.rows_pGDMutableGrid)))
        AllBinary.setPosition(cursor, jSub(x, jDivide(cursor.gdObject.width, (2 % Int32))), jSub(y, jDivide(cursor.gdObject.height, (2 % Int32))), AllBinary.getZP(cursor))
        AllBinary.updateGDObject(cursor, (0 % Int32))
        nothing
end

