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
# java-import org.allbinary.game.input.GameInputProcessor
# java-import org.allbinary.game.input.InputFactory

mutable struct GDSceneGlobals <: JObject
    anyKeyProcessorArray::Any
    inputProcessorArray::Any
    unmappedInputProcessorArray::Any
    GDSceneGlobals() = new(nothing, nothing, nothing)
end


function initFieldsGDSceneGlobals(this::GDSceneGlobals)
    this.anyKeyProcessorArray = jNewArray(Any, (1 % Int32), nothing)
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    this.unmappedInputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    nothing
end

function initGDSceneGlobals(this::GDSceneGlobals)
    initFieldsGDSceneGlobals(this)
end

function newGDSceneGlobals()
    this = GDSceneGlobals()
    initGDSceneGlobals(this)
    this
end

