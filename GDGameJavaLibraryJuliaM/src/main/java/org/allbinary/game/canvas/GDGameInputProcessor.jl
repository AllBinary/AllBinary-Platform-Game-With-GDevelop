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
# java-import java.util.WeakHashMap
# java-import java.util.concurrent.ConcurrentLinkedQueue
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.game.input.GDRGameInputProcessor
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
    heldLetters_pGDGameInputProcessor::Any
    currentLetters_pGDGameInputProcessor::Any
    digitEvents_pGDGameInputProcessor::Any
    physicalSpace_pGDGameInputProcessor::Any
    physicalControl_pGDGameInputProcessor::Any
    gameKeyEventList_pGDGameInputProcessor::Any
    removalGameKeyEventList_pGDGameInputProcessor::Any
    keyEventList_pGDGameInputProcessor::Any
    removalKeyEventList_pGDGameInputProcessor::Any
    playerGameInput_pGDGameInputProcessor::Any
    GDGameInputProcessor() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GDGameInputProcessor_LETTER_SCENESValue = Ref{Any}(nothing)
const GDGameInputProcessor_LETTER_SCENESSet = Ref(false)
function staticGet_LETTER_SCENES(::Type{GDGameInputProcessor})
    initializeJavaClass(GDGameInputProcessor)
    if !GDGameInputProcessor_LETTER_SCENESSet[]
        GDGameInputProcessor_LETTER_SCENESSet[] = true
        GDGameInputProcessor_LETTER_SCENESValue[] = AllBinary.newWeakHashMap()
    end
    GDGameInputProcessor_LETTER_SCENESValue[]
end
function staticSet_LETTER_SCENES(::Type{GDGameInputProcessor}, value)
    initializeJavaClass(GDGameInputProcessor)
    GDGameInputProcessor_LETTER_SCENESSet[] = true
    GDGameInputProcessor_LETTER_SCENESValue[] = value
end
const GDGameInputProcessor_NO_LETTERSValue = Ref{Any}(nothing)
const GDGameInputProcessor_NO_LETTERSSet = Ref(false)
function staticGet_NO_LETTERS(::Type{GDGameInputProcessor})
    initializeJavaClass(GDGameInputProcessor)
    if !GDGameInputProcessor_NO_LETTERSSet[]
        GDGameInputProcessor_NO_LETTERSSet[] = true
        GDGameInputProcessor_NO_LETTERSValue[] = AllBinary.newConcurrentLinkedQueue()
    end
    GDGameInputProcessor_NO_LETTERSValue[]
end
function staticSet_NO_LETTERS(::Type{GDGameInputProcessor}, value)
    initializeJavaClass(GDGameInputProcessor)
    GDGameInputProcessor_NO_LETTERSSet[] = true
    GDGameInputProcessor_NO_LETTERSValue[] = value
end
const GDGameInputProcessor_activeLettersValue = Ref{Any}(nothing)
const GDGameInputProcessor_activeLettersSet = Ref(false)
function staticGet_activeLetters(::Type{GDGameInputProcessor})
    initializeJavaClass(GDGameInputProcessor)
    if !GDGameInputProcessor_activeLettersSet[]
        GDGameInputProcessor_activeLettersSet[] = true
        GDGameInputProcessor_activeLettersValue[] = staticGet_NO_LETTERS(GDGameInputProcessor)
    end
    GDGameInputProcessor_activeLettersValue[]
end
function staticSet_activeLetters(::Type{GDGameInputProcessor}, value)
    initializeJavaClass(GDGameInputProcessor)
    GDGameInputProcessor_activeLettersSet[] = true
    GDGameInputProcessor_activeLettersValue[] = value
end
const GDGameInputProcessor_boundLettersValue = Ref{Int32}(Int32(0))
const GDGameInputProcessor_boundLettersSet = Ref(false)
function staticGet_boundLetters(::Type{GDGameInputProcessor})
    initializeJavaClass(GDGameInputProcessor)
    if !GDGameInputProcessor_boundLettersSet[]
        GDGameInputProcessor_boundLettersSet[] = true
        GDGameInputProcessor_boundLettersValue[] = Int32(0)
    end
    GDGameInputProcessor_boundLettersValue[]
