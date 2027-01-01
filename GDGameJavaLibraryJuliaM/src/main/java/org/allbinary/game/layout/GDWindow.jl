# Generated Code Do Not Modify
# package org.allbinary.game.layout

# Host capability to ask before the window of the program closes. A host without it closes at once. 
mutable struct GDWindow <: JObject
    GDWindow() = new()
end

const GDWindow_instanceValue = Ref{Any}(nothing)
const GDWindow_instanceSet = Ref(false)
function staticGet_instance(::Type{GDWindow})
    initializeJavaClass(GDWindow)
    if !GDWindow_instanceSet[]
        GDWindow_instanceSet[] = true
        GDWindow_instanceValue[] = AllBinary.newGDWindow()
    end
    GDWindow_instanceValue[]
end
function staticSet_instance(::Type{GDWindow}, value)
    initializeJavaClass(GDWindow)
    GDWindow_instanceSet[] = true
    GDWindow_instanceValue[] = value
end
const GDWindow_javaInit = JClassInit()
function initializeJavaClass(::Type{GDWindow})
    GDWindow_javaInit.state[] == 2 && return nothing
    jInitialize!(GDWindow_javaInit, GDWindow) do
        GDWindow_instanceValue[] = nothing
        GDWindow_instanceSet[] = true
        GDWindow_instanceValue[] = AllBinary.newGDWindow()
    end
    nothing
end


function initFieldsGDWindow(this::GDWindow)
    nothing
end

function initGDWindow(this::GDWindow)
    initFieldsGDWindow(this)
end

function newGDWindow()
    initializeJavaClass(GDWindow)
    this = GDWindow()
    initGDWindow(this)
    this
end


function getInstance(::Type{GDWindow})
        initializeJavaClass(GDWindow)
        return staticGet_instance(GDWindow)
end


function install(::Type{GDWindow}, window::jOverloadType(:GDWindow))
        initializeJavaClass(GDWindow)
        staticSet_instance(GDWindow, window)
        nothing
end


function watchClose(this::GDWindow)
        nothing
        nothing
end


function close(this::GDWindow)
        nothing
        nothing
end

