# Generated Code Do Not Modify
# package org.allbinary.game.layout

# Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
mutable struct GDClipboard <: JObject
    GDClipboard() = new()
end

const GDClipboard_instanceValue = Ref{Any}(nothing)
const GDClipboard_instanceSet = Ref(false)
function staticGet_instance(::Type{GDClipboard})
    initializeJavaClass(GDClipboard)
    if !GDClipboard_instanceSet[]
        GDClipboard_instanceSet[] = true
        GDClipboard_instanceValue[] = AllBinary.newGDClipboard()
    end
    GDClipboard_instanceValue[]
end
function staticSet_instance(::Type{GDClipboard}, value)
    initializeJavaClass(GDClipboard)
    GDClipboard_instanceSet[] = true
    GDClipboard_instanceValue[] = value
end
const GDClipboard_javaInit = JClassInit()
function initializeJavaClass(::Type{GDClipboard})
    GDClipboard_javaInit.state[] == 2 && return nothing
    jInitialize!(GDClipboard_javaInit, GDClipboard) do
        GDClipboard_instanceValue[] = nothing
        GDClipboard_instanceSet[] = true
        GDClipboard_instanceValue[] = AllBinary.newGDClipboard()
    end
    nothing
end


function initFieldsGDClipboard(this::GDClipboard)
    nothing
end

function initGDClipboard(this::GDClipboard)
    initFieldsGDClipboard(this)
end

function newGDClipboard()
    initializeJavaClass(GDClipboard)
    this = GDClipboard()
    initGDClipboard(this)
    this
end


function getInstance(::Type{GDClipboard})
        initializeJavaClass(GDClipboard)
        return staticGet_instance(GDClipboard)
end


function install(::Type{GDClipboard}, clipboard::jOverloadType(:GDClipboard))
        initializeJavaClass(GDClipboard)
        staticSet_instance(GDClipboard, clipboard)
        nothing
end


function watchPaste(this::GDClipboard)
        nothing
        nothing
end