end
function staticSet_boundLetters(::Type{GDGameInputProcessor}, value)
    initializeJavaClass(GDGameInputProcessor)
    GDGameInputProcessor_boundLettersSet[] = true
    GDGameInputProcessor_boundLettersValue[] = value
end
const GDGameInputProcessor_SPACEValue = Ref{Any}(nothing)
const GDGameInputProcessor_SPACESet = Ref(false)
function staticGet_SPACE(::Type{GDGameInputProcessor})
    initializeJavaClass(GDGameInputProcessor)
    if !GDGameInputProcessor_SPACESet[]
        GDGameInputProcessor_SPACESet[] = true
        GDGameInputProcessor_SPACEValue[] = AllBinary.newPhysicalKey((32 % Int32))
    end
    GDGameInputProcessor_SPACEValue[]
end
function staticSet_SPACE(::Type{GDGameInputProcessor}, value)
    initializeJavaClass(GDGameInputProcessor)
    GDGameInputProcessor_SPACESet[] = true
    GDGameInputProcessor_SPACEValue[] = value
end
const GDGameInputProcessor_CONTROLValue = Ref{Any}(nothing)
const GDGameInputProcessor_CONTROLSet = Ref(false)
function staticGet_CONTROL(::Type{GDGameInputProcessor})
    initializeJavaClass(GDGameInputProcessor)
    if !GDGameInputProcessor_CONTROLSet[]
        GDGameInputProcessor_CONTROLSet[] = true
        GDGameInputProcessor_CONTROLValue[] = AllBinary.newPhysicalKey((17 % Int32))
    end
    GDGameInputProcessor_CONTROLValue[]
end
function staticSet_CONTROL(::Type{GDGameInputProcessor}, value)
    initializeJavaClass(GDGameInputProcessor)
    GDGameInputProcessor_CONTROLSet[] = true
    GDGameInputProcessor_CONTROLValue[] = value
end
const GDGameInputProcessor_RETURNValue = Ref{Any}(nothing)
const GDGameInputProcessor_RETURNSet = Ref(false)
function staticGet_RETURN(::Type{GDGameInputProcessor})
    initializeJavaClass(GDGameInputProcessor)
    if !GDGameInputProcessor_RETURNSet[]
        GDGameInputProcessor_RETURNSet[] = true
        GDGameInputProcessor_RETURNValue[] = AllBinary.newPhysicalKey(staticGet_KEY_NUM0(Canvas))
    end
    GDGameInputProcessor_RETURNValue[]
end
function staticSet_RETURN(::Type{GDGameInputProcessor}, value)
    initializeJavaClass(GDGameInputProcessor)
    GDGameInputProcessor_RETURNSet[] = true
    GDGameInputProcessor_RETURNValue[] = value
end
const GDGameInputProcessor_DIGITSValue = Ref{Any}(nothing)
const GDGameInputProcessor_DIGITSSet = Ref(false)
function staticGet_DIGITS(::Type{GDGameInputProcessor})
    initializeJavaClass(GDGameInputProcessor)
    if !GDGameInputProcessor_DIGITSSet[]
        GDGameInputProcessor_DIGITSSet[] = true
        GDGameInputProcessor_DIGITSValue[] = AllBinary.createDigitKeys(GDGameInputProcessor)
    end
    GDGameInputProcessor_DIGITSValue[]
end
function staticSet_DIGITS(::Type{GDGameInputProcessor}, value)
    initializeJavaClass(GDGameInputProcessor)
    GDGameInputProcessor_DIGITSSet[] = true
    GDGameInputProcessor_DIGITSValue[] = value
