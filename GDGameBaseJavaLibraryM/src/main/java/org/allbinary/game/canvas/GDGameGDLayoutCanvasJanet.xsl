<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
# 
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- J2MEUtil/jm_isHTML [&amp; args] (JR/call jfile "../../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(defn- GDGameStaticInitializerFactory/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/init/GDGameStaticInitializerFactory" "jnew_0" args))
(defn- GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder" "jnew_1" args))
(defn- AccelerometerSensorFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/accelerometer/AccelerometerSensorFactory" "jm_getInstance" args))
(defn- GyroSensorFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/input/gyro/GyroSensorFactory" "jm_getInstance" args))
(defn- GDGameSoundsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/GDGameSoundsFactory" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer" "jnew_0" args))
(defn- SpecialAnimation/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/animation/special/SpecialAnimation" "jm_getInstance" args))
(defn- GameTypeFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/GameTypeFactory" "jm_getInstance" args))
(defn- IntermissionFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/IntermissionFactory" "jm_getInstance" args))
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>(defn- FullScreenUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/canvas/FullScreenUtil" "jm_getInstance" args))
(defn- DebugFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/debug/DebugFactory" "jm_getInstance" args))
(defn- NoDebug/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/debug/NoDebug" "jm_getInstance" args))
(defn- GDGameCommandFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/GDGameCommandFactory" "jm_getInstance" args))
(defn- GameSpeed/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/GameSpeed" "jm_getInstance" args))
(defn- ChangedGameFeatureListener/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" "jm_getInstance" args))
(defn- Features/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/game/combat/canvas/CombatGameCanvas :as CombatGameCanvas)
(defn- GameCommandsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(defn- BaseMenuBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/displayable/canvas/BaseMenuBehavior" "jm_getInstance" args))
(defn- GamePerformanceInitUpdatePaintable/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable" "jnew_0" args))
(defn- DownKeyEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/event/DownKeyEventHandler" "jm_getInstance" args))
(defn- UpKeyEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/event/UpKeyEventHandler" "jm_getInstance" args))
(defn- OptimizedGameInputLayerProcessorForCollidableLayer/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer" "jnew_0" args))
(defn- GroupLayerManagerListener/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" "jm_getInstance" args))
(defn- GDNodeStatsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance" args))
(defn- GDResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/gd/resource/GDResources" "jm_getInstance" args))
(defn- NoHighScoresFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/score/NoHighScoresFactory" "jm_getInstance" args))
(defn- OptimizedTickableLayerProcessor/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/tick/OptimizedTickableLayerProcessor" "jnew_0" args))
(defn- ProgressCanvasFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- MyCommandsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" "jm_getInstance" args))
(defn- MusicManagerFactory/jm_createMusicManager [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/music/MusicManagerFactory" "jm_createMusicManager" args))
(defn- GameNotificationEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" "jm_getInstance" args))
(defn- CurrentDisplayableFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/CurrentDisplayableFactory" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- NullPaintable/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))
(defn- NullInitUpdatePaintable/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" "jm_getInstance" args))
(defn- Paintable/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/paint/Paintable" "jnew_0" args))
(defn- ImageCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- LayerManagerEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/layer/event/LayerManagerEventHandler" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- AllBinaryVibration/jm_init [&amp; args] (JR/call jfile "../../../../org/allbinary/media/AllBinaryVibration" "jm_init" args))
(defn- AllBinaryMediaManager/jm_init [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/AllBinaryMediaManager" "jm_init" args))
(defn- GameProcessor/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/displayable/canvas/GameProcessor" "jnew_1" args))
(defn- InitGameProcessor/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/displayable/canvas/InitGameProcessor" "jnew_1" args))
(defn- GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory" "jm_getInstance" args))
(defn- PrimaryPlayerQueueFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory" "jm_getInstance" args))
(defn- SecondaryPlayerQueueFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- GDGameInputProcessor/jnew_0 [&amp; args] (JR/call jfile "./GDGameInputProcessor" "jnew_0" args))
(defn- GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))

# Java class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
(var jproto nil)
(var jnew_3 nil)
(var jm_getInGameMenuBehavior nil)
(var jm_setProcessGameProcessorInit nil)
(var jm_setPlayingGameState nil)
(var jm_open nil)
(var jm_close nil)
(var jm_initSpecialPaint nil)
(var jm_mediaInit nil)
(var jm_updateTouch nil)
(var jm_initConfigurable nil)
(var jm_threadInit nil)
(var jm_buildGame nil)
(var jm_setGameState nil)
(var jm_draw nil)
(var jm_processGame nil)
(var jm_processPlayingGame nil)
(var jm_nextSong nil)
(var jm_endGameThread nil)
(var jm_addCommands nil)
(var jm_handleRawKey nil)
(var jm_addKeyInputListener nil)
(var jm_removeAllGameKeyInputListenersOnBuild nil)
(var jm_removeKeyInputListener nil)
(var jm_setRunning nil)
(var jm_end2 nil)
(var jm_end nil)

    
(set jnew_3 (fn jnew_3 [_abeClientInformation _commandListener _allBinaryGameLayerManager]
    (var this (JR/constructorTable @{:jclass "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas" :jname "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas" :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_imageCache nil :f_GD_LAYOUT_COLOR nil :f_WAIT 0 :f_portion 0 :f_gdResources nil :f_gdNodeStatsFactory nil :f_stringBuilder nil :f_specialAnimation nil :f_tileLayerPaintable nil :f_gdGameInputProcessor nil :f_downKeyEventHandler nil :f_upKeyEventHandler nil :f_smallIntegerSingletonFactory nil :f_musicManager nil :f_abeClientInformation nil :f_initGameProcessor nil :f_gamePerformanceInitUpdatePaintable nil :f_gyroOrientationSensor nil :f_accelerometerOrientationSensor nil :f_playerTimeDelayHelper nil :f_primaryPlayerQueue nil :f_secondaryPlayerQueue nil :f_features nil :f_soundGameFeature nil} jproto))
        (JR/initReceiver this CombatGameCanvas/jproto CombatGameCanvas/jnew_5 _commandListener _allBinaryGameLayerManager (NoHighScoresFactory/jm_getInstance) (GDGameStaticInitializerFactory/jnew_0) false)
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_imageCache (ImageCacheFactory/jm_getInstance))
    (put this :f_GD_LAYOUT_COLOR "GDLayout1Color")
    (put this :f_WAIT (JR/invoke (GameSpeed/jm_getInstance) :jm_getDelay))
    (put this :f_portion 4)
    (put this :f_gdResources (GDResources/jm_getInstance))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance))
    (put this :f_stringBuilder (StringMaker/jnew_0))
    (put this :f_specialAnimation (SpecialAnimation/jm_getInstance))
    (put this :f_tileLayerPaintable (NullPaintable/jm_getInstance))
    (put this :f_gdGameInputProcessor (GDGameInputProcessor/jnew_0))
    (put this :f_downKeyEventHandler (DownKeyEventHandler/jm_getInstance))
    (put this :f_upKeyEventHandler (UpKeyEventHandler/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    
    
    (put this :f_initGameProcessor (InitGameProcessor/jnew_1 this))
    (put this :f_gamePerformanceInitUpdatePaintable (GamePerformanceInitUpdatePaintable/jnew_0))
    (put this :f_gyroOrientationSensor (GyroSensorFactory/jm_getInstance))
    (put this :f_accelerometerOrientationSensor (AccelerometerSensorFactory/jm_getInstance))
    (put this :f_playerTimeDelayHelper (TimeDelayHelper/jnew_1 2000))
    (put this :f_primaryPlayerQueue (PrimaryPlayerQueueFactory/jm_getInstance))
    (put this :f_secondaryPlayerQueue (SecondaryPlayerQueueFactory/jm_getInstance))
    (put this :f_features (Features/jm_getInstance))
    (put this :f_soundGameFeature ((GameFeatureFactory/jm_getInstance) :f_SOUND))
        (set ((this :f_gdResources) :f_currentLayoutRequiredTotal) 0)
        (set (this :f_abeClientInformation) _abeClientInformation)
        (set (this :f_musicManager) (MusicManagerFactory/jm_createMusicManager ((GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory/jm_getInstance) :f_soundList)))
        (JR/invoke this :jm_cleanupGame)
        (JR/invoke (LayerManagerEventHandler/jm_getInstance) :jm_addListener (GroupLayerManagerListener/jm_getInstance))
        (var _backgroundBasicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 99 99 99)))
        (var _foregroundBasicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 (JR/i32 (- 255 (_backgroundBasicColor :f_red))) (JR/i32 (- 255 (_backgroundBasicColor :f_green))) (JR/i32 (- 255 (_backgroundBasicColor :f_blue))))))
        (JR/invoke (this :f_gameLayerManager) :jm_setBackgroundBasicColor _backgroundBasicColor)
        (JR/invoke (this :f_gameLayerManager) :jm_setForegroundBasicColor _foregroundBasicColor)
    this))
    
(set jm_getInGameMenuBehavior (fn jm_getInGameMenuBehavior [this]
        (BaseMenuBehavior/jm_getInstance)))
    
(set jm_setProcessGameProcessorInit (fn jm_setProcessGameProcessorInit [this]
        (if (JR/invoke (ProgressCanvasFactory/jm_getInstance) :jm_isInGame)
            (do
            (JR/invoke this :jm_setProcessGameProcessor (GameProcessor/jnew_1 this))
            (if (= (JR/invoke this :jm_getMainStateProcessor) (this :f_initGameProcessor))
                (do
                (if (= (JR/invoke this :jm_getGameState) ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))
                    (do
                    (JR/invoke this :jm_setMainStateProcessor (JR/invoke this :jm_getProcessGameProcessor)))))))
            (do
            (JR/invoke this :jm_setProcessGameProcessor (this :f_initGameProcessor))))))
    
(set jm_setPlayingGameState (fn jm_setPlayingGameState [this]
        (JR/invoke this :jm_setWait (this :f_WAIT))
        (JR/invoke this :jm_setGameSpecificPaintableP (let [janonymousThis (Paintable/jnew_0)] (put janonymousThis :f_specialAnimation (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation/jm_getInstance)) (put janonymousThis :jm_paint_1 (fn [janonymousThis _graphics]
                (JR/invoke (this :f_specialAnimation) :jm_paintXY _graphics 0 0))) (put janonymousThis :jm_paint (get janonymousThis :jm_paint_1)) (put janonymousThis :jm_paintThreed_1 (fn [janonymousThis _graphics]
                (JR/invoke (this :f_specialAnimation) :jm_paintThreedXYZ _graphics 0 0 0))) (put janonymousThis :jm_paintThreed (get janonymousThis :jm_paintThreed_1)) janonymousThis))))
    
(set jm_open (fn jm_open [this]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_open)
        (JR/invoke (this :f_specialAnimation) :jm_open)))
    
(set jm_close (fn jm_close [this]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_close)
        (JR/invoke (this :f_specialAnimation) :jm_close)))
    
(set jm_initSpecialPaint (fn jm_initSpecialPaint [this]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_initSpecialPaint)
        (set ((GameNotificationEventHandler/jm_getInstance) :f_enabled) false)
        (JR/invoke this :jm_setStartIntermissionPaintable (NullInitUpdatePaintable/jm_getInstance))))
    
(set jm_mediaInit (fn jm_mediaInit [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "mediaInit")
        (AllBinaryMediaManager/jm_init (GDGameSoundsFactory/jm_getInstance))))
    
(set jm_updateTouch (fn jm_updateTouch [this]
        (var _gameInfo (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo))))
    
(set jm_initConfigurable (fn jm_initConfigurable [this _abeClientInformation]
    (label jreturn
        (try
            (do
            (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
            (if (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_isChanged)
                (do
                (JR/invokeFrom CombatGameCanvas/jproto this :jm_initConfigurable _abeClientInformation)
                (AllBinaryVibration/jm_init)
                (JR/invokeFrom CombatGameCanvas/jproto this :jm_initConfigurablePortion (this :f_portion))
                (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_setChanged false)
                (if (not (JR/invoke this :jm_isRunning))
                    (do
                    (return jreturn))))
                (do
                (JR/invoke _progressCanvas :jm_addNormalPortion 4 "Skipping Configurable"))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "initConfigurable" _e)))))))
    
(set jm_threadInit (fn jm_threadInit [this]
    (label jreturn
        (try
            (do
            (var _portion 60)
            (JR/invokeFrom CombatGameCanvas/jproto this :jm_initApp (this :f_abeClientInformation))
            (if (not (JR/invoke this :jm_isRunning))
                (do
                (return jreturn)))
            (if (not (JR/invoke this :jm_isInitialized))
                (do
                (if (not (JR/invoke this :jm_isRunning))
                    (do
                    (return jreturn)))
                (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
                (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Main Processors")
                (JR/invoke this :jm_setWait (this :f_WAIT))
                (JR/invoke this :jm_loadState)
                (var _list (BasicArrayListD/jnew_0))
                (var _features (Features/jm_getInstance))
                (var _gameFeatureFactory (GameFeatureFactory/jm_getInstance))
                (if (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                    (do
                    (JR/invoke _list :jm_add (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_GAME_INPUT_LAYER_PROCESSOR))
                    (do
                    (JR/invoke _list :jm_add (OptimizedGameInputLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_TICKABLE_LAYER_PROCESSOR))
                    (do
                    (JR/invoke _list :jm_add (OptimizedTickableLayerProcessor/jnew_0))))
                (JR/invoke (this :f_gameLayerManager) :jm_setLayerProcessorList _list)
                (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Initializing Game")))
            (JR/invoke this :jm_addPlayerGameInput (JR/invoke (this :f_gdGameInputProcessor) :jm_getPlayerGameInput))
            (JR/invoke this :jm_buildGame false)
            (JR/invoke (FullScreenUtil/jm_getInstance) :jm_initOnRun this (JR/invoke this :jm_getCustomCommandListener)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "_init" _e)))))))
    
(set jm_buildGame (fn jm_buildGame [this _isProgress]
        (set (this :f_specialAnimation) (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation/jm_getInstance this (this :f_gameLayerManager)))
        (JR/invoke this :jm_setPlayingGameState)
        (JR/invoke this :jm_loadResources (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getCurrentLevel))
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (var _portion 30)
        (if (and _isProgress (JR/invoke this :jm_isMainCanvas))
            (do
            (JR/invoke _progressCanvas :jm_start)
            (JR/invoke (JR/invoke this :jm_getCustomCommandListener) :jm_commandAction ((MyCommandsFactory/jm_getInstance) :f_SET_DISPLAYABLE) _progressCanvas)
            (set _portion 4)))
        (JR/invoke (PrimaryPlayerQueueFactory/jm_getInstance) :jm_clear)
        (JR/invoke (SecondaryPlayerQueueFactory/jm_getInstance) :jm_clear)
        (if (not (JR/invoke this :jm_isRunning))
            (do
            (break)))
        (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Building Game Level")
        (var _layerManager (JR/invoke this :jm_getLayerManager))
        (JR/invoke (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder/jnew_1 _layerManager) :jm_build)
        (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Set Background")
        (if (not (JR/invoke this :jm_isRunning))
            (do
            (break)))
        (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Ending Custom Build")
        (if (not= (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getGameType) ((GameTypeFactory/jm_getInstance) :f_BOT))
            (do
            nil))
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_buildGame (this :f_portion))
        (JR/invoke (JR/invoke this :jm_getStartIntermissionInterface) :jm_setEnabled true)
        (JR/invoke (JR/invoke this :jm_getEndLevelIntermissionInterface) :jm_setEnabled false)
        (JR/invoke this :jm_setGameState ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))))
    
(set jm_setGameState (fn jm_setGameState [this _gameState]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_setGameState _gameState)
        (var _intermissionFactory (IntermissionFactory/jm_getInstance))
        (if (= (JR/invoke this :jm_getGameState) ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))
            (do
            (JR/invoke this :jm_setMainStateProcessor (JR/invoke this :jm_getProcessGameProcessor)))
            (if (or (or (= (JR/invoke this :jm_getGameState) (_intermissionFactory :f_WAIT_LEVEL_INTERMISSION_GAME_STATE)) (= (JR/invoke this :jm_getGameState) (_intermissionFactory :f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) (= (JR/invoke this :jm_getGameState) (_intermissionFactory :f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)))
            (do
            nil)
            (do
            (JR/invoke this :jm_setMainStateProcessor (JR/invoke this :jm_getProcessGameProcessor)))))))
    
(set jm_draw (fn jm_draw [this _graphics]
        (JR/invoke this :jm_clear _graphics)
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP _graphics (JR/invoke (this :f_gameLayerManager) :jm_getForegroundBasicColor))
        (JR/invoke (this :f_tileLayerPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_gameLayerManager) :jm_paint _graphics 0 0)
        (JR/invoke (this :f_nonBotPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_gameSpecificPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_touchPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_screenCapture) :jm_saveFrame)
        (JR/invoke (JR/invoke this :jm_getTouchPaintableP) :jm_paint _graphics)))
    
(set jm_processGame (fn jm_processGame [this]
        (if (JR/invoke (this :f_playerTimeDelayHelper) :jm_isTimeTNT)
            (do
            (if (JR/invoke (this :f_features) :jm_isFeature (this :f_soundGameFeature))
                (do
                nil))))
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_processGame)
        (JR/invoke (this :f_gamePerformanceInitUpdatePaintable) :jm_update)))
    
(set jm_processPlayingGame (fn jm_processPlayingGame [this]
        (JR/invoke (this :f_gdNodeStatsFactory) :jm_reset)
        (JR/invoke (this :f_musicManager) :jm_process)
        (JR/invoke (this :f_gdGameInputProcessor) :jm_process (this :f_gameLayerManager) (this :f_specialAnimation))
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_processPlayingGame)
        (JR/invoke (this :f_specialAnimation) :jm_process)
        (JR/invoke (this :f_gdNodeStatsFactory) :jm_log (this :f_stringBuilder) this)))
    
(set jm_nextSong (fn jm_nextSong [this _nextSongSound _leftVolume _rightVolume]
        (JR/invoke (this :f_musicManager) :jm_nextSong _nextSongSound _leftVolume _rightVolume)))
    
(set jm_endGameThread (fn jm_endGameThread [this]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_endGameThread)
        (JR/invoke (this :f_musicManager) :jm_stop)))
    
(set jm_addCommands (fn jm_addCommands [this]
        (var _gdGameCommandFactory (GDGameCommandFactory/jm_getInstance))
        (var _gameCommandsFactory (GameCommandsFactory/jm_getInstance))
        (var _myCommandsFactory (MyCommandsFactory/jm_getInstance))
        (if (not= (DebugFactory/jm_getInstance) (NoDebug/jm_getInstance))
            (do
            (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_START_TRACE))))
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_RESTART_COMMAND))
        (JR/invoke this :jm_addCommand (_myCommandsFactory :f_PAUSE_COMMAND))
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_QUIT_COMMAND))))
    
(set jm_handleRawKey (fn jm_handleRawKey [this _keyCode _deviceId _repeated]
    nil))
    
(set jm_addKeyInputListener (fn jm_addKeyInputListener [this _playerGameInput]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_addKeyInputListener _playerGameInput)
        (JR/invoke (JR/invoke (this :f_downKeyEventHandler) :jm_getInstanceForPlayer (JR/invoke _playerGameInput :jm_getPlayerInputId)) :jm_addListenerSingleThreaded _playerGameInput)
        (JR/invoke (JR/invoke (this :f_upKeyEventHandler) :jm_getInstanceForPlayer (JR/invoke _playerGameInput :jm_getPlayerInputId)) :jm_addListenerSingleThreaded _playerGameInput)))
    
(set jm_removeAllGameKeyInputListenersOnBuild (fn jm_removeAllGameKeyInputListenersOnBuild [this]
    nil))
    
(set jm_removeKeyInputListener (fn jm_removeKeyInputListener [this _playerGameInput]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_removeKeyInputListener _playerGameInput)
        (JR/invoke (this :f_downKeyEventHandler) :jm_removeListener _playerGameInput)
        (JR/invoke (this :f_upKeyEventHandler) :jm_removeListener _playerGameInput)))
    
(set jm_setRunning (fn jm_setRunning [this _running]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_setRunning _running)
        (try
            (do
            (var _features (Features/jm_getInstance))
            (if (and (or (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL)) (J2MEUtil/jm_isHTML)) (not _running))
                (do
                (var _currentDisplayableFactory (CurrentDisplayableFactory/jm_getInstance))
                (JR/invoke _currentDisplayableFactory :jm_clearRunnable)
                (JR/invoke this :jm_end))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this (CombatGameCanvas/jstatic_SET_RUNNING) _e))))))
    
(set jm_end2 (fn jm_end2 [this]
    nil))
    
(set jm_end (fn jm_end [this]
        (try
            (do
            (JR/invokeFrom CombatGameCanvas/jproto this :jm_end)
            (JR/invoke (this :f_musicManager) :jm_stop)
            (JR/invoke this :jm_cleanupManager)
            (JR/invoke (this :f_specialAnimation) :jm_reset)
            (JR/invoke (GDGameGlobals/jm_getInstance) :jm_reset)
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_END)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_END) _e))))))

(set jproto (table/setproto @{:java-type "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas" :java-interfaces [] :jm_getInGameMenuBehavior jm_getInGameMenuBehavior :jm_getInGameMenuBehavior_0 jm_getInGameMenuBehavior :jm_setProcessGameProcessorInit jm_setProcessGameProcessorInit :jm_setProcessGameProcessorInit_0 jm_setProcessGameProcessorInit :jm_setPlayingGameState jm_setPlayingGameState :jm_setPlayingGameState_0 jm_setPlayingGameState :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_initSpecialPaint jm_initSpecialPaint :jm_initSpecialPaint_0 jm_initSpecialPaint :jm_mediaInit jm_mediaInit :jm_mediaInit_0 jm_mediaInit :jm_updateTouch jm_updateTouch :jm_updateTouch_0 jm_updateTouch :jm_initConfigurable jm_initConfigurable :types_jm_initConfigurable_1 ["Any" "AbeClientInformationInterface" ]  :jm_initConfigurable_1 jm_initConfigurable :jm_threadInit jm_threadInit :jm_threadInit_0 jm_threadInit :jm_buildGame jm_buildGame :jm_buildGame_1 jm_buildGame :jm_setGameState jm_setGameState :types_jm_setGameState_1 ["Any" "GameState" ]  :jm_setGameState_1 jm_setGameState :jm_draw jm_draw :types_jm_draw_1 ["Any" "Graphics" ]  :jm_draw_1 jm_draw :jm_processGame jm_processGame :jm_processGame_0 jm_processGame :jm_processPlayingGame jm_processPlayingGame :jm_processPlayingGame_0 jm_processPlayingGame :jm_nextSong jm_nextSong :types_jm_nextSong_3 ["Any" "Sound" "INT" "INT" ]  :jm_nextSong_3 jm_nextSong :jm_endGameThread jm_endGameThread :jm_endGameThread_0 jm_endGameThread :jm_addCommands jm_addCommands :jm_addCommands_0 jm_addCommands :jm_handleRawKey jm_handleRawKey :jm_handleRawKey_3 jm_handleRawKey :jm_addKeyInputListener jm_addKeyInputListener :types_jm_addKeyInputListener_1 ["Any" "PlayerGameInput" ]  :jm_addKeyInputListener_1 jm_addKeyInputListener :jm_removeAllGameKeyInputListenersOnBuild jm_removeAllGameKeyInputListenersOnBuild :jm_removeAllGameKeyInputListenersOnBuild_0 jm_removeAllGameKeyInputListenersOnBuild :jm_removeKeyInputListener jm_removeKeyInputListener :types_jm_removeKeyInputListener_1 ["Any" "PlayerGameInput" ]  :jm_removeKeyInputListener_1 jm_removeKeyInputListener :jm_setRunning jm_setRunning :jm_setRunning_1 jm_setRunning :jm_end2 jm_end2 :jm_end2_0 jm_end2 :jm_end jm_end :jm_end_0 jm_end} CombatGameCanvas/jproto))
</xsl:text></xsl:when><xsl:otherwise><xsl:text>(defn- DebugFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/debug/DebugFactory" "jm_getInstance" args))
(defn- NoDebug/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/debug/NoDebug" "jm_getInstance" args))
(defn- GDGameCommandFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/GDGameCommandFactory" "jm_getInstance" args))
(defn- GameSpeed/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/GameSpeed" "jm_getInstance" args))
(defn- ChangedGameFeatureListener/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" "jm_getInstance" args))
(defn- Features/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/game/combat/canvas/CombatGameCanvas :as CombatGameCanvas)
(defn- GameCommandsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(defn- BaseMenuBehavior/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/displayable/canvas/BaseMenuBehavior" "jm_getInstance" args))
(defn- GamePerformanceInitUpdatePaintable/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable" "jnew_0" args))
(defn- DownKeyEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/event/DownKeyEventHandler" "jm_getInstance" args))
(defn- UpKeyEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/event/UpKeyEventHandler" "jm_getInstance" args))
(defn- OptimizedGameInputLayerProcessorForCollidableLayer/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer" "jnew_0" args))
(defn- GroupLayerManagerListener/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener" "jm_getInstance" args))
(defn- GDNodeStatsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDNodeStatsFactory" "jm_getInstance" args))
(defn- GDResources/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/gd/resource/GDResources" "jm_getInstance" args))
(defn- NoHighScoresFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/score/NoHighScoresFactory" "jm_getInstance" args))
(defn- OptimizedTickableLayerProcessor/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/tick/OptimizedTickableLayerProcessor" "jnew_0" args))
(defn- ProgressCanvasFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- SmallBasicColorCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory" "jm_getInstance" args))
(defn- BasicColorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorUtil" "jm_getInstance" args))
(defn- MyCommandsFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" "jm_getInstance" args))
(defn- MusicManagerFactory/jm_createMusicManager [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/music/MusicManagerFactory" "jm_createMusicManager" args))
(defn- GameNotificationEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" "jm_getInstance" args))
(defn- CurrentDisplayableFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/CurrentDisplayableFactory" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- NullPaintable/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))
(defn- NullInitUpdatePaintable/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" "jm_getInstance" args))
(defn- Paintable/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/paint/Paintable" "jnew_0" args))
(defn- ImageCacheFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/image/ImageCacheFactory" "jm_getInstance" args))
(defn- LayerManagerEventHandler/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/layer/event/LayerManagerEventHandler" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- AllBinaryVibration/jm_init [&amp; args] (JR/call jfile "../../../../org/allbinary/media/AllBinaryVibration" "jm_init" args))
(defn- AllBinaryMediaManager/jm_init [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/AllBinaryMediaManager" "jm_init" args))
(defn- GameProcessor/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/displayable/canvas/GameProcessor" "jnew_1" args))
(defn- InitGameProcessor/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/displayable/canvas/InitGameProcessor" "jnew_1" args))
(defn- GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory" "jm_getInstance" args))
(defn- PrimaryPlayerQueueFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory" "jm_getInstance" args))
(defn- SecondaryPlayerQueueFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [&amp; args] (JR/call jfile "../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- GDGameInputProcessor/jnew_0 [&amp; args] (JR/call jfile "./GDGameInputProcessor" "jnew_0" args))
(defn- GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation/jm_getInstance [&amp; args] (JR/call jfile "./GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "./GDGameGlobals" "jm_getInstance" args))

# Java class GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
(var jproto nil)
(var jnew_3 nil)
(var jm_getInGameMenuBehavior nil)
(var jm_setProcessGameProcessorInit nil)
(var jm_setPlayingGameState nil)
(var jm_open nil)
(var jm_close nil)
(var jm_initSpecialPaint nil)
(var jm_mediaInit nil)
(var jm_updateTouch nil)
(var jm_initConfigurable nil)
(var jm_threadInit nil)
(var jm_buildGame nil)
(var jm_setGameState nil)
(var jm_draw nil)
(var jm_processGame nil)
(var jm_processPlayingGame nil)
(var jm_nextSong nil)
(var jm_endGameThread nil)
(var jm_addCommands nil)
(var jm_handleRawKey nil)
(var jm_addKeyInputListener nil)
(var jm_removeKeyInputListener nil)
(var jm_setRunning nil)
(var jm_end2 nil)
(var jm_end nil)

    
(set jnew_3 (fn jnew_3 [_abeClientInformation _commandListener _allBinaryGameLayerManager]
    (var this (JR/constructorTable @{:jclass "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas" :jname "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas" :f_basicColorUtil nil :f_smallBasicColorCacheFactory nil :f_imageCache nil :f_GD_LAYOUT_COLOR nil :f_WAIT 0 :f_portion 0 :f_gdResources nil :f_gdNodeStatsFactory nil :f_stringBuilder nil :f_specialAnimation nil :f_tileLayerPaintable nil :f_gdGameInputProcessor nil :f_downKeyEventHandler nil :f_upKeyEventHandler nil :f_smallIntegerSingletonFactory nil :f_musicManager nil :f_abeClientInformation nil :f_initGameProcessor nil :f_gamePerformanceInitUpdatePaintable nil :f_gyroOrientationSensor nil :f_accelerometerOrientationSensor nil :f_playerTimeDelayHelper nil :f_primaryPlayerQueue nil :f_secondaryPlayerQueue nil :f_features nil :f_soundGameFeature nil} jproto))
        (JR/initReceiver this CombatGameCanvas/jproto CombatGameCanvas/jnew_5 _commandListener _allBinaryGameLayerManager (NoHighScoresFactory/jm_getInstance) (GDGameStaticInitializerFactory/jnew_0) false)
    (put this :f_basicColorUtil (BasicColorUtil/jm_getInstance))
    (put this :f_smallBasicColorCacheFactory (SmallBasicColorCacheFactory/jm_getInstance))
    (put this :f_imageCache (ImageCacheFactory/jm_getInstance))
    (put this :f_GD_LAYOUT_COLOR "GDLayout2Color")
    (put this :f_WAIT (JR/invoke (GameSpeed/jm_getInstance) :jm_getDelay))
    (put this :f_portion 4)
    (put this :f_gdResources (GDResources/jm_getInstance))
    (put this :f_gdNodeStatsFactory (GDNodeStatsFactory/jm_getInstance))
    (put this :f_stringBuilder (StringMaker/jnew_0))
    (put this :f_specialAnimation (SpecialAnimation/jm_getInstance))
    (put this :f_tileLayerPaintable (NullPaintable/jm_getInstance))
    (put this :f_gdGameInputProcessor (GDGameInputProcessor/jnew_0))
    (put this :f_downKeyEventHandler (DownKeyEventHandler/jm_getInstance))
    (put this :f_upKeyEventHandler (UpKeyEventHandler/jm_getInstance))
    (put this :f_smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
    
    
    (put this :f_initGameProcessor (InitGameProcessor/jnew_1 this))
    (put this :f_gamePerformanceInitUpdatePaintable (GamePerformanceInitUpdatePaintable/jnew_0))
    (put this :f_gyroOrientationSensor (GyroSensorFactory/jm_getInstance))
    (put this :f_accelerometerOrientationSensor (AccelerometerSensorFactory/jm_getInstance))
    (put this :f_playerTimeDelayHelper (TimeDelayHelper/jnew_1 2000))
    (put this :f_primaryPlayerQueue (PrimaryPlayerQueueFactory/jm_getInstance))
    (put this :f_secondaryPlayerQueue (SecondaryPlayerQueueFactory/jm_getInstance))
    (put this :f_features (Features/jm_getInstance))
    (put this :f_soundGameFeature ((GameFeatureFactory/jm_getInstance) :f_SOUND))
        (JR/invoke (this :f_imageCache) :jm_initProgress)
        (var _resourceStringArray ((this :f_gdResources) :f_resourceStringArray))
        (set ((this :f_gdResources) :f_currentLayoutRequiredTotal) (length _resourceStringArray))
        (set (this :f_abeClientInformation) _abeClientInformation)
        (set (this :f_musicManager) (MusicManagerFactory/jm_createMusicManager ((GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory/jm_getInstance) :f_soundList)))
        (JR/invoke this :jm_cleanupGame)
        (JR/invoke (LayerManagerEventHandler/jm_getInstance) :jm_addListener (GroupLayerManagerListener/jm_getInstance))
        (var _backgroundBasicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 209 209 209)))
        (var _foregroundBasicColor (JR/invoke (this :f_smallBasicColorCacheFactory) :jm_getAndOrCreate (JR/invoke (this :f_basicColorUtil) :jm_getARGB 255 (JR/i32 (- 255 (_backgroundBasicColor :f_red))) (JR/i32 (- 255 (_backgroundBasicColor :f_green))) (JR/i32 (- 255 (_backgroundBasicColor :f_blue))))))
        (JR/invoke (this :f_gameLayerManager) :jm_setBackgroundBasicColor _backgroundBasicColor)
        (JR/invoke (this :f_gameLayerManager) :jm_setForegroundBasicColor _foregroundBasicColor)
    this))
    
(set jm_getInGameMenuBehavior (fn jm_getInGameMenuBehavior [this]
        (BaseMenuBehavior/jm_getInstance)))
    
(set jm_setProcessGameProcessorInit (fn jm_setProcessGameProcessorInit [this]
        (if (JR/invoke (ProgressCanvasFactory/jm_getInstance) :jm_isInGame)
            (do
            (JR/invoke this :jm_setProcessGameProcessor (GameProcessor/jnew_1 this))
            (if (= (JR/invoke this :jm_getMainStateProcessor) (this :f_initGameProcessor))
                (do
                (if (= (JR/invoke this :jm_getGameState) ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))
                    (do
                    (JR/invoke this :jm_setMainStateProcessor (JR/invoke this :jm_getProcessGameProcessor)))))))
            (do
            (JR/invoke this :jm_setProcessGameProcessor (this :f_initGameProcessor))))))
    
(set jm_setPlayingGameState (fn jm_setPlayingGameState [this]
        (JR/invoke this :jm_setWait (this :f_WAIT))
        (JR/invoke this :jm_setGameSpecificPaintableP (let [janonymousThis (Paintable/jnew_0)] (put janonymousThis :f_specialAnimation (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation/jm_getInstance)) (put janonymousThis :jm_paint_1 (fn [janonymousThis _graphics]
                (JR/invoke (this :f_specialAnimation) :jm_paintXY _graphics 0 0))) (put janonymousThis :jm_paint (get janonymousThis :jm_paint_1)) (put janonymousThis :jm_paintThreed_1 (fn [janonymousThis _graphics]
                (JR/invoke (this :f_specialAnimation) :jm_paintThreedXYZ _graphics 0 0 0))) (put janonymousThis :jm_paintThreed (get janonymousThis :jm_paintThreed_1)) janonymousThis))))
    
(set jm_open (fn jm_open [this]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_open)
        (JR/invoke (this :f_specialAnimation) :jm_open)))
    
(set jm_close (fn jm_close [this]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_close)
        (JR/invoke (this :f_specialAnimation) :jm_close)))
    
(set jm_initSpecialPaint (fn jm_initSpecialPaint [this]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_initSpecialPaint)
        (set ((GameNotificationEventHandler/jm_getInstance) :f_enabled) false)
        (JR/invoke this :jm_setStartIntermissionPaintable (NullInitUpdatePaintable/jm_getInstance))))
    
(set jm_mediaInit (fn jm_mediaInit [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "mediaInit")
        (AllBinaryMediaManager/jm_init (GDGameSoundsFactory/jm_getInstance))))
    
(set jm_updateTouch (fn jm_updateTouch [this]
        (var _gameInfo (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo))))
    
(set jm_initConfigurable (fn jm_initConfigurable [this _abeClientInformation]
    (label jreturn
        (try
            (do
            (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
            (if (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_isChanged)
                (do
                (JR/invokeFrom CombatGameCanvas/jproto this :jm_initConfigurable _abeClientInformation)
                (AllBinaryVibration/jm_init)
                (JR/invokeFrom CombatGameCanvas/jproto this :jm_initConfigurablePortion (this :f_portion))
                (JR/invoke (ChangedGameFeatureListener/jm_getInstance) :jm_setChanged false)
                (if (not (JR/invoke this :jm_isRunning))
                    (do
                    (return jreturn))))
                (do
                (JR/invoke _progressCanvas :jm_addNormalPortion 4 "Skipping Configurable"))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "initConfigurable" _e)))))))
    
(set jm_threadInit (fn jm_threadInit [this]
    (label jreturn
        (try
            (do
            (var _portion 60)
            (JR/invokeFrom CombatGameCanvas/jproto this :jm_initApp (this :f_abeClientInformation))
            (if (not (JR/invoke this :jm_isRunning))
                (do
                (return jreturn)))
            (if (not (JR/invoke this :jm_isInitialized))
                (do
                (if (not (JR/invoke this :jm_isRunning))
                    (do
                    (return jreturn)))
                (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
                (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Main Processors")
                (JR/invoke this :jm_setWait (this :f_WAIT))
                (JR/invoke this :jm_loadState)
                (var _list (BasicArrayListD/jnew_0))
                (var _features (Features/jm_getInstance))
                (var _gameFeatureFactory (GameFeatureFactory/jm_getInstance))
                (if (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                    (do
                    (JR/invoke _list :jm_add (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_GAME_INPUT_LAYER_PROCESSOR))
                    (do
                    (JR/invoke _list :jm_add (OptimizedGameInputLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_TICKABLE_LAYER_PROCESSOR))
                    (do
                    (JR/invoke _list :jm_add (OptimizedTickableLayerProcessor/jnew_0))))
                (JR/invoke (this :f_gameLayerManager) :jm_setLayerProcessorList _list)
                (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Initializing Game")))
            (JR/invoke this :jm_addPlayerGameInput (JR/invoke (this :f_gdGameInputProcessor) :jm_getPlayerGameInput))
            (JR/invoke this :jm_buildGame false))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "_init" _e)))))))
    
(set jm_buildGame (fn jm_buildGame [this _isProgress]
        (set (this :f_specialAnimation) (GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation/jm_getInstance this (this :f_gameLayerManager)))
        (JR/invoke this :jm_setPlayingGameState)
        (JR/invoke this :jm_loadResources (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getCurrentLevel))
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (var _portion 30)
        (if (and _isProgress (JR/invoke this :jm_isMainCanvas))
            (do
            (JR/invoke _progressCanvas :jm_start)
            (JR/invoke (JR/invoke this :jm_getCustomCommandListener) :jm_commandAction ((MyCommandsFactory/jm_getInstance) :f_SET_DISPLAYABLE) _progressCanvas)
            (set _portion 4)))
        (JR/invoke (PrimaryPlayerQueueFactory/jm_getInstance) :jm_clear)
        (JR/invoke (SecondaryPlayerQueueFactory/jm_getInstance) :jm_clear)
        (if (not (JR/invoke this :jm_isRunning))
            (do
            (break)))
        (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Building Game Level")
        (var _layerManager (JR/invoke this :jm_getLayerManager))
        (JR/invoke (GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder/jnew_1 _layerManager) :jm_build)
        (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Set Background")
        (if (not (JR/invoke this :jm_isRunning))
            (do
            (break)))
        (JR/invoke _progressCanvas :jm_addNormalPortion (this :f_portion) "Ending Custom Build")
        (if (not= (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getGameType) ((GameTypeFactory/jm_getInstance) :f_BOT))
            (do
            nil))
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_buildGame (this :f_portion))
        (JR/invoke (JR/invoke this :jm_getStartIntermissionInterface) :jm_setEnabled true)
        (JR/invoke (JR/invoke this :jm_getEndLevelIntermissionInterface) :jm_setEnabled false)
        (JR/invoke this :jm_setGameState ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))))
    
(set jm_setGameState (fn jm_setGameState [this _gameState]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_setGameState _gameState)
        (var _intermissionFactory (IntermissionFactory/jm_getInstance))
        (if (= (JR/invoke this :jm_getGameState) ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))
            (do
            (JR/invoke this :jm_setMainStateProcessor (JR/invoke this :jm_getProcessGameProcessor)))
            (if (or (or (= (JR/invoke this :jm_getGameState) (_intermissionFactory :f_WAIT_LEVEL_INTERMISSION_GAME_STATE)) (= (JR/invoke this :jm_getGameState) (_intermissionFactory :f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) (= (JR/invoke this :jm_getGameState) (_intermissionFactory :f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)))
            (do
            nil)
            (do
            (JR/invoke this :jm_setMainStateProcessor (JR/invoke this :jm_getProcessGameProcessor)))))))
    
(set jm_draw (fn jm_draw [this _graphics]
        (JR/invoke this :jm_clear _graphics)
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP _graphics (JR/invoke (this :f_gameLayerManager) :jm_getForegroundBasicColor))
        (JR/invoke (this :f_tileLayerPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_gameLayerManager) :jm_paint _graphics 0 0)
        (JR/invoke (this :f_nonBotPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_gameSpecificPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_touchPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_screenCapture) :jm_saveFrame)
        (JR/invoke (JR/invoke this :jm_getTouchPaintableP) :jm_paint _graphics)))
    
(set jm_processGame (fn jm_processGame [this]
        (if (JR/invoke (this :f_playerTimeDelayHelper) :jm_isTimeTNT)
            (do
            (if (JR/invoke (this :f_features) :jm_isFeature (this :f_soundGameFeature))
                (do
                nil))))
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_processGame)
        (JR/invoke (this :f_gamePerformanceInitUpdatePaintable) :jm_update)))
    
(set jm_processPlayingGame (fn jm_processPlayingGame [this]
        (JR/invoke (this :f_gdNodeStatsFactory) :jm_reset)
        (JR/invoke (this :f_musicManager) :jm_process)
        (JR/invoke (this :f_gdGameInputProcessor) :jm_process (this :f_gameLayerManager) (this :f_specialAnimation))
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_processPlayingGame)
        (JR/invoke (this :f_specialAnimation) :jm_process)
        (JR/invoke (this :f_gdNodeStatsFactory) :jm_log (this :f_stringBuilder) this)))
    
(set jm_nextSong (fn jm_nextSong [this _nextSongSound _leftVolume _rightVolume]
        (JR/invoke (this :f_musicManager) :jm_nextSong _nextSongSound _leftVolume _rightVolume)))
    
(set jm_endGameThread (fn jm_endGameThread [this]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_endGameThread)
        (JR/invoke (this :f_musicManager) :jm_stop)))
    
(set jm_addCommands (fn jm_addCommands [this]
        (var _gdGameCommandFactory (GDGameCommandFactory/jm_getInstance))
        (var _gameCommandsFactory (GameCommandsFactory/jm_getInstance))
        (var _myCommandsFactory (MyCommandsFactory/jm_getInstance))
        (if (not= (DebugFactory/jm_getInstance) (NoDebug/jm_getInstance))
            (do
            (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_START_TRACE))))
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_RESTART_COMMAND))
        (JR/invoke this :jm_addCommand (_myCommandsFactory :f_PAUSE_COMMAND))
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_QUIT_COMMAND))))
    
(set jm_handleRawKey (fn jm_handleRawKey [this _keyCode _deviceId _repeated]
    nil))
    
(set jm_addKeyInputListener (fn jm_addKeyInputListener [this _playerGameInput]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_addKeyInputListener _playerGameInput)
        (JR/invoke (JR/invoke (this :f_downKeyEventHandler) :jm_getInstanceForPlayer (JR/invoke _playerGameInput :jm_getPlayerInputId)) :jm_addListenerSingleThreaded _playerGameInput)
        (JR/invoke (JR/invoke (this :f_upKeyEventHandler) :jm_getInstanceForPlayer (JR/invoke _playerGameInput :jm_getPlayerInputId)) :jm_addListenerSingleThreaded _playerGameInput)))
    
(set jm_removeKeyInputListener (fn jm_removeKeyInputListener [this _playerGameInput]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_removeKeyInputListener _playerGameInput)
        (JR/invoke (this :f_downKeyEventHandler) :jm_removeListener _playerGameInput)
        (JR/invoke (this :f_upKeyEventHandler) :jm_removeListener _playerGameInput)))
    
(set jm_setRunning (fn jm_setRunning [this _running]
        (JR/invokeFrom CombatGameCanvas/jproto this :jm_setRunning _running)
        (try
            (do
            (var _features (Features/jm_getInstance))
            (if (and (or (JR/invoke _features :jm_isDefault ((OpenGLFeatureFactory/jm_getInstance) :f_OPENGL)) (J2MEUtil/jm_isHTML)) (not _running))
                (do
                (var _currentDisplayableFactory (CurrentDisplayableFactory/jm_getInstance))
                (JR/invoke _currentDisplayableFactory :jm_clearRunnable)
                (JR/invoke this :jm_end))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this (CombatGameCanvas/jstatic_SET_RUNNING) _e))))))
    
(set jm_end2 (fn jm_end2 [this]
    nil))
    
(set jm_end (fn jm_end [this]
        (try
            (do
            (JR/invokeFrom CombatGameCanvas/jproto this :jm_end)
            (JR/invoke (this :f_musicManager) :jm_stop)
            (JR/invoke this :jm_cleanupManager)
            (JR/invoke (this :f_specialAnimation) :jm_reset)
            (JR/invoke (GDGameGlobals/jm_getInstance) :jm_reset)
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_END)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_END) _e))))))

(set jproto (table/setproto @{:java-type "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas" :java-interfaces [] :jm_getInGameMenuBehavior jm_getInGameMenuBehavior :jm_getInGameMenuBehavior_0 jm_getInGameMenuBehavior :jm_setProcessGameProcessorInit jm_setProcessGameProcessorInit :jm_setProcessGameProcessorInit_0 jm_setProcessGameProcessorInit :jm_setPlayingGameState jm_setPlayingGameState :jm_setPlayingGameState_0 jm_setPlayingGameState :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_initSpecialPaint jm_initSpecialPaint :jm_initSpecialPaint_0 jm_initSpecialPaint :jm_mediaInit jm_mediaInit :jm_mediaInit_0 jm_mediaInit :jm_updateTouch jm_updateTouch :jm_updateTouch_0 jm_updateTouch :jm_initConfigurable jm_initConfigurable :types_jm_initConfigurable_1 ["Any" "AbeClientInformationInterface" ]  :jm_initConfigurable_1 jm_initConfigurable :jm_threadInit jm_threadInit :jm_threadInit_0 jm_threadInit :jm_buildGame jm_buildGame :jm_buildGame_1 jm_buildGame :jm_setGameState jm_setGameState :types_jm_setGameState_1 ["Any" "GameState" ]  :jm_setGameState_1 jm_setGameState :jm_draw jm_draw :types_jm_draw_1 ["Any" "Graphics" ]  :jm_draw_1 jm_draw :jm_processGame jm_processGame :jm_processGame_0 jm_processGame :jm_processPlayingGame jm_processPlayingGame :jm_processPlayingGame_0 jm_processPlayingGame :jm_nextSong jm_nextSong :types_jm_nextSong_3 ["Any" "Sound" "INT" "INT" ]  :jm_nextSong_3 jm_nextSong :jm_endGameThread jm_endGameThread :jm_endGameThread_0 jm_endGameThread :jm_addCommands jm_addCommands :jm_addCommands_0 jm_addCommands :jm_handleRawKey jm_handleRawKey :jm_handleRawKey_3 jm_handleRawKey :jm_addKeyInputListener jm_addKeyInputListener :types_jm_addKeyInputListener_1 ["Any" "PlayerGameInput" ]  :jm_addKeyInputListener_1 jm_addKeyInputListener :jm_removeKeyInputListener jm_removeKeyInputListener :types_jm_removeKeyInputListener_1 ["Any" "PlayerGameInput" ]  :jm_removeKeyInputListener_1 jm_removeKeyInputListener :jm_setRunning jm_setRunning :jm_setRunning_1 jm_setRunning :jm_end2 jm_end2 :jm_end2_0 jm_end2 :jm_end jm_end :jm_end_0 jm_end} CombatGameCanvas/jproto))
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
