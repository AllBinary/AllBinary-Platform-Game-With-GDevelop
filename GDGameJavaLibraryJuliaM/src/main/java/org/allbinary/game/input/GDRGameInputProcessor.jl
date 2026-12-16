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
# package org.allbinary.game.input
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends GameInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDRGameInputProcessor <: JObject
    releasedGameInputProcessor::Any
    GDRGameInputProcessor() = new(nothing)
end


function initFieldsGDRGameInputProcessor(this::GDRGameInputProcessor)
    this.releasedGameInputProcessor = AllBinary.getInstance(GameInputProcessor)
    nothing
end

function initGDRGameInputProcessor(this::GDRGameInputProcessor)
    jInitBase(:GameInputProcessor, this)
    initFieldsGDRGameInputProcessor(this)
end

function newGDRGameInputProcessor()
    this = GDRGameInputProcessor()
    initGDRGameInputProcessor(this)
    this
end


function processReleasedEvent(this::GDRGameInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        nothing
        nothing
end

