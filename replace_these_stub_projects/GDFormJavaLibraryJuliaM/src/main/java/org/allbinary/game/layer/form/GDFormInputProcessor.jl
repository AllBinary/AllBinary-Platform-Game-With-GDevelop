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
# package org.allbinary.game.layer.form

mutable struct GDFormInputProcessor <: JObject
    GDFormInputProcessor() = new()
end

const GDFormInputProcessor_instanceValue = Ref{Any}(nothing)
const GDFormInputProcessor_instanceSet = Ref(false)
function staticGet_instance(::Type{GDFormInputProcessor})
    initializeJavaClass(GDFormInputProcessor)
    if !GDFormInputProcessor_instanceSet[]
        GDFormInputProcessor_instanceSet[] = true
        GDFormInputProcessor_instanceValue[] = AllBinary.newGDFormInputProcessor()
    end
    GDFormInputProcessor_instanceValue[]
end
function staticSet_instance(::Type{GDFormInputProcessor}, value)
    initializeJavaClass(GDFormInputProcessor)
    GDFormInputProcessor_instanceSet[] = true
    GDFormInputProcessor_instanceValue[] = value
end
const GDFormInputProcessor_gdFormValue = Ref{Any}(nothing)
const GDFormInputProcessor_gdFormSet = Ref(false)
function staticGet_gdForm(::Type{GDFormInputProcessor})
    initializeJavaClass(GDFormInputProcessor)
    if !GDFormInputProcessor_gdFormSet[]
        GDFormInputProcessor_gdFormSet[] = true
        GDFormInputProcessor_gdFormValue[] = AllBinary.newGDForm()
    end
    GDFormInputProcessor_gdFormValue[]
end
function staticSet_gdForm(::Type{GDFormInputProcessor}, value)
    initializeJavaClass(GDFormInputProcessor)
    GDFormInputProcessor_gdFormSet[] = true
    GDFormInputProcessor_gdFormValue[] = value
end
const GDFormInputProcessor_javaInit = JClassInit()
function initializeJavaClass(::Type{GDFormInputProcessor})
    GDFormInputProcessor_javaInit.state[] == 2 && return nothing
    jInitialize!(GDFormInputProcessor_javaInit, GDFormInputProcessor) do
        GDFormInputProcessor_instanceValue[] = nothing
        GDFormInputProcessor_instanceSet[] = true
        GDFormInputProcessor_gdFormValue[] = nothing
        GDFormInputProcessor_gdFormSet[] = true
        GDFormInputProcessor_instanceValue[] = AllBinary.newGDFormInputProcessor()
        GDFormInputProcessor_gdFormValue[] = AllBinary.newGDForm()
    end
    nothing
end


function initFieldsGDFormInputProcessor(this::GDFormInputProcessor)
    nothing
end

function initGDFormInputProcessor(this::GDFormInputProcessor)
    initFieldsGDFormInputProcessor(this)
end

function newGDFormInputProcessor()
    initializeJavaClass(GDFormInputProcessor)
    this = GDFormInputProcessor()
    initGDFormInputProcessor(this)
    this
end


function getInstance(::Type{GDFormInputProcessor})
        initializeJavaClass(GDFormInputProcessor)
        return staticGet_instance(GDFormInputProcessor)
end


function append(this::GDFormInputProcessor, gdFormInput::jOverloadType(:GDFormInput))
        nothing
        nothing
end


function open(this::GDFormInputProcessor)
        nothing
        nothing
end


function close(this::GDFormInputProcessor)
        nothing
        nothing
end


function reset(this::GDFormInputProcessor)
        nothing
        nothing
end