end
const GDGameInputProcessor_javaInit = JClassInit()
function initializeJavaClass(::Type{GDGameInputProcessor})
    GDGameInputProcessor_javaInit.state[] == 2 && return nothing
    jInitialize!(GDGameInputProcessor_javaInit, GDGameInputProcessor) do
        GDGameInputProcessor_LETTER_SCENESValue[] = nothing
        GDGameInputProcessor_LETTER_SCENESSet[] = true
        GDGameInputProcessor_NO_LETTERSValue[] = nothing
        GDGameInputProcessor_NO_LETTERSSet[] = true
        GDGameInputProcessor_activeLettersValue[] = nothing
        GDGameInputProcessor_activeLettersSet[] = true
        GDGameInputProcessor_boundLettersValue[] = Int32(0)
        GDGameInputProcessor_boundLettersSet[] = true
        GDGameInputProcessor_SPACEValue[] = nothing
        GDGameInputProcessor_SPACESet[] = true
        GDGameInputProcessor_CONTROLValue[] = nothing
        GDGameInputProcessor_CONTROLSet[] = true
        GDGameInputProcessor_RETURNValue[] = nothing
        GDGameInputProcessor_RETURNSet[] = true
        GDGameInputProcessor_DIGITSValue[] = nothing
        GDGameInputProcessor_DIGITSSet[] = true
        GDGameInputProcessor_LETTER_SCENESValue[] = AllBinary.newWeakHashMap()
        GDGameInputProcessor_NO_LETTERSValue[] = AllBinary.newConcurrentLinkedQueue()
        GDGameInputProcessor_activeLettersValue[] = staticGet_NO_LETTERS(GDGameInputProcessor)
        GDGameInputProcessor_SPACEValue[] = AllBinary.newPhysicalKey((32 % Int32))
        GDGameInputProcessor_CONTROLValue[] = AllBinary.newPhysicalKey((17 % Int32))
        GDGameInputProcessor_RETURNValue[] = AllBinary.newPhysicalKey(staticGet_KEY_NUM0(Canvas))
        GDGameInputProcessor_DIGITSValue[] = AllBinary.createDigitKeys(GDGameInputProcessor)
    end
    nothing
end


function initFieldsGDGameInputProcessor(this::GDGameInputProcessor)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.gameInputStrings_pGDGameInputProcessor = AllBinary.getInstance(GameInputStrings)
    this.heldLetters_pGDGameInputProcessor = jNewArray(Bool, (26 % Int32), false)
    this.currentLetters_pGDGameInputProcessor = staticGet_NO_LETTERS(GDGameInputProcessor)
    this.digitEvents_pGDGameInputProcessor = AllBinary.createDigitEvents(this)
    this.physicalSpace_pGDGameInputProcessor = AllBinary.createEvent(GameKeyEvent, this, (0 % Int32), staticGet_SPACE(GDGameInputProcessor).code_pPhysicalKey)
    this.physicalControl_pGDGameInputProcessor = AllBinary.createEvent(GameKeyEvent, this, (0 % Int32), staticGet_CONTROL(GDGameInputProcessor).code_pPhysicalKey)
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
    initializeJavaClass(GDGameInputProcessor)
    this = GDGameInputProcessor()
    initGDGameInputProcessor(this)
    this
end


function enqueueBoundLetter(::Type{GDGameInputProcessor}, letter, down)
        initializeJavaClass(GDGameInputProcessor)
        letter = jAs(Int32, letter)
        if letter < UInt16('A') || letter > UInt16('Z') || (staticGet_boundLetters(GDGameInputProcessor) & (jShl((1 % Int32), (letter - UInt16('A'))))) == (0 % Int32)
            return false
        end
        return AllBinary.enqueueLetter(GDGameInputProcessor, letter, down)
end


