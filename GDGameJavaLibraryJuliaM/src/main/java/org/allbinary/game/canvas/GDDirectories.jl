# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.logic.io.file.FileSystem

# Host capability for the synchronous, single-directory GDevelop action. 
mutable struct GDDirectories <: JObject
    GDDirectories() = new()
end

const GDDirectories_OKValue = Ref{Any}(nothing)
const GDDirectories_OKSet = Ref(false)
function staticGet_OK(::Type{GDDirectories})
    if !GDDirectories_OKSet[]
        GDDirectories_OKSet[] = true
        GDDirectories_OKValue[] = "ok"
    end
    GDDirectories_OKValue[]
end
function staticSet_OK(::Type{GDDirectories}, value)
    initializeJavaClass(GDDirectories)
    GDDirectories_OKSet[] = true
    GDDirectories_OKValue[] = value
end
const GDDirectories_ERRORValue = Ref{Any}(nothing)
const GDDirectories_ERRORSet = Ref(false)
function staticGet_ERROR(::Type{GDDirectories})
    if !GDDirectories_ERRORSet[]
        GDDirectories_ERRORSet[] = true
        GDDirectories_ERRORValue[] = "error"
    end
    GDDirectories_ERRORValue[]
end
function staticSet_ERROR(::Type{GDDirectories}, value)
    initializeJavaClass(GDDirectories)
    GDDirectories_ERRORSet[] = true
    GDDirectories_ERRORValue[] = value
end
const GDDirectories_serviceValue = Ref{Any}(nothing)
const GDDirectories_serviceSet = Ref(false)
function staticGet_service(::Type{GDDirectories})
    initializeJavaClass(GDDirectories)
    if !GDDirectories_serviceSet[]
        GDDirectories_serviceSet[] = true
        GDDirectories_serviceValue[] = AllBinary.newGDDirectories()
    end
    GDDirectories_serviceValue[]
end
function staticSet_service(::Type{GDDirectories}, value)
    initializeJavaClass(GDDirectories)
    GDDirectories_serviceSet[] = true
    GDDirectories_serviceValue[] = value
end
const GDDirectories_javaInit = JClassInit()
function initializeJavaClass(::Type{GDDirectories})
    GDDirectories_javaInit.state[] == 2 && return nothing
    jInitialize!(GDDirectories_javaInit, GDDirectories) do
        GDDirectories_OKValue[] = "ok"
        GDDirectories_OKSet[] = true
        GDDirectories_ERRORValue[] = "error"
        GDDirectories_ERRORSet[] = true
        GDDirectories_serviceValue[] = nothing
        GDDirectories_serviceSet[] = true
        GDDirectories_OKValue[] = "ok"
        GDDirectories_ERRORValue[] = "error"
        GDDirectories_serviceValue[] = AllBinary.newGDDirectories()
    end
    nothing
end


function initFieldsGDDirectories(this::GDDirectories)
    nothing
end

function initGDDirectories(this::GDDirectories)
    initFieldsGDDirectories(this)
end

function newGDDirectories()
    initializeJavaClass(GDDirectories)
    this = GDDirectories()
    initGDDirectories(this)
    this
end


function install(::Type{GDDirectories}, service::jOverloadType(:GDDirectories))
        initializeJavaClass(GDDirectories)
        staticSet_service(GDDirectories, service)
        nothing
end


function getInstance(::Type{GDDirectories})
        initializeJavaClass(GDDirectories)
        return staticGet_service(GDDirectories)
end


function desktopPath(this::GDDirectories)
        return AllBinary.DesktopPath(FileSystem)
end


function documentsPath(this::GDDirectories)
        return ""
end


function makeDirectory(this::GDDirectories, path)
        return false
end

