#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin

mutable struct GDIncludeConfigFactory <: JObject
    INCLUDE_ALL::Int32
    INCLUDE_EVENTS_GROUP::Int32
    GDIncludeConfigFactory() = new(Int32(0), Int32(0))
end

const GDIncludeConfigFactory_instanceValue = Ref{Any}(nothing)
const GDIncludeConfigFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDIncludeConfigFactory})
    if !GDIncludeConfigFactory_instanceSet[]
        GDIncludeConfigFactory_instanceSet[] = true
        GDIncludeConfigFactory_instanceValue[] = AllBinary.newGDIncludeConfigFactory()
    end
    GDIncludeConfigFactory_instanceValue[]
end
function staticSet_instance(::Type{GDIncludeConfigFactory}, value)
    GDIncludeConfigFactory_instanceSet[] = true
    GDIncludeConfigFactory_instanceValue[] = value
end

function initFieldsGDIncludeConfigFactory(this::GDIncludeConfigFactory)
    this.INCLUDE_ALL = (0 % Int32)
    this.INCLUDE_EVENTS_GROUP = (1 % Int32)
    nothing
end

function initGDIncludeConfigFactory(this::GDIncludeConfigFactory)
    initFieldsGDIncludeConfigFactory(this)
end

function newGDIncludeConfigFactory()
    this = GDIncludeConfigFactory()
    initGDIncludeConfigFactory(this)
    this
end


function getInstance(::Type{GDIncludeConfigFactory})
        return staticGet_instance(GDIncludeConfigFactory)
end

