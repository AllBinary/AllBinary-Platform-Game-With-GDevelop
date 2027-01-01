# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.util.BasicArrayList

mutable struct GDCameraProjection <: JObject
    GDCameraProjection() = new()
end

const GDCameraProjection_instanceValue = Ref{Any}(nothing)
const GDCameraProjection_instanceSet = Ref(false)
function staticGet_instance(::Type{GDCameraProjection})
    initializeJavaClass(GDCameraProjection)
    if !GDCameraProjection_instanceSet[]
        GDCameraProjection_instanceSet[] = true
        GDCameraProjection_instanceValue[] = AllBinary.newGDCameraProjection()
    end
    GDCameraProjection_instanceValue[]
end
function staticSet_instance(::Type{GDCameraProjection}, value)
    initializeJavaClass(GDCameraProjection)
    GDCameraProjection_instanceSet[] = true
    GDCameraProjection_instanceValue[] = value
end
const GDCameraProjection_javaInit = JClassInit()
function initializeJavaClass(::Type{GDCameraProjection})
    GDCameraProjection_javaInit.state[] == 2 && return nothing
    jInitialize!(GDCameraProjection_javaInit, GDCameraProjection) do
        GDCameraProjection_instanceValue[] = nothing
        GDCameraProjection_instanceSet[] = true
        GDCameraProjection_instanceValue[] = AllBinary.newGDCameraProjection()
    end
    nothing
end


function initFieldsGDCameraProjection(this::GDCameraProjection)
    nothing
end

function initGDCameraProjection(this::GDCameraProjection)
    initFieldsGDCameraProjection(this)
end

function newGDCameraProjection()
    initializeJavaClass(GDCameraProjection)
    this = GDCameraProjection()
    initGDCameraProjection(this)
    this
end


function getInstance(::Type{GDCameraProjection})
        initializeJavaClass(GDCameraProjection)
        return staticGet_instance(GDCameraProjection)
end


function install(::Type{GDCameraProjection}, projection::jOverloadType(:GDCameraProjection))
        initializeJavaClass(GDCameraProjection)
        staticSet_instance(GDCameraProjection, projection)
        nothing
end


function prepareSprite(this::GDCameraProjection, animation::jOverloadType(:IndexedAnimation))
        nothing
        nothing
end


function beginOpacity(this::GDCameraProjection, graphics::jOverloadType(:Graphics), fraction)
        return 1.0f0
end


function endOpacity(this::GDCameraProjection, graphics::jOverloadType(:Graphics), previous)
        nothing
        nothing
end


function textBackdrop(this::GDCameraProjection, layer::jOverloadType(:GDGameLayer), resource)
        nothing
        nothing
end


function labelButtons(this::GDCameraProjection, buttons::jOverloadType(:BasicArrayList))
        nothing
        nothing
end


function beginLighting(this::GDCameraProjection, graphics::jOverloadType(:Graphics))
        return graphics
end


function finishLighting(this::GDCameraProjection, screen::jOverloadType(:Graphics), scene::jOverloadType(:Graphics))
        nothing
        nothing
end


function publishFrame(this::GDCameraProjection, scene::jOverloadType(:Graphics))
        nothing
        nothing
end


function readFrame(this::GDCameraProjection, graphics::jOverloadType(:Graphics), pixels, width, height)
        return false
end


function clipViewport(this::GDCameraProjection, graphics::jOverloadType(:Graphics), x, y, width, height)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        AllBinary.clipRect(graphics, x, y, width, height)
        return (0 % Int32)
end


function restoreViewport(this::GDCameraProjection, graphics::jOverloadType(:Graphics), saved, x, y, width, height)
        x = jAs(Int32, x)
        y = jAs(Int32, y)
        width = jAs(Int32, width)
        height = jAs(Int32, height)
        AllBinary.setClip(graphics, x, y, width, height)
        nothing
end


function viewport(this::GDCameraProjection, graphics::jOverloadType(:Graphics), x, y, scaleX, scaleY)
        return false
end


function supportsSliderRotation(this::GDCameraProjection)
        return false
end


function rotateSlider(this::GDCameraProjection, graphics::jOverloadType(:Graphics), zoom, angle, centerX, centerY)
        nothing
        nothing
end


function supportsWidthScale(this::GDCameraProjection)
        return false
end


function scaleWidth(this::GDCameraProjection, graphics::jOverloadType(:Graphics), widthScale, originX)
        return graphics
end


function reflect(this::GDCameraProjection, graphics::jOverloadType(:Graphics), zoom, y, height)
        zoom = jAs(Float64, zoom)
        AllBinary.transform(this, graphics, zoom)
        nothing
end


function transform(this::GDCameraProjection, graphics::jOverloadType(:Graphics), zoom)
        nothing
        nothing
end

