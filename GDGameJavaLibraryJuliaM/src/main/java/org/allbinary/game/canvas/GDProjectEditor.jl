# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import javax.microedition.lcdui.Graphics

# Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
mutable struct GDProjectEditor <: JObject
    GDProjectEditor() = new()
end

const GDProjectEditor_serviceValue = Ref{Any}(nothing)
const GDProjectEditor_serviceSet = Ref(false)
function staticGet_service(::Type{GDProjectEditor})
    initializeJavaClass(GDProjectEditor)
    if !GDProjectEditor_serviceSet[]
        GDProjectEditor_serviceSet[] = true
        GDProjectEditor_serviceValue[] = AllBinary.newGDProjectEditor()
    end
    GDProjectEditor_serviceValue[]
end
function staticSet_service(::Type{GDProjectEditor}, value)
    initializeJavaClass(GDProjectEditor)
    GDProjectEditor_serviceSet[] = true
    GDProjectEditor_serviceValue[] = value
end
const GDProjectEditor_javaInit = JClassInit()
function initializeJavaClass(::Type{GDProjectEditor})
    GDProjectEditor_javaInit.state[] == 2 && return nothing
    jInitialize!(GDProjectEditor_javaInit, GDProjectEditor) do
        GDProjectEditor_serviceValue[] = nothing
        GDProjectEditor_serviceSet[] = true
        GDProjectEditor_serviceValue[] = AllBinary.newGDProjectEditor()
    end
    nothing
end


function initFieldsGDProjectEditor(this::GDProjectEditor)
    nothing
end

function initGDProjectEditor(this::GDProjectEditor)
    initFieldsGDProjectEditor(this)
end

function newGDProjectEditor()
    initializeJavaClass(GDProjectEditor)
    this = GDProjectEditor()
    initGDProjectEditor(this)
    this
end


function install(::Type{GDProjectEditor}, service::jOverloadType(:GDProjectEditor))
        initializeJavaClass(GDProjectEditor)
        staticSet_service(GDProjectEditor, service)
        nothing
end


function getInstance(::Type{GDProjectEditor})
        initializeJavaClass(GDProjectEditor)
        return staticGet_service(GDProjectEditor)
end


function run(this::GDProjectEditor, command, argument)
        return ""
end


function text(this::GDProjectEditor, part, row, key)
        return ""
end


function number(this::GDProjectEditor, part, row, key)
        return (0 % Int32)
end


function mayClose(this::GDProjectEditor)
        return true
end


function paintPart(this::GDProjectEditor, graphics::jOverloadType(:Graphics), part, x, y, width, height)
        nothing
        nothing
end

