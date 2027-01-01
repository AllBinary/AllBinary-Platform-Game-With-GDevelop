#=
  
  GDevelop to AllBinary Core 
  Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
  reserved. This project is released under the MIT License.  
=#
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.json.event.builtin
# java-import org.allbinary.logic.string.StringUtil

mutable struct GDEventTypeFactory <: JObject
    COMMENT::Any
    FOR_EACH::Any
    FOR_EACH_CHILD::Any
    GROUP::Any
    LINK::Any
    REPEAT::Any
    STANDARD::Any
    WHILE::Any
    GDEventTypeFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GDEventTypeFactory_instanceValue = Ref{Any}(nothing)
const GDEventTypeFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GDEventTypeFactory})
    initializeJavaClass(GDEventTypeFactory)
    if !GDEventTypeFactory_instanceSet[]
        GDEventTypeFactory_instanceSet[] = true
        GDEventTypeFactory_instanceValue[] = AllBinary.newGDEventTypeFactory()
    end
    GDEventTypeFactory_instanceValue[]
end
function staticSet_instance(::Type{GDEventTypeFactory}, value)
    initializeJavaClass(GDEventTypeFactory)
    GDEventTypeFactory_instanceSet[] = true
    GDEventTypeFactory_instanceValue[] = value
end
const GDEventTypeFactory_javaInit = JClassInit()
function initializeJavaClass(::Type{GDEventTypeFactory})
    GDEventTypeFactory_javaInit.state[] == 2 && return nothing
    jInitialize!(GDEventTypeFactory_javaInit, GDEventTypeFactory) do
        GDEventTypeFactory_instanceValue[] = nothing
        GDEventTypeFactory_instanceSet[] = true
        GDEventTypeFactory_instanceValue[] = AllBinary.newGDEventTypeFactory()
    end
    nothing
end


function initFieldsGDEventTypeFactory(this::GDEventTypeFactory)
    this.COMMENT = "BuiltinCommonInstructions::Comment"
    this.FOR_EACH = "BuiltinCommonInstructions::ForEach"
    this.FOR_EACH_CHILD = "BuiltinCommonInstructions::ForEachChild"
    this.GROUP = "BuiltinCommonInstructions::Group"
    this.LINK = "BuiltinCommonInstructions::Link"
    this.REPEAT = "BuiltinCommonInstructions::Repeat"
    this.STANDARD = "BuiltinCommonInstructions::Standard"
    this.WHILE = "BuiltinCommonInstructions::While"
    nothing
end

function initGDEventTypeFactory(this::GDEventTypeFactory)
    initFieldsGDEventTypeFactory(this)
end

function newGDEventTypeFactory()
    initializeJavaClass(GDEventTypeFactory)
    this = GDEventTypeFactory()
    initGDEventTypeFactory(this)
    this
end


function getInstance(::Type{GDEventTypeFactory})
        initializeJavaClass(GDEventTypeFactory)
        return staticGet_instance(GDEventTypeFactory)
end


function get(this::GDEventTypeFactory, type_)
        if jCompareTo(type_, this.COMMENT) == (0 % Int32)
            return this.COMMENT
        elseif jCompareTo(type_, this.FOR_EACH) == (0 % Int32)
            return this.FOR_EACH
        elseif (this.FOR_EACH_CHILD == type_) || ("BuiltinCommonInstructions::ForEachChildVariable" == type_)
            return this.FOR_EACH_CHILD
        elseif jCompareTo(type_, this.GROUP) == (0 % Int32)
            return this.GROUP
        elseif jCompareTo(type_, this.LINK) == (0 % Int32)
            return this.LINK
        elseif jCompareTo(type_, this.REPEAT) == (0 % Int32)
            return this.REPEAT
        elseif jCompareTo(type_, this.STANDARD) == (0 % Int32)
            return this.STANDARD
        elseif jCompareTo(type_, this.WHILE) == (0 % Int32)
            return this.WHILE
        end
        return AllBinary.getInstance(StringUtil).NULL_STRING
end

