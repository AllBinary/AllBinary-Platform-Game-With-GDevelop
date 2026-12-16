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
# package org.allbinary.game.layout

mutable struct GDInitialVariables <: JObject
    GDInitialVariables() = new()
end

const GDInitialVariables_instanceValue = Ref{Any}(nothing)
const GDInitialVariables_instanceSet = Ref(false)
function staticGet_instance(::Type{GDInitialVariables})
    if !GDInitialVariables_instanceSet[]
        GDInitialVariables_instanceSet[] = true
        GDInitialVariables_instanceValue[] = AllBinary.newGDInitialVariables()
    end
    GDInitialVariables_instanceValue[]
end
function staticSet_instance(::Type{GDInitialVariables}, value)
    GDInitialVariables_instanceSet[] = true
    GDInitialVariables_instanceValue[] = value
end

function initFieldsGDInitialVariables(this::GDInitialVariables)
    nothing
end

function initGDInitialVariables(this::GDInitialVariables)
    initFieldsGDInitialVariables(this)
end

function newGDInitialVariables()
    this = GDInitialVariables()
    initGDInitialVariables(this)
    this
end


function getInstance(::Type{GDInitialVariables})
        return staticGet_instance(GDInitialVariables)
end


function reset(this::GDInitialVariables)
        nothing
        nothing
end

