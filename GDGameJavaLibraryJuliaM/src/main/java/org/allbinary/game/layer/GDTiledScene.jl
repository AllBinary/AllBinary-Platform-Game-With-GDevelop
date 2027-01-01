# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.HashMap
# java-import java.util.Arrays
# java-import javax.microedition.lcdui.Image

# Projects the imported Tiled layers and per-cell animation sequences. 
mutable struct GDTiledScene <: JObject
    maps_pGDTiledScene::Any
    atlas_pGDTiledScene::Any
    frame_pGDTiledScene::Any
    stride_pGDTiledScene::Int32
    width_pGDTiledScene::Int32
    height_pGDTiledScene::Int32
    fps_pGDTiledScene::Float64
    elapsed_pGDTiledScene::Float64
    lastIndex_pGDTiledScene::Int32
    lastMode_pGDTiledScene::Any
    lastFile_pGDTiledScene::Any
    lastFrame_pGDTiledScene::Int32
    tick::Int32
    file::Any
    mode::Any
    index::Int32
    speed::Float64
    GDTiledScene() = new(nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), 0.0, 0.0, Int32(0), nothing, nothing, Int32(0), Int32(0), nothing, nothing, Int32(0), 0.0)
end

const GDTiledScene_EMPTYValue = Ref{Any}(nothing)
const GDTiledScene_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDTiledScene})
    initializeJavaClass(GDTiledScene)
    if !GDTiledScene_EMPTYSet[]
        GDTiledScene_EMPTYSet[] = true
        GDTiledScene_EMPTYValue[] = AllBinary.newGDTiledScene()
    end
    GDTiledScene_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDTiledScene}, value)
    initializeJavaClass(GDTiledScene)
    GDTiledScene_EMPTYSet[] = true
    GDTiledScene_EMPTYValue[] = value
end
const GDTiledScene_javaInit = JClassInit()
function initializeJavaClass(::Type{GDTiledScene})
    GDTiledScene_javaInit.state[] == 2 && return nothing
    jInitialize!(GDTiledScene_javaInit, GDTiledScene) do
        GDTiledScene_EMPTYValue[] = nothing
        GDTiledScene_EMPTYSet[] = true
        GDTiledScene_EMPTYValue[] = AllBinary.newGDTiledScene()
    end
    nothing
end


function initFieldsGDTiledScene(this::GDTiledScene)
    this.maps_pGDTiledScene = AllBinary.newHashMap()
    this.atlas_pGDTiledScene = jNewArray(Int32, (0 % Int32), Int32(0))
    this.frame_pGDTiledScene = jNewArray(Int32, (0 % Int32), Int32(0))
    
    
    
    
    
    this.lastIndex_pGDTiledScene = -(1 % Int32)
    this.lastMode_pGDTiledScene = ""
    this.lastFile_pGDTiledScene = ""
    this.lastFrame_pGDTiledScene = -(1 % Int32)
    
    this.file = ""
    this.mode = ""
    
    
    nothing
end


function initGDTiledScene(this::GDTiledScene)
        initFieldsGDTiledScene(this)
        nothing
        nothing
end

function newGDTiledScene()
    initializeJavaClass(GDTiledScene)
    this = GDTiledScene()
    initGDTiledScene(this)
    this
end


function initGDTiledScene(this::GDTiledScene, file, mode, index, fps, speed)
        fps = jAs(Float64, fps)
        speed = jAs(Float64, speed)
        initFieldsGDTiledScene(this)
        this.file = file
        this.mode = mode
        this.index = index
        this.fps_pGDTiledScene = fps
        this.speed = speed
        nothing
end

function newGDTiledScene(file, mode, index, fps, speed)
    initializeJavaClass(GDTiledScene)
    this = GDTiledScene()
    initGDTiledScene(this, file, mode, index, fps, speed)
    this
end


function add(this::GDTiledScene, file, texture, w, h, tileSize, animated, layers)
        w = jAs(Int32, w)
        h = jAs(Int32, h)
        tileSize = jAs(Int32, tileSize)
        if jArrayLength(this.atlas_pGDTiledScene) == (0 % Int32)
            local source = AllBinary.load(GDWorldImage, texture)
            this.stride_pGDTiledScene = AllBinary.getWidth(source)
            this.atlas_pGDTiledScene = jNewArray(Int32, jMul(this.stride_pGDTiledScene, AllBinary.getHeight(source)), Int32(0))
            AllBinary.getRGB(source, this.atlas_pGDTiledScene, (0 % Int32), this.stride_pGDTiledScene, (0 % Int32), (0 % Int32), this.stride_pGDTiledScene, AllBinary.getHeight(source))
            this.width_pGDTiledScene = w
            this.height_pGDTiledScene = h
            this.frame_pGDTiledScene = jNewArray(Int32, w * h, Int32(0))
        end
        if this.width_pGDTiledScene != w || this.height_pGDTiledScene != h
            throw(jNewException("IllegalArgumentException", jstr("Inconsistent map size ") * jstr(file)))
        end
        AllBinary.put(this.maps_pGDTiledScene, file, AllBinary.newMapData(tileSize, animated, layers))
        nothing
end


