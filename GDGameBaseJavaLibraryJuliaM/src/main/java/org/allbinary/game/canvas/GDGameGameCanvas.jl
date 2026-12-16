#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.NullCommandListener
# java-import org.allbinary.game.init.GDGameStaticInitializerFactory
# java-import org.allbinary.game.state.GameStateFactory
# java-import org.allbinary.input.accelerometer.AccelerometerSensorFactory
# java-import org.allbinary.input.gyro.AllBinaryOrientationSensor
# java-import org.allbinary.input.gyro.GyroSensorFactory
# java-import org.allbinary.media.audio.GDGameSoundsFactory
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.game.GameTypeFactory
# java-import org.allbinary.game.IntermissionFactory
# java-import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
# java-import org.allbinary.game.combat.canvas.CombatGameCanvas
# java-import org.allbinary.game.configuration.GameSpeed
# java-import org.allbinary.game.configuration.event.ChangedGameFeatureListener
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GameFeature
# java-import org.allbinary.game.configuration.feature.GameFeatureFactory
# java-import org.allbinary.game.configuration.feature.TouchFeatureFactory
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
# java-import org.allbinary.game.displayable.canvas.StartIntermissionPaintable
# java-import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.PlayerGameInputGameLayer
# java-import org.allbinary.game.layer.identification.GroupLayerManagerListener
# java-import org.allbinary.game.score.BasicHighScoresFactory
# java-import org.allbinary.game.state.GameState
# java-import org.allbinary.game.tick.OptimizedTickableLayerProcessor
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
# java-import org.allbinary.graphics.displayable.command.MyCommandsFactory
# java-import org.allbinary.input.motion.button.BaseTouchInput
# java-import org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder
# java-import org.allbinary.input.motion.button.GDGameTouchButtonsBuilder
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.media.AllBinaryVibration
# java-import org.allbinary.media.audio.AllBinaryMediaManager
# java-import org.allbinary.media.audio.PlayerQueue
# java-import org.allbinary.media.audio.PrimaryPlayerQueueFactory
# java-import org.allbinary.media.audio.SecondaryPlayerQueueFactory
# java-import org.allbinary.time.TimeDelayHelper

# extends AllBinaryGameCanvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameGameCanvas <: JObject
    WAIT_pGDGameGameCanvas::Int32
    portion_pGDGameGameCanvas::Int32
    abeClientInformation_pGDGameGameCanvas::Any
    gamePerformanceInitUpdatePaintable_pGDGameGameCanvas::Any
    gyroOrientationSensor_pGDGameGameCanvas::Any
    accelerometerOrientationSensor_pGDGameGameCanvas::Any
    playerTimeDelayHelper_pGDGameGameCanvas::Any
    primaryPlayerQueue_pGDGameGameCanvas::Any
    secondaryPlayerQueue_pGDGameGameCanvas::Any
    features_pGDGameGameCanvas::Any
    soundGameFeature_pGDGameGameCanvas::Any
    GDGameGameCanvas() = new(Int32(0), Int32(0), nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDGameGameCanvas(this::GDGameGameCanvas)
    this.WAIT_pGDGameGameCanvas = AllBinary.getDelay(AllBinary.getInstance(GameSpeed))
    this.portion_pGDGameGameCanvas = (4 % Int32)
    
    this.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas = AllBinary.newGamePerformanceInitUpdatePaintable()
    this.gyroOrientationSensor_pGDGameGameCanvas = AllBinary.getInstance(GyroSensorFactory)
    this.accelerometerOrientationSensor_pGDGameGameCanvas = AllBinary.getInstance(AccelerometerSensorFactory)
    this.playerTimeDelayHelper_pGDGameGameCanvas = AllBinary.newTimeDelayHelper((2000 % Int32))
    this.primaryPlayerQueue_pGDGameGameCanvas = AllBinary.getInstance(PrimaryPlayerQueueFactory)
    this.secondaryPlayerQueue_pGDGameGameCanvas = AllBinary.getInstance(SecondaryPlayerQueueFactory)
    this.features_pGDGameGameCanvas = AllBinary.getInstance(Features)
    this.soundGameFeature_pGDGameGameCanvas = AllBinary.getInstance(GameFeatureFactory).SOUND
    nothing
end


function initGDGameGameCanvas(this::GDGameGameCanvas, abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener), allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        jInitBase(:AllBinaryGameCanvas, this, commandListener, allBinaryGameLayerManager, AllBinary.newBasicHighScoresFactory(abeClientInformation, AllBinary.getInstance(GDGameSoftwareInfo)), AllBinary.newGDGameStaticInitializerFactory(), false)
        initFieldsGDGameGameCanvas(this)
        this.abeClientInformation_pGDGameGameCanvas = abeClientInformation
        nothing
end

function newGDGameGameCanvas(abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener), allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
    initializeJavaClass(GDGameGameCanvas)
    this = GDGameGameCanvas()
    initGDGameGameCanvas(this, abeClientInformation, commandListener, allBinaryGameLayerManager)
    this
end


function initSpecialPaint(this::GDGameGameCanvas)
        jSuperInvoke(AllBinary.initSpecialPaint, AllBinaryGameCanvas, this)
        # Java local class GDStartIntermissionPaintable: defined at the top level of this file
        AllBinary.setStartIntermissionPaintable(this, AllBinary.newGDStartIntermissionPaintable(this))
        nothing
end


function mediaInit(this::GDGameGameCanvas)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, "mediaInit")
        AllBinary.init(AllBinaryMediaManager, AllBinary.getInstance(GDGameSoundsFactory))
        nothing