function registerLetterInput(::Type{GDGameInputProcessor}, scene::jOverloadType(:GDSceneGlobals))
        initializeJavaClass(GDGameInputProcessor)
        let jMonitorLock = jMonitor(staticGet_LETTER_SCENES(GDGameInputProcessor)).lock
        Base.lock(jMonitorLock)
        try
            if !AllBinary.containsKey(staticGet_LETTER_SCENES(GDGameInputProcessor), scene)
                AllBinary.put(staticGet_LETTER_SCENES(GDGameInputProcessor), scene, AllBinary.newConcurrentLinkedQueue())
            end
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function enqueueLetter(::Type{GDGameInputProcessor}, letter, down)
        initializeJavaClass(GDGameInputProcessor)
        letter = jAs(Int32, letter)
        local events = staticGet_activeLetters(GDGameInputProcessor)
        if events === staticGet_NO_LETTERS(GDGameInputProcessor) || letter < UInt16('A') || letter > UInt16('Z')
            return false
        end
        AllBinary.offer(events, (down ? letter : -letter))
        return true
end


function processLetters(this::GDGameInputProcessor, globals::jOverloadType(:GDSceneGlobals), manager::jOverloadType(:AllBinaryLayerManager))
        local events = nothing
        local polled::Int32 = AllBinary.polledLetterMask(globals.instructions)
        let jMonitorLock = jMonitor(staticGet_LETTER_SCENES(GDGameInputProcessor)).lock
        Base.lock(jMonitorLock)
        try
            if polled != (0 % Int32) && !AllBinary.containsKey(staticGet_LETTER_SCENES(GDGameInputProcessor), globals)
                AllBinary.registerLetterInput(GDGameInputProcessor, globals)
            end
            if !AllBinary.containsKey(staticGet_LETTER_SCENES(GDGameInputProcessor), globals)
                let
                    local key = jAs(Int32, jNarrow(Int32, UInt16('a')))
                    while key <= UInt16('z') && key < jArrayLength(globals.inputProcessorArray)
                    if Base.isa(globals.inputProcessorArray[key + 1], GDRGameInputProcessor)
                        AllBinary.registerLetterInput(GDGameInputProcessor, globals)
                        break
                    end
                        key += Int32(1)
                    end
                end
            end
            events = AllBinary.getOrDefault(staticGet_LETTER_SCENES(GDGameInputProcessor), globals, staticGet_NO_LETTERS(GDGameInputProcessor))
        finally
            Base.unlock(jMonitorLock)
        end
    end
        if this.currentLetters_pGDGameInputProcessor !== events
            let
                local i::Int32 = (0 % Int32)
                while i < jArrayLength(this.heldLetters_pGDGameInputProcessor)
                this.heldLetters_pGDGameInputProcessor[i + 1] = false
                    i += Int32(1)
                end
            end
            this.currentLetters_pGDGameInputProcessor = events
        end
        staticSet_activeLetters(GDGameInputProcessor, events)
        if events === staticGet_NO_LETTERS(GDGameInputProcessor)
            staticSet_boundLetters(GDGameInputProcessor, (0 % Int32))
            return
        end
        local edge = AllBinary.poll(events)
        if edge !== nothing
            local letter::Int32 = Base.abs(edge)
            AllBinary.key(globals.instructions, letter, edge > (0 % Int32))
            this.heldLetters_pGDGameInputProcessor[letter - UInt16('A') + 1] = edge > (0 % Int32)
        end
        local bindings::Int32 = polled
        let
            i = (0 % Int32)
            while i < jArrayLength(this.heldLetters_pGDGameInputProcessor)
            local code::Int32 = UInt16('a') + i
            if code >= jArrayLength(globals.inputProcessorArray) || !(Base.isa(globals.inputProcessorArray[code + 1], GDRGameInputProcessor))
                @goto jNext3
            end
            bindings |= jShl((1 % Int32), i)
            local released::Bool = edge !== nothing && edge == -(UInt16('A') + i)
            if !this.heldLetters_pGDGameInputProcessor[i + 1] && !released
                @goto jNext3
            end
            key = AllBinary.createEvent(GameKeyEvent, this, (0 % Int32), code)
            if released
                AllBinary.processReleasedEvent(globals.inputProcessorArray[code + 1], manager, key)
            else
                AllBinary.processEvent(globals.inputProcessorArray[code + 1], manager, key)
            end
                @label jNext3
                i += Int32(1)
            end
        end
        staticSet_boundLetters(GDGameInputProcessor, bindings)
        nothing
