<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">Julia desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>#=
 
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
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.game.init.GDGameStaticInitializerFactory
# java-import org.allbinary.game.level.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder
# java-import org.allbinary.input.accelerometer.AccelerometerSensorFactory
# java-import org.allbinary.input.gyro.AllBinaryOrientationSensor
# java-import org.allbinary.input.gyro.GyroSensorFactory
# java-import org.allbinary.media.audio.GDGameSoundsFactory
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
# java-import org.allbinary.animation.special.SpecialAnimation
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.game.GameTypeFactory
# java-import org.allbinary.game.IntermissionFactory
# java-import org.allbinary.canvas.FullScreenUtil
# java-import org.allbinary.debug.DebugFactory
# java-import org.allbinary.debug.NoDebug
# java-import org.allbinary.game.GDGameCommandFactory
# java-import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
# java-import org.allbinary.game.configuration.GameSpeed
# java-import org.allbinary.game.configuration.event.ChangedGameFeatureListener
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GameFeature
# java-import org.allbinary.game.configuration.feature.GameFeatureFactory
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.game.combat.canvas.CombatGameCanvas
# java-import org.allbinary.game.commands.GameCommandsFactory
# java-import org.allbinary.game.displayable.canvas.BaseMenuBehavior
# java-import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
# java-import org.allbinary.game.displayable.canvas.StartIntermissionPaintable
# java-import org.allbinary.game.identification.GroupFactory
# java-import org.allbinary.game.input.PlayerGameInput
# java-import org.allbinary.game.input.event.DownKeyEventHandler
# java-import org.allbinary.game.input.event.UpKeyEventHandler
# java-import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.PaintableLayerComposite
# java-import org.allbinary.game.layer.PlayerGameInputGameLayer
# java-import org.allbinary.game.layer.identification.GroupLayerManagerListener
# java-import org.allbinary.game.layout.BaseGDNodeStats
# java-import org.allbinary.game.layout.GDNodeStatsFactory
# java-import org.allbinary.game.map.GDGeographicMap
# java-import org.allbinary.game.gd.resource.GDResources
# java-import org.allbinary.game.gd.resource.GDLazyResources
# java-import org.allbinary.game.score.BasicHighScoresFactory
# java-import org.allbinary.game.score.NoHighScoresFactory
# java-import org.allbinary.game.state.GameState
# java-import org.allbinary.game.tick.OptimizedTickableLayerProcessor
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.SmallBasicColorCacheFactory
# java-import org.allbinary.graphics.color.BasicColorUtil
# java-import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
# java-import org.allbinary.graphics.displayable.command.MyCommandsFactory
# java-import org.allbinary.media.audio.music.MusicManagerFactory
# java-import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
# java-import org.allbinary.graphics.opengles.CurrentDisplayableFactory
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.graphics.paint.NullPaintable
# java-import org.allbinary.graphics.paint.InitUpdatePaintable
# java-import org.allbinary.graphics.paint.NullInitUpdatePaintable
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.image.ImageCacheFactory
# java-import org.allbinary.layer.event.LayerManagerEventHandler
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.media.AllBinaryVibration
# java-import org.allbinary.media.audio.AllBinaryMediaManager
# java-import org.allbinary.game.displayable.canvas.GameProcessor
# java-import org.allbinary.game.displayable.canvas.InitGameProcessor
# java-import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
# java-import org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory
# java-import org.allbinary.media.audio.PlayerQueue
# java-import org.allbinary.media.audio.PrimaryPlayerQueueFactory
# java-import org.allbinary.media.audio.SecondaryPlayerQueueFactory
# java-import org.allbinary.media.audio.Sound
# java-import org.allbinary.media.audio.music.MusicManager
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

# extends CombatGameCanvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas &lt;: JObject
    basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    imageCache_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    GD_LAYOUT_COLOR_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Int32
    portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Int32
    gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    stringBuilder_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    smallIntegerSingletonFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    gyroOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    accelerometerOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    primaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    secondaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    features_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    soundGameFeature_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas::Any
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0), nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
    this.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(BasicColorUtil)
    this.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(SmallBasicColorCacheFactory)
    this.imageCache_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(ImageCacheFactory)
    this.GD_LAYOUT_COLOR_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = "GDLayout</xsl:text><xsl:value-of select="position()"/><xsl:text>Color"
    this.WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getDelay(AllBinary.getInstance(GameSpeed))
    this.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = (4 % Int32)
    this.gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(GDResources)
    this.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(GDNodeStatsFactory)
    this.stringBuilder_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.newStringMaker()
    this.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(SpecialAnimation)
    this.tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(NullPaintable)
    this.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.newGDGameInputProcessor()
    this.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(DownKeyEventHandler)
    this.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(UpKeyEventHandler)
    this.smallIntegerSingletonFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(SmallIntegerSingletonFactory)
    
    
    this.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.newInitGameProcessor(this)
    this.gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.newGamePerformanceInitUpdatePaintable()
    this.gyroOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(GyroSensorFactory)
    this.accelerometerOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(AccelerometerSensorFactory)
    this.playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.newTimeDelayHelper((2000 % Int32))
    this.primaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(PrimaryPlayerQueueFactory)
    this.secondaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(SecondaryPlayerQueueFactory)
    this.features_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(Features)
    this.soundGameFeature_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(GameFeatureFactory).SOUND
    nothing