end


function updateTouch(this::GDGameGameCanvas)
        local gameInfo = AllBinary.getGameInfo(this.gameLayerManager)
        if AllBinary.getGameType(gameInfo) != AllBinary.getInstance(GameTypeFactory).BOT
            local nextTouchInputFactory = AllBinary.getInstance(GDGameTouchButtonsBuilder, AllBinary.getSensorGameUpdateProcessor(this))
            if AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(TouchFeatureFactory).AUTO_HIDE_SHOW_SCREEN_BUTTONS)
                if AllBinary.getCurrentLevel(gameInfo) - AllBinary.getStartLevel(this) >= (1 % Int32)
                    nextTouchInputFactory = AllBinary.getInstance(GDGameNeededTouchButtonsBuilder, AllBinary.getSensorGameUpdateProcessor(this))
                end
            end
            AllBinary.updateCurrentTouchInputFactory(this, nextTouchInputFactory)
        end
        nothing
end


function initConfigurable(this::GDGameGameCanvas, abeClientInformation::jOverloadType(:AbeClientInformationInterface))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        try
            local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
            if AllBinary.isChanged(AllBinary.getInstance(ChangedGameFeatureListener))
                jSuperInvoke(AllBinary.initConfigurable, AllBinaryGameCanvas, this, abeClientInformation)
                AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGameGameCanvas, "Group Manager")
                AllBinary.init(AllBinary.getInstance(GroupLayerManagerListener), (3 % Int32))
                AllBinary.init(AllBinaryVibration)
                AllBinary.setChanged(AllBinary.getInstance(ChangedGameFeatureListener), false)
                if !AllBinary.isRunning(this)
                    return
                end
            else
                AllBinary.addNormalPortion(progressCanvas, (4 % Int32), "Skipping Configurable")
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "initConfigurable", e)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function threadInit(this::GDGameGameCanvas)
        try
            local portion::Int32 = (60 % Int32)
            jSuperInvoke(AllBinary.initApp, AllBinaryGameCanvas, this, this.abeClientInformation_pGDGameGameCanvas)
            if !AllBinary.isRunning(this)
                return
            end
            if !AllBinary.isInitialized(this)
                if !AllBinary.isRunning(this)
                    return
                end
                local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
                AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGameGameCanvas, "Main Processors")
                AllBinary.setWait(this, this.WAIT_pGDGameGameCanvas)
                AllBinary.loadState(this)
                local list = AllBinary.newBasicArrayListD()
                local features = AllBinary.getInstance(Features)
                local gameFeatureFactory = AllBinary.getInstance(GameFeatureFactory)
                if AllBinary.isFeature(features, gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)
                    AllBinary.add(list, AllBinary.newOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer())
                end
                if AllBinary.isFeature(features, gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)
                    AllBinary.add(list, AllBinary.newOptimizedGameInputLayerProcessorForCollidableLayer())
                end
                if AllBinary.isFeature(features, gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)
                    AllBinary.add(list, AllBinary.newOptimizedAllBinaryCollisionLayerProcessorForCollidableLayer())
                end
                if AllBinary.isFeature(features, gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
                    AllBinary.add(list, AllBinary.newOptimizedTickableLayerProcessor())
                end
                AllBinary.setLayerProcessorList(this.gameLayerManager, list)
                AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGameGameCanvas, "Initializing Game")
            end
            AllBinary.buildGameInit(this, false)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "_init", e)
        end
        nothing
end


