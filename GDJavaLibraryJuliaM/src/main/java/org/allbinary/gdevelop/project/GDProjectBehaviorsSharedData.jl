#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.project
# java-import org.allbinary.logic.string.StringUtil

mutable struct GDProjectBehaviorsSharedData <: JObject
    type_::Any
    GDProjectBehaviorsSharedData() = new(nothing)
end

const GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATAValue = Ref{Any}(nothing)
const GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATASet = Ref(false)
function staticGet_NULL_GDBEHAVIORSHAREDDATA(::Type{GDProjectBehaviorsSharedData})
    if !GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATASet[]
        GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATASet[] = true
        GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATAValue[] = AllBinary.newGDProjectBehaviorsSharedData(AllBinary.getInstance(StringUtil).NULL_STRING)
    end
    GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATAValue[]
end
function staticSet_NULL_GDBEHAVIORSHAREDDATA(::Type{GDProjectBehaviorsSharedData}, value)
    GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATASet[] = true
    GDProjectBehaviorsSharedData_NULL_GDBEHAVIORSHAREDDATAValue[] = value
end

function initFieldsGDProjectBehaviorsSharedData(this::GDProjectBehaviorsSharedData)
    
    nothing
end


function initGDProjectBehaviorsSharedData(this::GDProjectBehaviorsSharedData, type_)
        initFieldsGDProjectBehaviorsSharedData(this)
        this.type_ = type_
        nothing
end

function newGDProjectBehaviorsSharedData(type_)
    initializeJavaClass(GDProjectBehaviorsSharedData)
    this = GDProjectBehaviorsSharedData()
    initGDProjectBehaviorsSharedData(this, type_)
    this
end

