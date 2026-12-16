#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.project
# java-import org.allbinary.logic.string.StringUtil

mutable struct GDProjectBehavior <: JObject
    type_::Any
    GDProjectBehavior() = new(nothing)
end

const GDProjectBehavior_NULL_GDBEHAVIORValue = Ref{Any}(nothing)
const GDProjectBehavior_NULL_GDBEHAVIORSet = Ref(false)
function staticGet_NULL_GDBEHAVIOR(::Type{GDProjectBehavior})
    if !GDProjectBehavior_NULL_GDBEHAVIORSet[]
        GDProjectBehavior_NULL_GDBEHAVIORSet[] = true
        GDProjectBehavior_NULL_GDBEHAVIORValue[] = AllBinary.newGDProjectBehavior(AllBinary.getInstance(StringUtil).NULL_STRING)
    end
    GDProjectBehavior_NULL_GDBEHAVIORValue[]
end
function staticSet_NULL_GDBEHAVIOR(::Type{GDProjectBehavior}, value)
    GDProjectBehavior_NULL_GDBEHAVIORSet[] = true
    GDProjectBehavior_NULL_GDBEHAVIORValue[] = value
end

function initFieldsGDProjectBehavior(this::GDProjectBehavior)
    
    nothing
end


function initGDProjectBehavior(this::GDProjectBehavior, type_)
        initFieldsGDProjectBehavior(this)
        this.type_ = type_
        nothing
end

function newGDProjectBehavior(type_)
    initializeJavaClass(GDProjectBehavior)
    this = GDProjectBehavior()
    initGDProjectBehavior(this, type_)
    this
end

