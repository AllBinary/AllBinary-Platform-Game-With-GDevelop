#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions
# java-import org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata
# java-import org.allbinary.gdevelop.project.GDProjectBehavior
# java-import org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
# java-import org.allbinary.logic.string.StringUtil

# extends GDBehaviorMetadata: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDPlatformExtension <: JObject
    NAMESPACE_SEP::Any
    GDPlatformExtension() = new(nothing)
end

const GDPlatformExtension_instanceValue = Ref{Any}(nothing)
const GDPlatformExtension_instanceSet = Ref(false)
function staticGet_instance(::Type{GDPlatformExtension})
    if !GDPlatformExtension_instanceSet[]
        GDPlatformExtension_instanceSet[] = true
        GDPlatformExtension_instanceValue[] = AllBinary.newGDPlatformExtension()
    end
    GDPlatformExtension_instanceValue[]
end
function staticSet_instance(::Type{GDPlatformExtension}, value)
    GDPlatformExtension_instanceSet[] = true
    GDPlatformExtension_instanceValue[] = value
end

function initFieldsGDPlatformExtension(this::GDPlatformExtension)
    this.NAMESPACE_SEP = "::"
    nothing
end


function getInstance(::Type{GDPlatformExtension})
        return staticGet_instance(GDPlatformExtension)
end


function initGDPlatformExtension(this::GDPlatformExtension)
        jInitBase(:GDBehaviorMetadata, this, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_NULL_GDBEHAVIOR(GDProjectBehavior), staticGet_NULL_GDBEHAVIORSHAREDDATA(GDProjectBehaviorsSharedData))
        initFieldsGDPlatformExtension(this)
        nothing
end

function newGDPlatformExtension()
    initializeJavaClass(GDPlatformExtension)
    this = GDPlatformExtension()
    initGDPlatformExtension(this)
    this
end

