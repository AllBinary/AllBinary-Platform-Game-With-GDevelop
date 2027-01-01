# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
mutable struct GDPreview <: JObject
    GDPreview() = new()
end

const GDPreview_serviceValue = Ref{Any}(nothing)
const GDPreview_serviceSet = Ref(false)
function staticGet_service(::Type{GDPreview})
    initializeJavaClass(GDPreview)
    if !GDPreview_serviceSet[]
        GDPreview_serviceSet[] = true
        GDPreview_serviceValue[] = AllBinary.newGDPreview()
    end
    GDPreview_serviceValue[]
end
function staticSet_service(::Type{GDPreview}, value)
    initializeJavaClass(GDPreview)
    GDPreview_serviceSet[] = true
    GDPreview_serviceValue[] = value
end
const GDPreview_javaInit = JClassInit()
function initializeJavaClass(::Type{GDPreview})
    GDPreview_javaInit.state[] == 2 && return nothing
    jInitialize!(GDPreview_javaInit, GDPreview) do
        GDPreview_serviceValue[] = nothing
        GDPreview_serviceSet[] = true
        GDPreview_serviceValue[] = AllBinary.newGDPreview()
    end
    nothing
end


function initFieldsGDPreview(this::GDPreview)
    nothing
end

function initGDPreview(this::GDPreview)
    initFieldsGDPreview(this)
end

function newGDPreview()
    initializeJavaClass(GDPreview)
    this = GDPreview()
    initGDPreview(this)
    this
end


function install(::Type{GDPreview}, service::jOverloadType(:GDPreview))
        initializeJavaClass(GDPreview)
        staticSet_service(GDPreview, service)
        nothing
end


function getInstance(::Type{GDPreview})
        initializeJavaClass(GDPreview)
        return staticGet_service(GDPreview)
end


function load(this::GDPreview, path)
        nothing
        nothing
end


function show(this::GDPreview)
        nothing
        nothing
end


function show(this::GDPreview, path, text)
        nothing
        nothing
end

