# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import java.util.HashMap
# java-import javax.microedition.lcdui.Image

# A single optional animation binding per live layer. 
mutable struct GDSkeletalSprite <: JObject
    fractionalMillis_pGDSkeletalSprite::Float64
    horizontalAnchor::Float32
    verticalAnchor::Float32
    GDSkeletalSprite() = new(0.0, 0.0f0, 0.0f0)
end

const GDSkeletalSprite_EMPTYValue = Ref{Any}(nothing)
const GDSkeletalSprite_EMPTYSet = Ref(false)
function staticGet_EMPTY(::Type{GDSkeletalSprite})
    initializeJavaClass(GDSkeletalSprite)
    if !GDSkeletalSprite_EMPTYSet[]
        GDSkeletalSprite_EMPTYSet[] = true
        GDSkeletalSprite_EMPTYValue[] = AllBinary.newGDSkeletalSprite()
    end
    GDSkeletalSprite_EMPTYValue[]
end
function staticSet_EMPTY(::Type{GDSkeletalSprite}, value)
    initializeJavaClass(GDSkeletalSprite)
    GDSkeletalSprite_EMPTYSet[] = true
    GDSkeletalSprite_EMPTYValue[] = value
end
const GDSkeletalSprite_FACTORIESValue = Ref{Any}(nothing)
const GDSkeletalSprite_FACTORIESSet = Ref(false)
function staticGet_FACTORIES(::Type{GDSkeletalSprite})
    initializeJavaClass(GDSkeletalSprite)
    if !GDSkeletalSprite_FACTORIESSet[]
        GDSkeletalSprite_FACTORIESSet[] = true
        GDSkeletalSprite_FACTORIESValue[] = AllBinary.newHashMap()
    end
    GDSkeletalSprite_FACTORIESValue[]
end
function staticSet_FACTORIES(::Type{GDSkeletalSprite}, value)
    initializeJavaClass(GDSkeletalSprite)
    GDSkeletalSprite_FACTORIESSet[] = true
    GDSkeletalSprite_FACTORIESValue[] = value
end
const GDSkeletalSprite_javaInit = JClassInit()
function initializeJavaClass(::Type{GDSkeletalSprite})
    GDSkeletalSprite_javaInit.state[] == 2 && return nothing
    jInitialize!(GDSkeletalSprite_javaInit, GDSkeletalSprite) do
        GDSkeletalSprite_EMPTYValue[] = nothing
        GDSkeletalSprite_EMPTYSet[] = true
        GDSkeletalSprite_FACTORIESValue[] = nothing
        GDSkeletalSprite_FACTORIESSet[] = true
        GDSkeletalSprite_EMPTYValue[] = AllBinary.newGDSkeletalSprite()
        GDSkeletalSprite_FACTORIESValue[] = AllBinary.newHashMap()
    end
    nothing
end


function initFieldsGDSkeletalSprite(this::GDSkeletalSprite)
    
    
    
    nothing
end

function initGDSkeletalSprite(this::GDSkeletalSprite)
    initFieldsGDSkeletalSprite(this)
end

function newGDSkeletalSprite()
    initializeJavaClass(GDSkeletalSprite)
    this = GDSkeletalSprite()
    initGDSkeletalSprite(this)
    this
end


function offsetX(this::GDSkeletalSprite, width)
        width = jAs(Int32, width)
        return jAs(Int32, jMath_round(Float32(width) * this.horizontalAnchor))
end


function offsetY(this::GDSkeletalSprite, height)
        height = jAs(Int32, height)
        return jAs(Int32, jMath_round(Float32(height) * this.verticalAnchor))
end


function scaledMillis(this::GDSkeletalSprite, elapsed, speed)
        elapsed = jAs(Int64, elapsed)
        speed = jAs(Float32, speed)
        if elapsed <= Int64(0) || speed == 0.0f0
            return Int64(0)
        end
        local scaled::Float64 = jAdd(this.fractionalMillis_pGDSkeletalSprite, jMul(elapsed, Base.abs(Float64(speed))))
        local whole::Int64 = jToInt64(scaled)
        this.fractionalMillis_pGDSkeletalSprite = scaled - Float64(whole)
        return whole
end


function register(::Type{GDSkeletalSprite}, key, factory::jOverloadType(:Factory))
        initializeJavaClass(GDSkeletalSprite)
        AllBinary.put(staticGet_FACTORIES(GDSkeletalSprite), key, factory)
        nothing
end


function update(::Type{GDSkeletalSprite}, layer::jOverloadType(:GDGameLayer), key, millis)
        initializeJavaClass(GDSkeletalSprite)
        millis = jAs(Int64, millis)
        if layer.skeleton == staticGet_EMPTY(GDSkeletalSprite)
            local factory = AllBinary.get(staticGet_FACTORIES(GDSkeletalSprite), key)
            if factory === nothing
                throw(jNewException("IllegalStateException", jstr("Missing skeletal sprite factory ") * jstr(key)))
            end
            local width::Int32 = layer.gdObject.width
            local height::Int32 = layer.gdObject.height
            if width <= (0 % Int32) || height <= (0 % Int32)
                return
            end
            layer.skeleton = AllBinary.create(factory, width, height)
        end
        local clip = AllBinary.getAnimationFromIndex(layer.gdObject, layer.gdObject.animation)
        AllBinary.setMixDuration(layer.skeleton, layer.gdObject.animationMixingDuration)
        local pixels = jArrayLocal(Int32, AllBinary.advance(layer.skeleton, clip, (layer.animationPaused ? (0 % Int32) : AllBinary.scaledMillis(layer.skeleton, millis, layer.gdObject.timeScale))))
        if jArrayLength(pixels) != (0 % Int32)
            if jArrayLength(layer.worldImage) == (0 % Int32)
                local first = AllBinary.createRGBImage(Image, pixels, layer.gdObject.width, layer.gdObject.height, true)
                layer.worldImage = Any[AllBinary.newGDWorldImage(first)]
            end
            AllBinary.setFrame(layer.worldImage[(0 % Int32) + 1], pixels)
        end
        nothing
end


function setMixDuration(this::GDSkeletalSprite, seconds)
        nothing
        nothing
end


function advance(this::GDSkeletalSprite, clip, millis)
        return jNewArray(Int32, (0 % Int32), Int32(0))
end

mutable struct Factory <: JObject
    Factory() = new()
end


function initFieldsFactory(this::Factory)
    nothing
end

function initFactory(this::Factory)
    initFieldsFactory(this)
end

function newFactory()
    this = Factory()
    initFactory(this)
    this
end
    

function create(this::Factory, width, height)
            return staticGet_EMPTY(GDSkeletalSprite)
end

mutable struct Texture <: JObject
    width::Int32
    height::Int32
    pixels::Any
    Texture() = new(Int32(0), Int32(0), nothing)
end


function initFieldsTexture(this::Texture)
        
        
        
    nothing
end
    

function initTexture(this::Texture, asset)
        initFieldsTexture(this)
            local source = AllBinary.load(GDWorldImage, asset)
            this.width = AllBinary.getWidth(source)
            this.height = AllBinary.getHeight(source)
            this.pixels = jNewArray(Int32, this.width * this.height, Int32(0))
            AllBinary.getRGB(source, this.pixels, (0 % Int32), this.width, (0 % Int32), (0 % Int32), this.width, this.height)
        nothing
end

function newTexture(asset)
    initializeJavaClass(Texture)
    this = Texture()
    initTexture(this, asset)
    this
end

