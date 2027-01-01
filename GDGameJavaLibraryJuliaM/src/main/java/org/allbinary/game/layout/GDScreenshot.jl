# Generated Code Do Not Modify
# package org.allbinary.game.layout
# java-import java.io.File

# Capture the game's published frame through the current rendering backend. 
mutable struct GDScreenshot <: JObject
    GDScreenshot() = new()
end

const GDScreenshot_backendValue = Ref{Any}(nothing)
const GDScreenshot_backendSet = Ref(false)
function staticGet_backend(::Type{GDScreenshot})
    initializeJavaClass(GDScreenshot)
    if !GDScreenshot_backendSet[]
        GDScreenshot_backendSet[] = true
        GDScreenshot_backendValue[] = AllBinary.newGDScreenshot()
    end
    GDScreenshot_backendValue[]
end
function staticSet_backend(::Type{GDScreenshot}, value)
    initializeJavaClass(GDScreenshot)
    GDScreenshot_backendSet[] = true
    GDScreenshot_backendValue[] = value
end
const GDScreenshot_javaInit = JClassInit()
function initializeJavaClass(::Type{GDScreenshot})
    GDScreenshot_javaInit.state[] == 2 && return nothing
    jInitialize!(GDScreenshot_javaInit, GDScreenshot) do
        GDScreenshot_backendValue[] = nothing
        GDScreenshot_backendSet[] = true
        GDScreenshot_backendValue[] = AllBinary.newGDScreenshot()
    end
    nothing
end


function initFieldsGDScreenshot(this::GDScreenshot)
    nothing
end

function initGDScreenshot(this::GDScreenshot)
    initFieldsGDScreenshot(this)
end

function newGDScreenshot()
    initializeJavaClass(GDScreenshot)
    this = GDScreenshot()
    initGDScreenshot(this)
    this
end


function install(::Type{GDScreenshot}, service::jOverloadType(:GDScreenshot))
        initializeJavaClass(GDScreenshot)
        staticSet_backend(GDScreenshot, service)
        nothing
end


function getInstance(::Type{GDScreenshot})
        initializeJavaClass(GDScreenshot)
        return staticGet_backend(GDScreenshot)
end


function desktopPath(this::GDScreenshot)
        return AllBinary.getPath(AllBinary.newFile(AllBinary.getProperty(System, "user.home"), "Desktop"))
end


function save(this::GDScreenshot, filename)
        throw(jNewException("UnsupportedOperationException", "No screenshot backend installed"))
        nothing
end