function buildGameInit(this::GDGameGameCanvas, isProgress)
        AllBinary.loadResources(this, AllBinary.getCurrentLevel(AllBinary.getGameInfo(this.gameLayerManager)))
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        local portion::Int32 = (30 % Int32)
        if isProgress && AllBinary.isMainCanvas(this)
            AllBinary.start(progressCanvas)
            AllBinary.commandAction(AllBinary.getCustomCommandListener(this), AllBinary.getInstance(MyCommandsFactory).SET_DISPLAYABLE, progressCanvas)
            portion = (4 % Int32)
        end
        AllBinary.clear(AllBinary.getInstance(PrimaryPlayerQueueFactory))
        AllBinary.clear(AllBinary.getInstance(SecondaryPlayerQueueFactory))
        AllBinary.cleanup(this.gameLayerManager)
        if !AllBinary.isRunning(this)
            return
        end
        AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGameGameCanvas, "Building Game Level")
        AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGameGameCanvas, "Set Background")
        if !AllBinary.isRunning(this)
            return
        end
        AllBinary.append(this.gameLayerManager, AllBinary.newPlayerGameInputGameLayer((0 % Int32)))
        AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGameGameCanvas, "Ending Custom Build")
        if AllBinary.getGameType(AllBinary.getGameInfo(this.gameLayerManager)) != AllBinary.getInstance(GameTypeFactory).BOT
            nothing
        end
        jSuperInvoke(AllBinary.buildGame, AllBinaryGameCanvas, this, this.portion_pGDGameGameCanvas)
        AllBinary.setEnabled(AllBinary.getStartIntermissionInterface(this), true)
        AllBinary.setEnabled(AllBinary.getEndLevelIntermissionInterface(this), false)
        AllBinary.setGameState(this, this.gameStateFactory.PLAYING_GAME_STATE)
        nothing
end


function setGameState(this::GDGameGameCanvas, gameState::jOverloadType(:GameState))
        jSuperInvoke(AllBinary.setGameState, AllBinaryGameCanvas, this, gameState)
        local intermissionFactory = AllBinary.getInstance(IntermissionFactory)
        if AllBinary.getGameState(this) == this.gameStateFactory.PLAYING_GAME_STATE
            AllBinary.setMainStateProcessor(this, AllBinary.getProcessGameProcessor(this))
        elseif AllBinary.getGameState(this) == intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE || AllBinary.getGameState(this) == intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || AllBinary.getGameState(this) == intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE
            nothing
        else
            AllBinary.setMainStateProcessor(this, AllBinary.getProcessGameProcessor(this))
        end
        nothing
end


function draw(this::GDGameGameCanvas, graphics::jOverloadType(:Graphics))
        AllBinary.clear(this, graphics)
        AllBinary.setBasicColorP(this.basicSetColorUtil, graphics, AllBinary.getForegroundBasicColor(this.gameLayerManager))
        AllBinary.paint(this.gameLayerManager, graphics, (0 % Int32), (0 % Int32))
        AllBinary.paint(this.nonBotPaintable, graphics)
        AllBinary.paint(this.gameSpecificPaintable, graphics)
        AllBinary.paint(this.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas, graphics)
        AllBinary.paint(this.touchPaintable, graphics)
        AllBinary.saveFrame(this.screenCapture)
        local halfHeight::Int32 = AllBinary.getLastHalfHeight(AllBinary.getInstance(GameTickDisplayInfoSingleton))
        AllBinary.drawString(graphics, AllBinary.toString(this.gyroOrientationSensor_pGDGameGameCanvas), (0 % Int32), halfHeight + (30 % Int32) + (60 % Int32), (0 % Int32))
        AllBinary.drawString(graphics, AllBinary.toString(this.accelerometerOrientationSensor_pGDGameGameCanvas), (0 % Int32), halfHeight + (30 % Int32) + (75 % Int32), (0 % Int32))
        AllBinary.paint(AllBinary.getTouchPaintableP(this), graphics)
        nothing
end


function processGame(this::GDGameGameCanvas)
        if AllBinary.isTimeTNT(this.playerTimeDelayHelper_pGDGameGameCanvas)
            if AllBinary.isFeature(this.features_pGDGameGameCanvas, this.soundGameFeature_pGDGameGameCanvas)
                nothing
            end
        end
        jSuperInvoke(AllBinary.processGame, AllBinaryGameCanvas, this)
        AllBinary.update(this.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas)
        nothing
end

# extends StartIntermissionPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDStartIntermissionPaintable <: JObject
    GDStartIntermissionPaintable() = new()
end


function initFieldsGDStartIntermissionPaintable(this::GDStartIntermissionPaintable)
    nothing
end
        

function initGDStartIntermissionPaintable(this::GDStartIntermissionPaintable, combatGameCanvas::jOverloadType(:AllBinaryGameCanvas))
                jInitBase(:StartIntermissionPaintable, this, combatGameCanvas, Any[AllBinary.getInstance(StringUtil).EMPTY_STRING], AllBinary.getInstance(BasicColorFactory).RED, AllBinary.getDefaultFont(Font))
                this.lineYOffsetArray = Int32[(0 % Int32)]
        nothing
end

function newGDStartIntermissionPaintable(combatGameCanvas::jOverloadType(:AllBinaryGameCanvas))
    initializeJavaClass(GDStartIntermissionPaintable)
    this = GDStartIntermissionPaintable()
    initGDStartIntermissionPaintable(this, combatGameCanvas)
    this
end