end


function createDigitKeys(::Type{GDGameInputProcessor})
        initializeJavaClass(GDGameInputProcessor)
        local keys = jNewArray(Any, (10 % Int32), nothing)
        keys[(0 % Int32) + 1] = staticGet_RETURN(GDGameInputProcessor)
        let
            local digit::Int32 = (1 % Int32)
            while digit < jArrayLength(keys)
            keys[digit + 1] = AllBinary.newPhysicalKey(jAdd(staticGet_KEY_NUM0(Canvas), digit))
                digit += Int32(1)
            end
        end
        return keys
end


function createDigitEvents(this::GDGameInputProcessor)
        local events = jNewArray(Any, jArrayLength(staticGet_DIGITS(GDGameInputProcessor)), nothing)
        let
            local digit::Int32 = (0 % Int32)
            while digit < jArrayLength(events)
            events[digit + 1] = AllBinary.createEvent(GameKeyEvent, this, (0 % Int32), jField(staticGet_DIGITS(GDGameInputProcessor)[digit + 1], Val(:code_pPhysicalKey), Val(:code))[])
                digit += Int32(1)
            end
        end
        return events
end


function enqueueDigit(::Type{GDGameInputProcessor}, digit, down)
        initializeJavaClass(GDGameInputProcessor)
        return AllBinary.enqueue(staticGet_DIGITS(GDGameInputProcessor)[digit + 1], down)
end


function enqueueControl(::Type{GDGameInputProcessor}, down)
        initializeJavaClass(GDGameInputProcessor)
        return AllBinary.enqueue(staticGet_CONTROL(GDGameInputProcessor), down)
end


function enqueueSpace(::Type{GDGameInputProcessor}, down)
        initializeJavaClass(GDGameInputProcessor)
        return AllBinary.enqueue(staticGet_SPACE(GDGameInputProcessor), down)
end


function enqueueReturn(::Type{GDGameInputProcessor}, down)
        initializeJavaClass(GDGameInputProcessor)
        return AllBinary.enqueue(staticGet_RETURN(GDGameInputProcessor), down)
end


function process(this::GDGameInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), specialAnimation::jOverloadType(:Animation))
        if specialAnimation === AllBinary.getInstance(SpecialAnimation)
            return
        end
        local globals = AllBinary.getGlobals(((specialAnimation)))
        AllBinary.processLetters(this, globals, allbinaryLayerManager)
        AllBinary.process(staticGet_SPACE(GDGameInputProcessor), globals, allbinaryLayerManager, this.physicalSpace_pGDGameInputProcessor)
        AllBinary.process(staticGet_CONTROL(GDGameInputProcessor), globals, allbinaryLayerManager, this.physicalControl_pGDGameInputProcessor)
        let
            local digit::Int32 = (0 % Int32)
            while digit < jArrayLength(staticGet_DIGITS(GDGameInputProcessor))
            AllBinary.process(staticGet_DIGITS(GDGameInputProcessor)[digit + 1], globals, allbinaryLayerManager, this.digitEvents_pGDGameInputProcessor[digit + 1])
                digit += Int32(1)
            end
        end
        local gameKeyEvent = nothing
        local size::Int32 = AllBinary.size(this.gameKeyEventList_pGDGameInputProcessor)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            gameKeyEvent = (AllBinary.get(this.gameKeyEventList_pGDGameInputProcessor, index))
            AllBinary.key(globals.instructions, AllBinary.getKey(gameKeyEvent), true)
            AllBinary.processEvent(globals.inputProcessorArray[AllBinary.getKey(gameKeyEvent) + 1], allbinaryLayerManager, gameKeyEvent)
                index += Int32(1)
            end
        end
        local size2::Int32 = AllBinary.size(this.removalGameKeyEventList_pGDGameInputProcessor)
        let
            index = (0 % Int32)
            while index < size2
            gameKeyEvent = (AllBinary.get(this.removalGameKeyEventList_pGDGameInputProcessor, index))
            AllBinary.key(globals.instructions, AllBinary.getKey(gameKeyEvent), false)
            AllBinary.processReleasedEvent(globals.inputProcessorArray[AllBinary.getKey(gameKeyEvent) + 1], allbinaryLayerManager, gameKeyEvent)
                index += Int32(1)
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
            keyAsInteger = (AllBinary.get(this.keyEventList_pGDGameInputProcessor, index))
            AllBinary.process(globals.unmappedInputProcessorArray[AllBinary.intValue(keyAsInteger) + 1], allbinaryLayerManager, keyAsInteger)
                index += Int32(1)
            end
        end
        local size4::Int32 = AllBinary.size(this.removalKeyEventList_pGDGameInputProcessor)
        let
            index = (0 % Int32)
            while index < size4
            keyAsInteger = (AllBinary.get(this.removalKeyEventList_pGDGameInputProcessor, index))
            AllBinary.processReleased(globals.unmappedInputProcessorArray[AllBinary.intValue(keyAsInteger) + 1], allbinaryLayerManager, keyAsInteger)
                index += Int32(1)
            end
        end
        AllBinary.processInput(this, allbinaryLayerManager)
        nothing
