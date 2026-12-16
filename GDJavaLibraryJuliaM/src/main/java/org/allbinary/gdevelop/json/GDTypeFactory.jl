#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json
# java-import org.allbinary.logic.string.StringUtil

mutable struct GDTypeFactory <: JObject
    STRING::Any
    NUMBER::Any
    BOOLEAN::Any
    STRUCTURE::Any
    ARRAY::Any
    GDTypeFactory() = new(nothing, nothing, nothing, nothing, nothing)
end

const GDTypeFactory_instanceValue = Ref{Any}(nothing)
const GDTypeFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDTypeFactory})
    if !GDTypeFactory_instanceSet[]
        GDTypeFactory_instanceSet[] = true
        GDTypeFactory_instanceValue[] = AllBinary.newGDTypeFactory()
    end
    GDTypeFactory_instanceValue[]
end
function staticSet_instance(::Type{GDTypeFactory}, value)
    GDTypeFactory_instanceSet[] = true
    GDTypeFactory_instanceValue[] = value
end

function initFieldsGDTypeFactory(this::GDTypeFactory)
    this.STRING = "String"
    this.NUMBER = "Number"
    this.BOOLEAN = "Boolean"
    this.STRUCTURE = "Structure"
    this.ARRAY = "Array"
    nothing
end

function initGDTypeFactory(this::GDTypeFactory)
    initFieldsGDTypeFactory(this)
end

function newGDTypeFactory()
    this = GDTypeFactory()
    initGDTypeFactory(this)
    this
end


function getInstance(::Type{GDTypeFactory})
        return staticGet_instance(GDTypeFactory)
end


function get(this::GDTypeFactory, type_)
        if jCompareTo(this.STRING, type_) == (0 % Int32)
            return this.STRING
        elseif jCompareTo(this.NUMBER, type_) == (0 % Int32)
            return this.NUMBER
        elseif jCompareTo(this.BOOLEAN, type_) == (0 % Int32)
            return this.BOOLEAN
        elseif jCompareTo(this.STRUCTURE, type_) == (0 % Int32)
            return this.STRUCTURE
        elseif jCompareTo(this.ARRAY, type_) == (0 % Int32)
            return this.ARRAY
        end
        return AllBinary.getInstance(StringUtil).NULL_STRING
end


function isPrimitive(this::GDTypeFactory, type_)
        if this.STRING == type_
            return true
        elseif this.NUMBER == type_
            return true
        elseif this.BOOLEAN == type_
            return true
        end
        return false
end

