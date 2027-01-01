#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.logic.NullUtil

mutable struct GDVariableNameUtil <: JObject
    NOT_FOUND::Any
    GDVariableNameUtil() = new(nothing)
end

const GDVariableNameUtil_instanceValue = Ref{Any}(nothing)
const GDVariableNameUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{GDVariableNameUtil})
    initializeJavaClass(GDVariableNameUtil)
    if !GDVariableNameUtil_instanceSet[]
        GDVariableNameUtil_instanceSet[] = true
        GDVariableNameUtil_instanceValue[] = AllBinary.newGDVariableNameUtil()
    end
    GDVariableNameUtil_instanceValue[]
end
function staticSet_instance(::Type{GDVariableNameUtil}, value)
    initializeJavaClass(GDVariableNameUtil)
    GDVariableNameUtil_instanceSet[] = true
    GDVariableNameUtil_instanceValue[] = value
end
const GDVariableNameUtil_javaInit = JClassInit()
function initializeJavaClass(::Type{GDVariableNameUtil})
    GDVariableNameUtil_javaInit.state[] == 2 && return nothing
    jInitialize!(GDVariableNameUtil_javaInit, GDVariableNameUtil) do
        GDVariableNameUtil_instanceValue[] = nothing
        GDVariableNameUtil_instanceSet[] = true
        GDVariableNameUtil_instanceValue[] = AllBinary.newGDVariableNameUtil()
    end
    nothing
end


function initFieldsGDVariableNameUtil(this::GDVariableNameUtil)
    this.NOT_FOUND = AllBinary.getInstance(NullUtil).NULL_OBJECT
    nothing
end


function getInstance(::Type{GDVariableNameUtil})
        initializeJavaClass(GDVariableNameUtil)
        return staticGet_instance(GDVariableNameUtil)
end


function initGDVariableNameUtil(this::GDVariableNameUtil)
        initFieldsGDVariableNameUtil(this)
        nothing
        nothing
end

function newGDVariableNameUtil()
    initializeJavaClass(GDVariableNameUtil)
    this = GDVariableNameUtil()
    initGDVariableNameUtil(this)
    this
end


function convert(this::GDVariableNameUtil, old::Union{Int8,Int16,Int32,UInt16}, value)
        old = jAs(Int32, old)
        return jAs(Int32, (Base.isa(value, Number) ? AllBinary.intValue(((value))) : old))
end


function convert(this::GDVariableNameUtil, old::Int64, value)
        old = jAs(Int64, old)
        return jAs(Int64, (Base.isa(value, Number) ? AllBinary.longValue(((value))) : old))
end


function convert(this::GDVariableNameUtil, old::Float32, value)
        old = jAs(Float32, old)
        return jAs(Float32, (Base.isa(value, Number) ? AllBinary.floatValue(((value))) : old))
end


function convert(this::GDVariableNameUtil, old::AbstractFloat, value)
        old = jAs(Float64, old)
        return jAs(Float64, (Base.isa(value, Number) ? AllBinary.doubleValue(((value))) : old))
end


function convert(this::GDVariableNameUtil, old::Bool, value)
        return (Base.isa(value, Bool) ? AllBinary.booleanValue(((value))) : old)
end


function arrayValue(this::GDVariableNameUtil, current::jOverloadType(:T), value)
        if value !== nothing && getClass(current) == getClass(value)
            return (value)
        end
        return current
end


function convert(this::GDVariableNameUtil, old::Union{Nothing,AbstractString}, value)
        return AllBinary.toString(value)
end