end


function processInput(this::GDGameInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        try
            AllBinary.update(this.playerGameInput_pGDGameInputProcessor)
        catch jError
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

# Deliver physical keys to the active scene, one edge per game tick.
mutable struct PhysicalKey <: JObject
    code_pPhysicalKey::Int32
    edges_pPhysicalKey::Any
    bound_pPhysicalKey::Bool
    held_pPhysicalKey::Bool
    PhysicalKey() = new(Int32(0), nothing, false, false)
end


function initFieldsPhysicalKey(this::PhysicalKey)
        
        this.edges_pPhysicalKey = AllBinary.newConcurrentLinkedQueue()
        
        
    nothing
end
    

function initPhysicalKey(this::PhysicalKey, code)
        initFieldsPhysicalKey(this)
            this.code_pPhysicalKey = code
        nothing
end

function newPhysicalKey(code)
    initializeJavaClass(PhysicalKey)
    this = PhysicalKey()
    initPhysicalKey(this, code)
    this
end
    

function enqueue(this::PhysicalKey, down)
            if !this.bound_pPhysicalKey
                return false
            end
            AllBinary.offer(this.edges_pPhysicalKey, down)
            return true
end
    

function process(this::PhysicalKey, globals::jOverloadType(:GDSceneGlobals), manager::jOverloadType(:AllBinaryLayerManager), key::jOverloadType(:GameKeyEvent))
            local hasHandler::Bool = Base.isa(globals.inputProcessorArray[this.code_pPhysicalKey + 1], GDRGameInputProcessor)
            if !hasHandler && !AllBinary.pollsPhysicalKey(globals.instructions, this.code_pPhysicalKey)
                if this.bound_pPhysicalKey
                    this.bound_pPhysicalKey = false
                    AllBinary.clear(this.edges_pPhysicalKey)
                end
                this.held_pPhysicalKey = false
                return
            end
            this.bound_pPhysicalKey = true
            local edge = AllBinary.poll(this.edges_pPhysicalKey)
            if edge !== nothing
                this.held_pPhysicalKey = edge
                AllBinary.key(globals.instructions, this.code_pPhysicalKey, this.held_pPhysicalKey)
                if !this.held_pPhysicalKey && hasHandler
                    AllBinary.processReleasedEvent(globals.inputProcessorArray[this.code_pPhysicalKey + 1], manager, key)
                end
            end
            if this.held_pPhysicalKey && hasHandler
                AllBinary.processEvent(globals.inputProcessorArray[this.code_pPhysicalKey + 1], manager, key)
            end
        nothing
end

