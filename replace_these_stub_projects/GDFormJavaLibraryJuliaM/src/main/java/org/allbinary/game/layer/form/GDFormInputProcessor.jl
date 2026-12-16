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
    if !GDFormInputProcessor_instanceSet[]
        GDFormInputProcessor_instanceSet[] = true
        GDFormInputProcessor_instanceValue[] = AllBinary.newGDFormInputProcessor()
    end
    GDFormInputProcessor_instanceValue[]
end
function staticSet_instance(::Type{GDFormInputProcessor}, value)
    GDFormInputProcessor_instanceSet[] = true
    GDFormInputProcessor_instanceValue[] = value
end

function initFieldsGDFormInputProcessor(this::GDFormInputProcessor)
    nothing
end

function initGDFormInputProcessor(this::GDFormInputProcessor)
    initFieldsGDFormInputProcessor(this)
end

function newGDFormInputProcessor()
    this = GDFormInputProcessor()
    initGDFormInputProcessor(this)
    this
end


function getInstance(::Type{GDFormInputProcessor})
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