function update(this::GDTiledScene, image::jOverloadType(:GDWorldImage), milliseconds)
        milliseconds = jAs(Int64, milliseconds)
        local map = AllBinary.get(this.maps_pGDTiledScene, this.file)
        if map === nothing
            throw(jNewException("IllegalArgumentException", jstr("Unknown Tiled map ") * jstr(this.file)))
        end
        if map.animated && this.speed > 0.0 && this.fps_pGDTiledScene > 0.0
            this.elapsed_pGDTiledScene += Float64(milliseconds) * 0.001 * this.fps_pGDTiledScene * this.speed
            local frames::Int32 = (jToInt32(this.elapsed_pGDTiledScene) % Int32)
            this.tick += frames
            this.elapsed_pGDTiledScene -= Float64(frames)
        end
        if this.tick == this.lastFrame_pGDTiledScene && this.index == this.lastIndex_pGDTiledScene && (this.mode == this.lastMode_pGDTiledScene) && (this.file == this.lastFile_pGDTiledScene)
            return
        end
        AllBinary.fill(Arrays, this.frame_pGDTiledScene, (0 % Int32))
        let
            local i::Int32 = (0 % Int32)
            while i < jArrayLength(map.layers)
            local layer = jArrayLocal(Int32, map.layers[i + 1])
            if (("index" == this.mode) ? i != this.index : ("visible" == this.mode) && layer[(0 % Int32) + 1] == (0 % Int32))
                @goto jNext3
            end
            local size::Int32 = map.tileSize
            local offset::Int32 = (1 % Int32)
            while offset < jArrayLength(layer)
                local x::Int32 = layer[(let old = offset; offset += Int32(1); old end) + 1]
                local y::Int32 = layer[(let old = offset; offset += Int32(1); old end) + 1]
                local flags::Int32 = layer[(let old = offset; offset += Int32(1); old end) + 1]
                local count::Int32 = layer[(let old = offset; offset += Int32(1); old end) + 1]
                local sample::Int32 = jAdd(offset, jMul(jMath_floorMod(this.tick, count), (2 % Int32)))
                local u::Int32 = layer[sample + 1]
                local v::Int32 = layer[sample + (1 % Int32) + 1]
                offset += count * (2 % Int32)
                let
                    local dy::Int32 = (0 % Int32)
                    while dy < size
                    if y + dy < (0 % Int32) || y + dy >= this.height_pGDTiledScene
                        @goto jNext5
                    end
                    local iy::Int32 = ((flags & (2 % Int32)) == (0 % Int32) ? dy : size - (1 % Int32) - dy)
                    let
                        local dx::Int32 = (0 % Int32)
                        while dx < size
                        if x + dx < (0 % Int32) || x + dx >= this.width_pGDTiledScene
                            @goto jNext6
                        end
                        local ix::Int32 = ((flags & (4 % Int32)) == (0 % Int32) ? dx : size - (1 % Int32) - dx)
                        local pixel::Int32 = ((flags & (1 % Int32)) == (0 % Int32) ? this.atlas_pGDTiledScene[(v + iy) * this.stride_pGDTiledScene + u + ix + 1] : this.atlas_pGDTiledScene[(v + ix) * this.stride_pGDTiledScene + u + iy + 1])
                        if pixel >>> (24 % Int32) != (0 % Int32)
                            this.frame_pGDTiledScene[(y + dy) * this.width_pGDTiledScene + x + dx + 1] = pixel
                        end
                            @label jNext6
                            dx += Int32(1)
                        end
                    end
                        @label jNext5
                        dy += Int32(1)
                    end
                end
            end
                @label jNext3
                i += Int32(1)
            end
        end
        this.lastFrame_pGDTiledScene = this.tick
        this.lastIndex_pGDTiledScene = this.index
        this.lastMode_pGDTiledScene = this.mode
        this.lastFile_pGDTiledScene = this.file
        AllBinary.setFrame(image, this.frame_pGDTiledScene)
        nothing
end

mutable struct MapData <: JObject
    layers::Any
    animated::Bool
    tileSize::Int32
    MapData() = new(nothing, false, Int32(0))
end


function initFieldsMapData(this::MapData)
        
        
        
    nothing
end
    

function initMapData(this::MapData, tileSize, animated, layers)
        initFieldsMapData(this)
            this.tileSize = tileSize
            this.animated = animated
            this.layers = jNewArray(Any, jArrayLength(layers), nothing)
            let
                local i::Int32 = (0 % Int32)
                while i < jArrayLength(layers)
                local tokens = AllBinary.split(layers[i + 1], ",")
                this.layers[i + 1] = jNewArray(Int32, jArrayLength(tokens), Int32(0))
                let
                    local k::Int32 = (0 % Int32)
                    while k < jArrayLength(tokens)
                    let jA = this.layers[i + 1], jI = k; jA[jI + 1] = jParseInteger(Int32, tokens[k + 1]); end
                        k += Int32(1)
                    end
                end
                    i += Int32(1)
                end
            end
        nothing
end

function newMapData(tileSize, animated, layers)
    initializeJavaClass(MapData)
    this = MapData()
    initMapData(this, tileSize, animated, layers)
    this
end