end


function initGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener), allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        jInitBase(:CombatGameCanvas, this, commandListener, allBinaryGameLayerManager, AllBinary.getInstance(NoHighScoresFactory), AllBinary.newGDGameStaticInitializerFactory(), false)
        initFieldsGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas(this)
</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>        AllBinary.initProgress(this.imageCache_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        local resourceStringArray = this.gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.resourceStringArray
        this.gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.currentLayoutRequiredTotal = jArrayLength(resourceStringArray)
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>        this.gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.currentLayoutRequiredTotal = (0 % Int32)
</xsl:text></xsl:if>
<xsl:text>        this.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = abeClientInformation
        this.musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.createMusicManager(MusicManagerFactory, AllBinary.getInstance(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory).soundList)
        AllBinary.cleanupGame(this)
        AllBinary.addListener(AllBinary.getInstance(LayerManagerEventHandler), AllBinary.getInstance(GroupLayerManagerListener))
        local backgroundBasicColor = AllBinary.getAndOrCreate(this.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, AllBinary.getARGB(this.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, (255 % Int32), </xsl:text><xsl:choose><xsl:when test="events/events/events/actions[type/value='SceneBackground']"><xsl:for-each select="(events/events/events/actions[type/value='SceneBackground'])[1]/parameters"><xsl:value-of select="translate(translate(text(), '\&quot;', ''), ';', ',')"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="concat('(',r,' % Int32), (',v,' % Int32), (',b,' % Int32)')"/></xsl:otherwise></xsl:choose><xsl:text>))
        local foregroundBasicColor = AllBinary.getAndOrCreate(this.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, AllBinary.getARGB(this.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, (255 % Int32), (255 % Int32) - backgroundBasicColor.red, (255 % Int32) - backgroundBasicColor.green, (255 % Int32) - backgroundBasicColor.blue))
        AllBinary.setBackgroundBasicColor(this.gameLayerManager, backgroundBasicColor)
        AllBinary.setForegroundBasicColor(this.gameLayerManager, foregroundBasicColor)
        nothing
end

function newGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas(abeClientInformation::jOverloadType(:AbeClientInformationInterface), commandListener::jOverloadType(:CommandListener), allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
    initializeJavaClass(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
    this = GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas()
    initGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas(this, abeClientInformation, commandListener, allBinaryGameLayerManager)
    this
end


function getInGameMenuBehavior(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        return AllBinary.getInstance(BaseMenuBehavior)
end


function setProcessGameProcessorInit(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        if AllBinary.isInGame(AllBinary.getInstance(ProgressCanvasFactory))
            AllBinary.setProcessGameProcessor(this, AllBinary.newGameProcessor(this))
            if AllBinary.getMainStateProcessor(this) == this.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
                if AllBinary.getGameState(this) == this.gameStateFactory.PLAYING_GAME_STATE
                    AllBinary.setMainStateProcessor(this, AllBinary.getProcessGameProcessor(this))
                end
            end
        else
            AllBinary.setProcessGameProcessor(this, this.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        end
        nothing
end


function setPlayingGameState(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        AllBinary.setWait(this, this.WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        AllBinary.setGameSpecificPaintableP(this, (let jObject = JAnonymous_org_allbinary_game_canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1()
    jObject.jmethod1 = function (jAnonThis, graphics::jOverloadType(:Graphics))
                AllBinary.paintXY(jAnonThis.specialAnimation, graphics, (0 % Int32), (0 % Int32))
        nothing
    end
    jObject.jmethod2 = function (jAnonThis, graphics::jOverloadType(:Graphics))
                AllBinary.paintThreedXYZ(jAnonThis.specialAnimation, graphics, (0 % Int32), (0 % Int32), (0 % Int32))
        nothing
    end
    jAnonymousInit(jObject, :Paintable)
    jObject.specialAnimation = AllBinary.getInstance(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation)
    jObject
end))
        nothing
end


function open(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        jSuperInvoke(AllBinary.open, CombatGameCanvas, this)
        AllBinary.open(this.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        nothing
end


function close(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        jSuperInvoke(AllBinary.close, CombatGameCanvas, this)
        AllBinary.close(this.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        nothing
end


function initSpecialPaint(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        jSuperInvoke(AllBinary.initSpecialPaint, CombatGameCanvas, this)
        AllBinary.getInstance(GameNotificationEventHandler).enabled = false
        AllBinary.setStartIntermissionPaintable(this, AllBinary.getInstance(NullInitUpdatePaintable))
        nothing
end


function mediaInit(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, "mediaInit")
        AllBinary.init(AllBinaryMediaManager, AllBinary.getInstance(GDGameSoundsFactory))
        nothing
end


function updateTouch(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        local gameInfo = AllBinary.getGameInfo(this.gameLayerManager)
        nothing
end


function initConfigurable(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, abeClientInformation::jOverloadType(:AbeClientInformationInterface))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        try
            local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
            if AllBinary.isChanged(AllBinary.getInstance(ChangedGameFeatureListener))
                jSuperInvoke(AllBinary.initConfigurable, CombatGameCanvas, this, abeClientInformation)
                AllBinary.init(AllBinaryVibration)
                jSuperInvoke(AllBinary.initConfigurablePortion, CombatGameCanvas, this, this.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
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


function threadInit(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        try
            local portion::Int32 = (60 % Int32)
            jSuperInvoke(AllBinary.initApp, CombatGameCanvas, this, this.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
            if !AllBinary.isRunning(this)
                return
            end
            if !AllBinary.isInitialized(this)
                if !AllBinary.isRunning(this)
                    return
                end
                local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
                AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Main Processors")
                AllBinary.setWait(this, this.WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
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
                if AllBinary.isFeature(features, gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)
                    AllBinary.add(list, AllBinary.newOptimizedTickableLayerProcessor())
                end
                AllBinary.setLayerProcessorList(this.gameLayerManager, list)
                AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Initializing Game")
            end
            AllBinary.addPlayerGameInput(this, AllBinary.getPlayerGameInput(this.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas))
            AllBinary.buildGame(this, false)
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>            AllBinary.initOnRun(AllBinary.getInstance(FullScreenUtil), this, AllBinary.getCustomCommandListener(this))
</xsl:text></xsl:if>
<xsl:text>        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "_init", e)
        end
        nothing
end


function buildGame(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, isProgress)
        this.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AllBinary.getInstance(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation, this, this.gameLayerManager)
        AllBinary.setPlayingGameState(this)
        AllBinary.loadResources(this, AllBinary.getCurrentLevel(AllBinary.getGameInfo(this.gameLayerManager)))
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        local portion::Int32 = (30 % Int32)
        if isProgress &amp;&amp; AllBinary.isMainCanvas(this)
            AllBinary.start(progressCanvas)
            AllBinary.commandAction(AllBinary.getCustomCommandListener(this), AllBinary.getInstance(MyCommandsFactory).SET_DISPLAYABLE, progressCanvas)
            portion = (4 % Int32)
        end
        AllBinary.clear(AllBinary.getInstance(PrimaryPlayerQueueFactory))
        AllBinary.clear(AllBinary.getInstance(SecondaryPlayerQueueFactory))
        if !AllBinary.isRunning(this)
            return
        end
        AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Building Game Level")
        local layerManager = AllBinary.getLayerManager(this)
        AllBinary.build(AllBinary.newGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder(layerManager))
        AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Set Background")
        if !AllBinary.isRunning(this)
            return
        end
        AllBinary.addNormalPortion(progressCanvas, this.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Ending Custom Build")
        if AllBinary.getGameType(AllBinary.getGameInfo(this.gameLayerManager)) != AllBinary.getInstance(GameTypeFactory).BOT
            nothing
        end
        jSuperInvoke(AllBinary.buildGame, CombatGameCanvas, this, this.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        AllBinary.setEnabled(AllBinary.getStartIntermissionInterface(this), true)
        AllBinary.setEnabled(AllBinary.getEndLevelIntermissionInterface(this), false)
        AllBinary.setGameState(this, this.gameStateFactory.PLAYING_GAME_STATE)
        nothing
end


function setGameState(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, gameState::jOverloadType(:GameState))
        jSuperInvoke(AllBinary.setGameState, CombatGameCanvas, this, gameState)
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


function draw(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, graphics::jOverloadType(:Graphics))
        AllBinary.clear(this, graphics)
        AllBinary.setBasicColorP(this.basicSetColorUtil, graphics, AllBinary.getForegroundBasicColor(this.gameLayerManager))
        AllBinary.paint(this.tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, graphics)
        AllBinary.paint(this.gameLayerManager, graphics, (0 % Int32), (0 % Int32))
        AllBinary.paint(this.nonBotPaintable, graphics)
        AllBinary.paint(this.gameSpecificPaintable, graphics)
        AllBinary.paint(this.touchPaintable, graphics)
        AllBinary.saveFrame(this.screenCapture)
        AllBinary.paint(AllBinary.getTouchPaintableP(this), graphics)
        nothing
end


function processGame(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        if AllBinary.isTimeTNT(this.playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
            if AllBinary.isFeature(this.features_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, this.soundGameFeature_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
                nothing
            end
        end
        jSuperInvoke(AllBinary.processGame, CombatGameCanvas, this)
        AllBinary.update(this.gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        nothing
end


function processPlayingGame(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        AllBinary.reset(this.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        AllBinary.process(this.musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        AllBinary.process(this.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, this.gameLayerManager, this.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        jSuperInvoke(AllBinary.processPlayingGame, CombatGameCanvas, this)
        AllBinary.process(this.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        AllBinary.log(this.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, this.stringBuilder_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, this)
        nothing
end


function nextSong(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, nextSongSound::jOverloadType(:Sound), leftVolume, rightVolume)
        AllBinary.nextSong(this.musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, nextSongSound, leftVolume, rightVolume)
        nothing
end


function endGameThread(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        jSuperInvoke(AllBinary.endGameThread, CombatGameCanvas, this)
        AllBinary.stop(this.musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        nothing
end


function addCommands(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        local gdGameCommandFactory = AllBinary.getInstance(GDGameCommandFactory)
        local gameCommandsFactory = AllBinary.getInstance(GameCommandsFactory)
        local myCommandsFactory = AllBinary.getInstance(MyCommandsFactory)
        if AllBinary.getInstance(DebugFactory) != AllBinary.getInstance(NoDebug)
            AllBinary.addCommand(this, gameCommandsFactory.START_TRACE)
        end
        AllBinary.addCommand(this, gameCommandsFactory.RESTART_COMMAND)
        AllBinary.addCommand(this, myCommandsFactory.PAUSE_COMMAND)
        AllBinary.addCommand(this, gameCommandsFactory.QUIT_COMMAND)
        nothing
end


function handleRawKey(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, keyCode, deviceId, repeated)
        nothing
        nothing
end


function addKeyInputListener(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, playerGameInput::jOverloadType(:PlayerGameInput))
        jSuperInvoke(AllBinary.addKeyInputListener, CombatGameCanvas, this, playerGameInput)
        AllBinary.addListenerSingleThreaded(AllBinary.getInstanceForPlayer(this.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, AllBinary.getPlayerInputId(playerGameInput)), playerGameInput)
        AllBinary.addListenerSingleThreaded(AllBinary.getInstanceForPlayer(this.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, AllBinary.getPlayerInputId(playerGameInput)), playerGameInput)
        nothing
end


</xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>function removeAllGameKeyInputListenersOnBuild(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        nothing
        nothing
end
</xsl:text></xsl:if>
<xsl:text>

function removeKeyInputListener(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, playerGameInput::jOverloadType(:PlayerGameInput))
        jSuperInvoke(AllBinary.removeKeyInputListener, CombatGameCanvas, this, playerGameInput)
        AllBinary.removeListener(this.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, playerGameInput)
        AllBinary.removeListener(this.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, playerGameInput)
        nothing
end


function setRunning(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, running)
        jSuperInvoke(AllBinary.setRunning, CombatGameCanvas, this, running)
        try
            local features = AllBinary.getInstance(Features)
            if (AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL) || AllBinary.isHTML(J2MEUtil)) &amp;&amp; !running
                local currentDisplayableFactory = AllBinary.getInstance(CurrentDisplayableFactory)
                AllBinary.clearRunnable(currentDisplayableFactory)
                AllBinary.end_(this)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, jInheritedConstant(this, :SET_RUNNING, () -&gt; staticGet_SET_RUNNING(CombatGameCanvas)), e)
        end
        nothing
end


function end2(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        nothing
        nothing
end


function end_(this::GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        try
            jSuperInvoke(AllBinary.end_, CombatGameCanvas, this)
            AllBinary.stop(this.musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
            AllBinary.cleanupManager(this)
            AllBinary.reset(this.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
            AllBinary.reset(AllBinary.getInstance(GDGameGlobals))
            AllBinary.putF(this.logUtil, this.commonStrings.END, this, this.commonStrings.END)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.END, e)
        end
        nothing
end

# extends Paintable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1 &lt;: JObject
    jmethod1::Any
    jmethod2::Any
    specialAnimation::Any
    JAnonymous_org_allbinary_game_canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1() = new()
end
function paint(this::JAnonymous_org_allbinary_game_canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1, graphics::jOverloadType(:Graphics))
    this.jmethod1(this, graphics)
end
function paintThreed(this::JAnonymous_org_allbinary_game_canvas_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_1, graphics::jOverloadType(:Graphics))
    this.jmethod2(this, graphics)
end

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
