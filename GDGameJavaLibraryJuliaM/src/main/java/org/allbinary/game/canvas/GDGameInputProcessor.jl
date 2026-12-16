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
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.special.SpecialAnimation
# java-import org.allbinary.game.input.GameInputStrings
# java-import org.allbinary.game.input.PlayerGameInput
# java-import org.allbinary.game.input.PlayerInput
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct GDGameInputProcessor <: JObject
    logUtil::Any
    gameInputStrings_pGDGameInputProcessor::Any
    gameKeyEventList_pGDGameInputProcessor::Any
    removalGameKeyEventList_pGDGameInputProcessor::Any
    keyEventList_pGDGameInputProcessor::Any
    removalKeyEventList_pGDGameInputProcessor::Any
    playerGameInput_pGDGameInputProcessor::Any
    GDGameInputProcessor() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDGameInputProcessor(this::GDGameInputProcessor)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.gameInputStrings_pGDGameInputProcessor = AllBinary.getInstance(GameInputStrings)
    this.gameKeyEventList_pGDGameInputProcessor = AllBinary.newBasicArrayListD()
    this.removalGameKeyEventList_pGDGameInputProcessor = AllBinary.newBasicArrayListD()
    this.keyEventList_pGDGameInputProcessor = AllBinary.newBasicArrayListD()
    this.removalKeyEventList_pGDGameInputProcessor = AllBinary.newBasicArrayListD()
    this.playerGameInput_pGDGameInputProcessor = AllBinary.newPlayerInput(this.keyEventList_pGDGameInputProcessor, this.removalKeyEventList_pGDGameInputProcessor, this.gameKeyEventList_pGDGameInputProcessor, this.removalGameKeyEventList_pGDGameInputProcessor, (0 % Int32))
    nothing
end

function initGDGameInputProcessor(this::GDGameInputProcessor)
    initFieldsGDGameInputProcessor(this)
end

function newGDGameInputProcessor()
    this = GDGameInputProcessor()
    initGDGameInputProcessor(this)
    this
end


function process(this::GDGameInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), specialAnimation::jOverloadType(:Animation))
        if specialAnimation === AllBinary.getInstance(SpecialAnimation)
            return
        end
        local globals = AllBinary.getGlobals(((specialAnimation)))
        local gameKeyEvent = nothing
        local size::Int32 = AllBinary.size(this.gameKeyEventList_pGDGameInputProcessor)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            gameKeyEvent = (AllBinary.get(this.gameKeyEventList_pGDGameInputProcessor, index))
            AllBinary.processEvent(globals.inputProcessorArray[AllBinary.getKey(gameKeyEvent) + 1], allbinaryLayerManager, gameKeyEvent)
            finally
                index += Int32(1)
            end
            end
        end
        local size2::Int32 = AllBinary.size(this.removalGameKeyEventList_pGDGameInputProcessor)
        let
            index = (0 % Int32)
            while index < size2
            try
            gameKeyEvent = (AllBinary.get(this.removalGameKeyEventList_pGDGameInputProcessor, index))
            AllBinary.processReleasedEvent(globals.inputProcessorArray[AllBinary.getKey(gameKeyEvent) + 1], allbinaryLayerManager, gameKeyEvent)
            finally
                index += Int32(1)
            end
            end
        end
        local keyAsInteger = nothing
        local size3::Int32 = AllBinary.size(this.keyEventList_pGDGameInputProcessor)
        if size3 > (0 % Int32)
            keyAsInteger = (AllBinary.get(this.keyEventList_pGDGameInputProcessor, (0 % Int32)))
            AllBinary.process(globals.anyKeyProcessorArray[(0 % Int32) + 1], allbinaryLayerManager, keyAsInteger)
        end
        let
            index = (0 % Int32)
            while index < size3
            try
            keyAsInteger = (AllBinary.get(this.keyEventList_pGDGameInputProcessor, index))
            AllBinary.process(globals.unmappedInputProcessorArray[AllBinary.intValue(keyAsInteger) + 1], allbinaryLayerManager, keyAsInteger)
            finally
                index += Int32(1)
            end
            end
        end
        local size4::Int32 = AllBinary.size(this.removalKeyEventList_pGDGameInputProcessor)
        let
            index = (0 % Int32)
            while index < size4
            try
            keyAsInteger = (AllBinary.get(this.removalKeyEventList_pGDGameInputProcessor, index))
            AllBinary.processReleased(globals.unmappedInputProcessorArray[AllBinary.intValue(keyAsInteger) + 1], allbinaryLayerManager, keyAsInteger)
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.processInput(this, allbinaryLayerManager)
        nothing
end


function processInput(this::GDGameInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        try
            AllBinary.update(this.playerGameInput_pGDGameInputProcessor)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.putF(this.logUtil, commonStrings.EXCEPTION, this, this.gameInputStrings_pGDGameInputProcessor.PROCESS_INPUT)
        end
        nothing
end


function getPlayerGameInput(this::GDGameInputProcessor)
        return this.playerGameInput_pGDGameInputProcessor
end


function getGameKeyEventList(this::GDGameInputProcessor)
        return this.gameKeyEventList_pGDGameInputProcessor
end

