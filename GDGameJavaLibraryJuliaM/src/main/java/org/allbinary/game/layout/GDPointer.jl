# Generated Code Do Not Modify
# package org.allbinary.game.layout

mutable struct GDPointer <: JObject
    visible_pGDPointer::Bool
    latestButton_pGDPointer::Int32
    rightPresses_pGDPointer::Int32
    GDPointer() = new(false, Int32(0), Int32(0))
end

const GDPointer_instanceValue = Ref{Any}(nothing)
const GDPointer_instanceSet = Ref(false)
function staticGet_instance(::Type{GDPointer})
    initializeJavaClass(GDPointer)
    if !GDPointer_instanceSet[]
        GDPointer_instanceSet[] = true
        GDPointer_instanceValue[] = AllBinary.newGDPointer()
    end
    GDPointer_instanceValue[]
end
function staticSet_instance(::Type{GDPointer}, value)
    initializeJavaClass(GDPointer)
    GDPointer_instanceSet[] = true
    GDPointer_instanceValue[] = value
end
const GDPointer_javaInit = JClassInit()
function initializeJavaClass(::Type{GDPointer})
    GDPointer_javaInit.state[] == 2 && return nothing
    jInitialize!(GDPointer_javaInit, GDPointer) do
        GDPointer_instanceValue[] = nothing
        GDPointer_instanceSet[] = true
        GDPointer_instanceValue[] = AllBinary.newGDPointer()
    end
    nothing
end


function initFieldsGDPointer(this::GDPointer)
    this.visible_pGDPointer = true
    this.latestButton_pGDPointer = (1 % Int32)
    
    nothing
end

function initGDPointer(this::GDPointer)
    initFieldsGDPointer(this)
end

function newGDPointer()
    initializeJavaClass(GDPointer)
    this = GDPointer()
    initGDPointer(this)
    this
end


function watchButtons(this::GDPointer)
        nothing
        nothing
end


function recordButton(this::GDPointer, button)
        if button == (3 % Int32)
            this.rightPresses_pGDPointer = this.rightPresses_pGDPointer + (1 % Int32)
        end
        this.latestButton_pGDPointer = button
        nothing
end


function rightPresses(this::GDPointer)
        return this.rightPresses_pGDPointer
end


function latestButton(this::GDPointer)
        return this.latestButton_pGDPointer
end


function getInstance(::Type{GDPointer})
        initializeJavaClass(GDPointer)
        return staticGet_instance(GDPointer)
end


function install(::Type{GDPointer}, pointer::jOverloadType(:GDPointer))
        initializeJavaClass(GDPointer)
        staticSet_instance(GDPointer, pointer)
        nothing
end


function setVisible(this::GDPointer, show)
        if this.visible_pGDPointer != show
            this.visible_pGDPointer = show
            AllBinary.updateCursor(this, show)
        end
        nothing
end


function updateCursor(this::GDPointer, show)
        nothing
        nothing
end

