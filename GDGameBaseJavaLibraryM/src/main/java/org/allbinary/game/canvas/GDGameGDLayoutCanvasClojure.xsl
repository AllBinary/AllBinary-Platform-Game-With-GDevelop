<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:template match="/"><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:choose>
<xsl:when test="$index = 0"><xsl:text>;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;;
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(ns GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas)

(JR/register 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas 'CombatGameCanvas '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :imageCache nil)
  (JR/fdefault this :GD_LAYOUT_COLOR nil)
  (JR/fdefault this :WAIT 0)
  (JR/fdefault this :portion 0)
  (JR/fdefault this :gdResources nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
  (JR/fdefault this :stringBuilder nil)
  (JR/fdefault this :specialAnimation nil)
  (JR/fdefault this :tileLayerPaintable nil)
  (JR/fdefault this :gdGameInputProcessor nil)
  (JR/fdefault this :downKeyEventHandler nil)
  (JR/fdefault this :upKeyEventHandler nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :musicManager nil)
  (JR/fdefault this :abeClientInformation nil)
  (JR/fdefault this :initGameProcessor nil)
  (JR/fdefault this :gamePerformanceInitUpdatePaintable nil)
  (JR/fdefault this :gyroOrientationSensor nil)
  (JR/fdefault this :accelerometerOrientationSensor nil)
  (JR/fdefault this :playerTimeDelayHelper nil)
  (JR/fdefault this :primaryPlayerQueue nil)
  (JR/fdefault this :secondaryPlayerQueue nil)
  (JR/fdefault this :features nil)
  (JR/fdefault this :soundGameFeature nil)
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :imageCache (JR/scall 'ImageCacheFactory :jm_getInstance_0))
    (JR/fset this :GD_LAYOUT_COLOR "GDLayout1Color")
    (JR/fset this :WAIT (JR/invoke (JR/scall 'GameSpeed :jm_getInstance_0) :jm_getDelay_0))
    (JR/fset this :portion 4)
    (JR/fset this :gdResources (JR/scall 'GDResources :jm_getInstance_0))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :stringBuilder (StringMaker/jnew_0))
    (JR/fset this :specialAnimation (JR/scall 'SpecialAnimation :jm_getInstance_0))
    (JR/fset this :tileLayerPaintable (JR/scall 'NullPaintable :jm_getInstance_0))
    (JR/fset this :gdGameInputProcessor (GDGameInputProcessor/jnew_0))
    (JR/fset this :downKeyEventHandler (JR/scall 'DownKeyEventHandler :jm_getInstance_0))
    (JR/fset this :upKeyEventHandler (JR/scall 'UpKeyEventHandler :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :initGameProcessor (InitGameProcessor/jnew_1 this))
    (JR/fset this :gamePerformanceInitUpdatePaintable (GamePerformanceInitUpdatePaintable/jnew_0))
    (JR/fset this :gyroOrientationSensor (JR/scall 'GyroSensorFactory :jm_getInstance_0))
    (JR/fset this :accelerometerOrientationSensor (JR/scall 'AccelerometerSensorFactory :jm_getInstance_0))
    (JR/fset this :playerTimeDelayHelper (TimeDelayHelper/jnew_1 2000))
    (JR/fset this :primaryPlayerQueue (JR/scall 'PrimaryPlayerQueueFactory :jm_getInstance_0))
    (JR/fset this :secondaryPlayerQueue (JR/scall 'SecondaryPlayerQueueFactory :jm_getInstance_0))
    (JR/fset this :features (JR/scall 'Features :jm_getInstance_0))
    (JR/fset this :soundGameFeature (JR/fget (JR/scall 'GameFeatureFactory :jm_getInstance_0) :SOUND))
  this)

    
(defn jinit_3 [this p_abeClientInformation p_commandListener p_allBinaryGameLayerManager]
  (let [ l_abeClientInformation p_abeClientInformation l_commandListener p_commandListener l_allBinaryGameLayerManager p_allBinaryGameLayerManager l_backgroundBasicColor (volatile! nil) l_foregroundBasicColor (volatile! nil)]
        (CombatGameCanvas/jinit_5 this l_commandListener l_allBinaryGameLayerManager (JR/scall 'NoHighScoresFactory :jm_getInstance_0) (GDGameStaticInitializerFactory/jnew_0) false) (jinitfields this)
        (JR/fset (JR/fget this :gdResources) :currentLayoutRequiredTotal 0)
        (JR/fset this :abeClientInformation l_abeClientInformation)
        (JR/fset this :musicManager (JR/scall 'MusicManagerFactory :jm_createMusicManager_1 (JR/fget (JR/scall 'GD0GameMusicFactory :jm_getInstance_0) :soundList)))
        (JR/invoke this :jm_cleanupGame_0)
        (JR/invoke (JR/scall 'LayerManagerEventHandler :jm_getInstance_0) :jm_addListener_1 (JR/scall 'GroupLayerManagerListener :jm_getInstance_0))
        (vreset! l_backgroundBasicColor (JR/invoke (JR/fget this :smallBasicColorCacheFactory) :jm_getAndOrCreate_1 (JR/invoke (JR/fget this :basicColorUtil) :jm_getARGB_4 255 99 99 99)))
        (vreset! l_foregroundBasicColor (JR/invoke (JR/fget this :smallBasicColorCacheFactory) :jm_getAndOrCreate_1 (JR/invoke (JR/fget this :basicColorUtil) :jm_getARGB_4 255 (- 255 (JR/fget @l_backgroundBasicColor :red)) (- 255 (JR/fget @l_backgroundBasicColor :green)) (- 255 (JR/fget @l_backgroundBasicColor :blue)))))
        (JR/invoke (JR/fget this :gameLayerManager) :jm_setBackgroundBasicColor_1 @l_backgroundBasicColor)
        (JR/invoke (JR/fget this :gameLayerManager) :jm_setForegroundBasicColor_1 @l_foregroundBasicColor))
  this)

(defn jnew_3 [p_abeClientInformation p_commandListener p_allBinaryGameLayerManager ]
  (let [o (JR/alloc 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas)] (jinit_3 o p_abeClientInformation p_commandListener p_allBinaryGameLayerManager) o))

    
(defn jm_getInGameMenuBehavior_0 [this]
  (let []
        (JR/scall 'BaseMenuBehavior :jm_getInstance_0)))

    
(defn jm_setProcessGameProcessorInit_0 [this]
  (let []
        (if (JR/invoke (JR/scall 'ProgressCanvasFactory :jm_getInstance_0) :jm_isInGame_0)
            (do
            (JR/invoke this :jm_setProcessGameProcessor_1 (GameProcessor/jnew_1 this))
            (if (JR/eq (JR/invoke this :jm_getMainStateProcessor_0) (JR/fget this :initGameProcessor))
                (do
                (if (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget (JR/fget this :gameStateFactory) :PLAYING_GAME_STATE))
                    (do
                    (JR/invoke this :jm_setMainStateProcessor_1 (JR/invoke this :jm_getProcessGameProcessor_0)))))))
            (do
            (JR/invoke this :jm_setProcessGameProcessor_1 (JR/fget this :initGameProcessor))))))

    
(defn jm_setPlayingGameState_0 [this]
  (let []
        (JR/invoke this :jm_setWait_1 (JR/fget this :WAIT))
        (JR/invoke this :jm_setGameSpecificPaintableP_1 (let [ l_specialAnimation (volatile! nil) jthis (JR/anon 'Paintable this {
            :jm_paint_1 (fn [jthis p_graphics] (let [ l_graphics p_graphics]
                (JR/invoke (JR/fget jthis :specialAnimation) :jm_paintXY_3 l_graphics 0 0)))
            :jm_paintThreed_1 (fn [jthis p_graphics] (let [ l_graphics p_graphics]
                (JR/invoke (JR/fget jthis :specialAnimation) :jm_paintThreedXYZ_4 l_graphics 0 0 0)))} [])] (vreset! l_specialAnimation (JR/scall 'GD0SpecialAnimation :jm_getInstance_0)) jthis))))

    
(defn jm_open_0 [this]
  (let []
        (JR/invoke-super 'CombatGameCanvas this :jm_open_0)
        (JR/invoke (JR/fget this :specialAnimation) :jm_open_0)))

    
(defn jm_close_0 [this]
  (let []
        (JR/invoke-super 'CombatGameCanvas this :jm_close_0)
        (JR/invoke (JR/fget this :specialAnimation) :jm_close_0)))

    
(defn jm_initSpecialPaint_0 [this]
  (let []
        (JR/invoke-super 'CombatGameCanvas this :jm_initSpecialPaint_0)
        (JR/fset (JR/scall 'GameNotificationEventHandler :jm_getInstance_0) :enabled false)
        (JR/invoke this :jm_setStartIntermissionPaintable_1 (JR/scall 'NullInitUpdatePaintable :jm_getInstance_0))))

    
(defn jm_mediaInit_0 [this]
  (let []
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this "mediaInit")
        (JR/scall 'AllBinaryMediaManager :jm_init_1 (JR/scall 'GDGameSoundsFactory :jm_getInstance_0))))

    
(defn jm_updateTouch_0 [this]
  (let [ l_gameInfo (volatile! nil)]
        (vreset! l_gameInfo (JR/invoke (JR/fget this :gameLayerManager) :jm_getGameInfo_0))))

    
(defn jm_initConfigurable_1 [this p_abeClientInformation]
  (locking this (let [ l_abeClientInformation p_abeClientInformation l_progressCanvas (volatile! nil) l_e (volatile! nil)](JR/method
        (try (do
            (vreset! l_progressCanvas (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
            (if (JR/invoke (JR/scall 'ChangedGameFeatureListener :jm_getInstance_0) :jm_isChanged_0)
                (do
                (JR/invoke-super 'CombatGameCanvas this :jm_initConfigurable_1 l_abeClientInformation)
                (JR/scall 'AllBinaryVibration :jm_init_0)
                (JR/invoke-super 'CombatGameCanvas this :jm_initConfigurablePortion_1 (JR/fget this :portion))
                (JR/invoke (JR/scall 'ChangedGameFeatureListener :jm_getInstance_0) :jm_setChanged_1 false)
                (if (not (JR/invoke this :jm_isRunning_0))
                    (do
                    (JR/jreturn))))
                (do
                (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 4 "Skipping Configurable"))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "initConfigurable" @l_e)) :else (throw jt)))))))))</xsl:text>
<xsl:text>
(JR/signature 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas :jm_initConfigurable_1 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_initConfigurable_1)

    
(defn jm_threadInit_0 [this]
  (let [ l_portion (volatile! nil) l_progressCanvas (volatile! nil) l_list (volatile! nil) l_features (volatile! nil) l_gameFeatureFactory (volatile! nil) l_e (volatile! nil)](JR/method
        (try (do
            (vreset! l_portion 60)
            (JR/invoke-super 'CombatGameCanvas this :jm_initApp_1 (JR/fget this :abeClientInformation))
            (if (not (JR/invoke this :jm_isRunning_0))
                (do
                (JR/jreturn)))
            (if (not (JR/invoke this :jm_isInitialized_0))
                (do
                (if (not (JR/invoke this :jm_isRunning_0))
                    (do
                    (JR/jreturn)))
                (vreset! l_progressCanvas (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
                (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Main Processors")
                (JR/invoke this :jm_setWait_1 (JR/fget this :WAIT))
                (JR/invoke this :jm_loadState_0)
                (vreset! l_list (BasicArrayListD/jnew_0))
                (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
                (vreset! l_gameFeatureFactory (JR/scall 'GameFeatureFactory :jm_getInstance_0))
                (if (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_gameFeatureFactory :ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                    (do
                    (JR/invoke @l_list :jm_add_1 (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_gameFeatureFactory :GAME_INPUT_LAYER_PROCESSOR))
                    (do
                    (JR/invoke @l_list :jm_add_1 (OptimizedGameInputLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_gameFeatureFactory :TICKABLE_LAYER_PROCESSOR))
                    (do
                    (JR/invoke @l_list :jm_add_1 (OptimizedTickableLayerProcessor/jnew_0))))
                (JR/invoke (JR/fget this :gameLayerManager) :jm_setLayerProcessorList_1 @l_list)
                (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Initializing Game")))
            (JR/invoke this :jm_addPlayerGameInput_1 (JR/invoke (JR/fget this :gdGameInputProcessor) :jm_getPlayerGameInput_0))
            (JR/invoke this :jm_buildGame_1 false)
            (JR/invoke (JR/scall 'FullScreenUtil :jm_getInstance_0) :jm_initOnRun_2 this (JR/invoke this :jm_getCustomCommandListener_0)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "_init" @l_e)) :else (throw jt))))))))

    
(defn jm_buildGame_1 [this p_isProgress]
  (let [ l_isProgress p_isProgress l_progressCanvas (volatile! nil) l_portion (volatile! nil) l_layerManager (volatile! nil)](JR/method
        (JR/fset this :specialAnimation (JR/scall 'GD0SpecialAnimation :jm_getInstance_2 this (JR/fget this :gameLayerManager)))
        (JR/invoke this :jm_setPlayingGameState_0)
        (JR/invoke this :jm_loadResources_1 (JR/invoke (JR/invoke (JR/fget this :gameLayerManager) :jm_getGameInfo_0) :jm_getCurrentLevel_0))
        (vreset! l_progressCanvas (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
        (vreset! l_portion 30)
        (if (and l_isProgress (JR/invoke this :jm_isMainCanvas_0))
            (do
            (JR/invoke @l_progressCanvas :jm_start_0)
            (JR/invoke (JR/invoke this :jm_getCustomCommandListener_0) :jm_commandAction_2 (JR/fget (JR/scall 'MyCommandsFactory :jm_getInstance_0) :SET_DISPLAYABLE) @l_progressCanvas)
            (vreset! l_portion 4)))
        (JR/invoke (JR/scall 'PrimaryPlayerQueueFactory :jm_getInstance_0) :jm_clear_0)
        (JR/invoke (JR/scall 'SecondaryPlayerQueueFactory :jm_getInstance_0) :jm_clear_0)
        (if (not (JR/invoke this :jm_isRunning_0))
            (do
            (JR/jreturn)))
        (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Building Game Level")
        (vreset! l_layerManager (JR/invoke this :jm_getLayerManager_0))
        (JR/invoke (GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>LevelBuilder/jnew_1 @l_layerManager) :jm_build_0)
        (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Set Background")
        (if (not (JR/invoke this :jm_isRunning_0))
            (do
            (JR/jreturn)))
        (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Ending Custom Build")
        (if (not (JR/eq (JR/invoke (JR/invoke (JR/fget this :gameLayerManager) :jm_getGameInfo_0) :jm_getGameType_0) (JR/fget (JR/scall 'GameTypeFactory :jm_getInstance_0) :BOT)))
            (do
            nil))
        (JR/invoke-super 'CombatGameCanvas this :jm_buildGame_1 (JR/fget this :portion))
        (JR/invoke (JR/invoke this :jm_getStartIntermissionInterface_0) :jm_setEnabled_1 true)
        (JR/invoke (JR/invoke this :jm_getEndLevelIntermissionInterface_0) :jm_setEnabled_1 false)
        (JR/invoke this :jm_setGameState_1 (JR/fget (JR/fget this :gameStateFactory) :PLAYING_GAME_STATE)))))
(JR/signature 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas :jm_buildGame_1 "Z" 'jm_buildGame_1)

    
(defn jm_setGameState_1 [this p_gameState]
  (let [ l_gameState p_gameState l_intermissionFactory (volatile! nil)]
        (JR/invoke-super 'CombatGameCanvas this :jm_setGameState_1 l_gameState)
        (vreset! l_intermissionFactory (JR/scall 'IntermissionFactory :jm_getInstance_0))
        (if (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget (JR/fget this :gameStateFactory) :PLAYING_GAME_STATE))
            (do
            (JR/invoke this :jm_setMainStateProcessor_1 (JR/invoke this :jm_getProcessGameProcessor_0)))
            (if (or (or (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget @l_intermissionFactory :WAIT_LEVEL_INTERMISSION_GAME_STATE)) (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget @l_intermissionFactory :SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget @l_intermissionFactory :SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)))
            (do
            nil)
            (do
            (JR/invoke this :jm_setMainStateProcessor_1 (JR/invoke this :jm_getProcessGameProcessor_0)))))))
(JR/signature 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas :jm_setGameState_1 "Lorg/allbinary/game/state/GameState;" 'jm_setGameState_1)

    
(defn jm_draw_1 [this p_graphics]
  (let [ l_graphics p_graphics]
        (JR/invoke this :jm_clear_1 l_graphics)
        (JR/invoke (JR/fget this :basicSetColorUtil) :jm_setBasicColorP_2 l_graphics (JR/invoke (JR/fget this :gameLayerManager) :jm_getForegroundBasicColor_0))
        (JR/invoke (JR/fget this :tileLayerPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :gameLayerManager) :jm_paint_3 l_graphics 0 0)
        (JR/invoke (JR/fget this :nonBotPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :gameSpecificPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :touchPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :screenCapture) :jm_saveFrame_0)
        (JR/invoke (JR/invoke this :jm_getTouchPaintableP_0) :jm_paint_1 l_graphics)))
(JR/signature 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas :jm_draw_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_draw_1)

    
(defn jm_processGame_0 [this]
  (let []
        (if (JR/invoke (JR/fget this :playerTimeDelayHelper) :jm_isTimeTNT_0)
            (do
            (if (JR/invoke (JR/fget this :features) :jm_isFeature_1 (JR/fget this :soundGameFeature))
                (do
                nil))))
        (JR/invoke-super 'CombatGameCanvas this :jm_processGame_0)
        (JR/invoke (JR/fget this :gamePerformanceInitUpdatePaintable) :jm_update_0)))

    
(defn jm_processPlayingGame_0 [this]
  (let []
        (JR/invoke (JR/fget this :gdNodeStatsFactory) :jm_reset_0)
        (JR/invoke (JR/fget this :musicManager) :jm_process_0)
        (JR/invoke (JR/fget this :gdGameInputProcessor) :jm_process_2 (JR/fget this :gameLayerManager) (JR/fget this :specialAnimation))
        (JR/invoke-super 'CombatGameCanvas this :jm_processPlayingGame_0)
        (JR/invoke (JR/fget this :specialAnimation) :jm_process_0)
        (JR/invoke (JR/fget this :gdNodeStatsFactory) :jm_log_2 (JR/fget this :stringBuilder) this)))

    
(defn jm_nextSong_3 [this p_nextSongSound p_leftVolume p_rightVolume]
  (let [ l_nextSongSound p_nextSongSound l_leftVolume p_leftVolume l_rightVolume p_rightVolume]
        (JR/invoke (JR/fget this :musicManager) :jm_nextSong_3 l_nextSongSound l_leftVolume l_rightVolume)))
(JR/signature 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas :jm_nextSong_3 "Lorg/allbinary/media/audio/Sound;II" 'jm_nextSong_3)

    
(defn jm_endGameThread_0 [this]
  (let []
        (JR/invoke-super 'CombatGameCanvas this :jm_endGameThread_0)
        (JR/invoke (JR/fget this :musicManager) :jm_stop_0)))

    
(defn jm_addCommands_0 [this]
  (let [ l_gdGameCommandFactory (volatile! nil) l_gameCommandsFactory (volatile! nil) l_myCommandsFactory (volatile! nil)]
        (vreset! l_gdGameCommandFactory (JR/scall 'GDGameCommandFactory :jm_getInstance_0))
        (vreset! l_gameCommandsFactory (JR/scall 'GameCommandsFactory :jm_getInstance_0))
        (vreset! l_myCommandsFactory (JR/scall 'MyCommandsFactory :jm_getInstance_0))</xsl:text>
<xsl:text>
        (if (not (JR/eq (JR/scall 'DebugFactory :jm_getInstance_0) (JR/scall 'NoDebug :jm_getInstance_0)))
            (do
            (JR/invoke this :jm_addCommand_1 (JR/fget @l_gameCommandsFactory :START_TRACE))))
        (JR/invoke this :jm_addCommand_1 (JR/fget @l_gameCommandsFactory :RESTART_COMMAND))
        (JR/invoke this :jm_addCommand_1 (JR/fget @l_myCommandsFactory :PAUSE_COMMAND))
        (JR/invoke this :jm_addCommand_1 (JR/fget @l_gameCommandsFactory :QUIT_COMMAND))))

    
(defn jm_handleRawKey_3 [this p_keyCode p_deviceId p_repeated]
  (let [ l_keyCode p_keyCode l_deviceId p_deviceId l_repeated p_repeated]
        nil))
(JR/signature 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas :jm_handleRawKey_3 "IIZ" 'jm_handleRawKey_3)

    
(defn jm_addKeyInputListener_1 [this p_playerGameInput]
  (let [ l_playerGameInput p_playerGameInput]
        (JR/invoke-super 'CombatGameCanvas this :jm_addKeyInputListener_1 l_playerGameInput)
        (JR/invoke (JR/invoke (JR/fget this :downKeyEventHandler) :jm_getInstanceForPlayer_1 (JR/invoke l_playerGameInput :jm_getPlayerInputId_0)) :jm_addListenerSingleThreaded_1 l_playerGameInput)
        (JR/invoke (JR/invoke (JR/fget this :upKeyEventHandler) :jm_getInstanceForPlayer_1 (JR/invoke l_playerGameInput :jm_getPlayerInputId_0)) :jm_addListenerSingleThreaded_1 l_playerGameInput)))
(JR/signature 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas :jm_addKeyInputListener_1 "Lorg/allbinary/game/input/PlayerGameInput;" 'jm_addKeyInputListener_1)

    
(defn jm_removeAllGameKeyInputListenersOnBuild_0 [this]
  (let []
        nil))

    
(defn jm_removeKeyInputListener_1 [this p_playerGameInput]
  (let [ l_playerGameInput p_playerGameInput]
        (JR/invoke-super 'CombatGameCanvas this :jm_removeKeyInputListener_1 l_playerGameInput)
        (JR/invoke (JR/fget this :downKeyEventHandler) :jm_removeListener_1 l_playerGameInput)
        (JR/invoke (JR/fget this :upKeyEventHandler) :jm_removeListener_1 l_playerGameInput)))
(JR/signature 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas :jm_removeKeyInputListener_1 "Lorg/allbinary/game/input/PlayerGameInput;" 'jm_removeKeyInputListener_1)

    
(defn jm_setRunning_1 [this p_running]
  (let [ l_running p_running l_features (volatile! nil) l_currentDisplayableFactory (volatile! nil) l_e (volatile! nil)]
        (JR/invoke-super 'CombatGameCanvas this :jm_setRunning_1 l_running)
        (try (do
            (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
            (if (and (or (JR/invoke @l_features :jm_isDefault_1 (JR/fget (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0) :OPENGL)) (JR/scall 'J2MEUtil :jm_isHTML_0)) (not l_running))
                (do
                (vreset! l_currentDisplayableFactory (JR/scall 'CurrentDisplayableFactory :jm_getInstance_0))
                (JR/invoke @l_currentDisplayableFactory :jm_clearRunnable_0)
                (JR/invoke this :jm_end_0))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/sget 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas "SET_RUNNING") @l_e)) :else (throw jt)))))))
(JR/signature 'GDGame</xsl:text><xsl:value-of select="translate(/game/layouts[1]/name,' ','')"/><xsl:text>Canvas :jm_setRunning_1 "Z" 'jm_setRunning_1)

    
(defn jm_end2_0 [this]
  (let []
        nil))

    
(defn jm_end_0 [this]
  (let [ l_e (volatile! nil)]
        (try (do
            (JR/invoke-super 'CombatGameCanvas this :jm_end_0)
            (JR/invoke (JR/fget this :musicManager) :jm_stop_0)
            (JR/invoke this :jm_cleanupManager_0)
            (JR/invoke (JR/fget this :specialAnimation) :jm_reset_0)
            (JR/invoke (JR/scall 'GDGameGlobals :jm_getInstance_0) :jm_reset_0)
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :END)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :END) @l_e)) :else (throw jt)))))))



</xsl:text>
</xsl:when>
<xsl:when test="$index = 1"><xsl:text>;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;;
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(ns GDGameTitleCanvas)

(JR/register 'GDGameTitleCanvas 'CombatGameCanvas '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :basicColorUtil nil)
  (JR/fdefault this :smallBasicColorCacheFactory nil)
  (JR/fdefault this :imageCache nil)
  (JR/fdefault this :GD_LAYOUT_COLOR nil)
  (JR/fdefault this :WAIT 0)
  (JR/fdefault this :portion 0)
  (JR/fdefault this :gdResources nil)
  (JR/fdefault this :gdNodeStatsFactory nil)
  (JR/fdefault this :stringBuilder nil)
  (JR/fdefault this :specialAnimation nil)
  (JR/fdefault this :tileLayerPaintable nil)
  (JR/fdefault this :gdGameInputProcessor nil)
  (JR/fdefault this :downKeyEventHandler nil)
  (JR/fdefault this :upKeyEventHandler nil)
  (JR/fdefault this :smallIntegerSingletonFactory nil)
  (JR/fdefault this :musicManager nil)
  (JR/fdefault this :abeClientInformation nil)
  (JR/fdefault this :initGameProcessor nil)
  (JR/fdefault this :gamePerformanceInitUpdatePaintable nil)
  (JR/fdefault this :gyroOrientationSensor nil)
  (JR/fdefault this :accelerometerOrientationSensor nil)
  (JR/fdefault this :playerTimeDelayHelper nil)
  (JR/fdefault this :primaryPlayerQueue nil)
  (JR/fdefault this :secondaryPlayerQueue nil)
  (JR/fdefault this :features nil)
  (JR/fdefault this :soundGameFeature nil)
    (JR/fset this :basicColorUtil (JR/scall 'BasicColorUtil :jm_getInstance_0))
    (JR/fset this :smallBasicColorCacheFactory (JR/scall 'SmallBasicColorCacheFactory :jm_getInstance_0))
    (JR/fset this :imageCache (JR/scall 'ImageCacheFactory :jm_getInstance_0))
    (JR/fset this :GD_LAYOUT_COLOR "GDLayout2Color")
    (JR/fset this :WAIT (JR/invoke (JR/scall 'GameSpeed :jm_getInstance_0) :jm_getDelay_0))
    (JR/fset this :portion 4)
    (JR/fset this :gdResources (JR/scall 'GDResources :jm_getInstance_0))
    (JR/fset this :gdNodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :stringBuilder (StringMaker/jnew_0))
    (JR/fset this :specialAnimation (JR/scall 'SpecialAnimation :jm_getInstance_0))
    (JR/fset this :tileLayerPaintable (JR/scall 'NullPaintable :jm_getInstance_0))
    (JR/fset this :gdGameInputProcessor (GDGameInputProcessor/jnew_0))
    (JR/fset this :downKeyEventHandler (JR/scall 'DownKeyEventHandler :jm_getInstance_0))
    (JR/fset this :upKeyEventHandler (JR/scall 'UpKeyEventHandler :jm_getInstance_0))
    (JR/fset this :smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
    (JR/fset this :initGameProcessor (InitGameProcessor/jnew_1 this))
    (JR/fset this :gamePerformanceInitUpdatePaintable (GamePerformanceInitUpdatePaintable/jnew_0))
    (JR/fset this :gyroOrientationSensor (JR/scall 'GyroSensorFactory :jm_getInstance_0))
    (JR/fset this :accelerometerOrientationSensor (JR/scall 'AccelerometerSensorFactory :jm_getInstance_0))
    (JR/fset this :playerTimeDelayHelper (TimeDelayHelper/jnew_1 2000))
    (JR/fset this :primaryPlayerQueue (JR/scall 'PrimaryPlayerQueueFactory :jm_getInstance_0))
    (JR/fset this :secondaryPlayerQueue (JR/scall 'SecondaryPlayerQueueFactory :jm_getInstance_0))
    (JR/fset this :features (JR/scall 'Features :jm_getInstance_0))
    (JR/fset this :soundGameFeature (JR/fget (JR/scall 'GameFeatureFactory :jm_getInstance_0) :SOUND))
  this)

    
(defn jinit_3 [this p_abeClientInformation p_commandListener p_allBinaryGameLayerManager]
  (let [ l_abeClientInformation p_abeClientInformation l_commandListener p_commandListener l_allBinaryGameLayerManager p_allBinaryGameLayerManager l_resourceStringArray (volatile! nil) l_backgroundBasicColor (volatile! nil) l_foregroundBasicColor (volatile! nil)]
        (CombatGameCanvas/jinit_5 this l_commandListener l_allBinaryGameLayerManager (JR/scall 'NoHighScoresFactory :jm_getInstance_0) (GDGameStaticInitializerFactory/jnew_0) false) (jinitfields this)
        (JR/invoke (JR/fget this :imageCache) :jm_initProgress_0)
        (vreset! l_resourceStringArray (JR/fget (JR/fget this :gdResources) :resourceStringArray))
        (JR/fset (JR/fget this :gdResources) :currentLayoutRequiredTotal (JR/alen @l_resourceStringArray))
        (JR/fset this :abeClientInformation l_abeClientInformation)
        (JR/fset this :musicManager (JR/scall 'MusicManagerFactory :jm_createMusicManager_1 (JR/fget (JR/scall 'GD1GameMusicFactory :jm_getInstance_0) :soundList)))
        (JR/invoke this :jm_cleanupGame_0)
        (JR/invoke (JR/scall 'LayerManagerEventHandler :jm_getInstance_0) :jm_addListener_1 (JR/scall 'GroupLayerManagerListener :jm_getInstance_0))
        (vreset! l_backgroundBasicColor (JR/invoke (JR/fget this :smallBasicColorCacheFactory) :jm_getAndOrCreate_1 (JR/invoke (JR/fget this :basicColorUtil) :jm_getARGB_4 255 209 209 209)))
        (vreset! l_foregroundBasicColor (JR/invoke (JR/fget this :smallBasicColorCacheFactory) :jm_getAndOrCreate_1 (JR/invoke (JR/fget this :basicColorUtil) :jm_getARGB_4 255 (- 255 (JR/fget @l_backgroundBasicColor :red)) (- 255 (JR/fget @l_backgroundBasicColor :green)) (- 255 (JR/fget @l_backgroundBasicColor :blue)))))
        (JR/invoke (JR/fget this :gameLayerManager) :jm_setBackgroundBasicColor_1 @l_backgroundBasicColor)
        (JR/invoke (JR/fget this :gameLayerManager) :jm_setForegroundBasicColor_1 @l_foregroundBasicColor))
  this)

(defn jnew_3 [p_abeClientInformation p_commandListener p_allBinaryGameLayerManager ]
  (let [o (JR/alloc 'GDGameTitleCanvas)] (jinit_3 o p_abeClientInformation p_commandListener p_allBinaryGameLayerManager) o))

    
(defn jm_getInGameMenuBehavior_0 [this]
  (let []
        (JR/scall 'BaseMenuBehavior :jm_getInstance_0)))

    
(defn jm_setProcessGameProcessorInit_0 [this]
  (let []
        (if (JR/invoke (JR/scall 'ProgressCanvasFactory :jm_getInstance_0) :jm_isInGame_0)
            (do
            (JR/invoke this :jm_setProcessGameProcessor_1 (GameProcessor/jnew_1 this))
            (if (JR/eq (JR/invoke this :jm_getMainStateProcessor_0) (JR/fget this :initGameProcessor))
                (do
                (if (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget (JR/fget this :gameStateFactory) :PLAYING_GAME_STATE))
                    (do
                    (JR/invoke this :jm_setMainStateProcessor_1 (JR/invoke this :jm_getProcessGameProcessor_0)))))))
            (do
            (JR/invoke this :jm_setProcessGameProcessor_1 (JR/fget this :initGameProcessor))))))

    
(defn jm_setPlayingGameState_0 [this]
  (let []
        (JR/invoke this :jm_setWait_1 (JR/fget this :WAIT))
        (JR/invoke this :jm_setGameSpecificPaintableP_1 (let [ l_specialAnimation (volatile! nil) jthis (JR/anon 'Paintable this {
            :jm_paint_1 (fn [jthis p_graphics] (let [ l_graphics p_graphics]
                (JR/invoke (JR/fget jthis :specialAnimation) :jm_paintXY_3 l_graphics 0 0)))
            :jm_paintThreed_1 (fn [jthis p_graphics] (let [ l_graphics p_graphics]
                (JR/invoke (JR/fget jthis :specialAnimation) :jm_paintThreedXYZ_4 l_graphics 0 0 0)))} [])] (vreset! l_specialAnimation (JR/scall 'GD1SpecialAnimation :jm_getInstance_0)) jthis))))

    
(defn jm_open_0 [this]
  (let []
        (JR/invoke-super 'CombatGameCanvas this :jm_open_0)
        (JR/invoke (JR/fget this :specialAnimation) :jm_open_0)))

    
(defn jm_close_0 [this]
  (let []
        (JR/invoke-super 'CombatGameCanvas this :jm_close_0)
        (JR/invoke (JR/fget this :specialAnimation) :jm_close_0)))

    
(defn jm_initSpecialPaint_0 [this]
  (let []
        (JR/invoke-super 'CombatGameCanvas this :jm_initSpecialPaint_0)
        (JR/fset (JR/scall 'GameNotificationEventHandler :jm_getInstance_0) :enabled false)
        (JR/invoke this :jm_setStartIntermissionPaintable_1 (JR/scall 'NullInitUpdatePaintable :jm_getInstance_0))))

    
(defn jm_mediaInit_0 [this]
  (let []
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this "mediaInit")
        (JR/scall 'AllBinaryMediaManager :jm_init_1 (JR/scall 'GDGameSoundsFactory :jm_getInstance_0))))

    
(defn jm_updateTouch_0 [this]
  (let [ l_gameInfo (volatile! nil)]
        (vreset! l_gameInfo (JR/invoke (JR/fget this :gameLayerManager) :jm_getGameInfo_0))))

    
(defn jm_initConfigurable_1 [this p_abeClientInformation]
  (locking this (let [ l_abeClientInformation p_abeClientInformation l_progressCanvas (volatile! nil) l_e (volatile! nil)](JR/method
        (try (do
            (vreset! l_progressCanvas (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
            (if (JR/invoke (JR/scall 'ChangedGameFeatureListener :jm_getInstance_0) :jm_isChanged_0)
                (do
                (JR/invoke-super 'CombatGameCanvas this :jm_initConfigurable_1 l_abeClientInformation)
                (JR/scall 'AllBinaryVibration :jm_init_0)
                (JR/invoke-super 'CombatGameCanvas this :jm_initConfigurablePortion_1 (JR/fget this :portion))
                (JR/invoke (JR/scall 'ChangedGameFeatureListener :jm_getInstance_0) :jm_setChanged_1 false)
                (if (not (JR/invoke this :jm_isRunning_0))
                    (do
                    (JR/jreturn))))
                (do
                (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 4 "Skipping Configurable"))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "initConfigurable" @l_e)) :else (throw jt)))))))))</xsl:text>
<xsl:text>
(JR/signature 'GDGameTitleCanvas :jm_initConfigurable_1 "Lorg/allbinary/logic/system/security/licensing/AbeClientInformationInterface;" 'jm_initConfigurable_1)

    
(defn jm_threadInit_0 [this]
  (let [ l_portion (volatile! nil) l_progressCanvas (volatile! nil) l_list (volatile! nil) l_features (volatile! nil) l_gameFeatureFactory (volatile! nil) l_e (volatile! nil)](JR/method
        (try (do
            (vreset! l_portion 60)
            (JR/invoke-super 'CombatGameCanvas this :jm_initApp_1 (JR/fget this :abeClientInformation))
            (if (not (JR/invoke this :jm_isRunning_0))
                (do
                (JR/jreturn)))
            (if (not (JR/invoke this :jm_isInitialized_0))
                (do
                (if (not (JR/invoke this :jm_isRunning_0))
                    (do
                    (JR/jreturn)))
                (vreset! l_progressCanvas (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
                (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Main Processors")
                (JR/invoke this :jm_setWait_1 (JR/fget this :WAIT))
                (JR/invoke this :jm_loadState_0)
                (vreset! l_list (BasicArrayListD/jnew_0))
                (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
                (vreset! l_gameFeatureFactory (JR/scall 'GameFeatureFactory :jm_getInstance_0))
                (if (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_gameFeatureFactory :ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                    (do
                    (JR/invoke @l_list :jm_add_1 (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_gameFeatureFactory :GAME_INPUT_LAYER_PROCESSOR))
                    (do
                    (JR/invoke @l_list :jm_add_1 (OptimizedGameInputLayerProcessorForCollidableLayer/jnew_0))))
                (if (JR/invoke @l_features :jm_isFeature_1 (JR/fget @l_gameFeatureFactory :TICKABLE_LAYER_PROCESSOR))
                    (do
                    (JR/invoke @l_list :jm_add_1 (OptimizedTickableLayerProcessor/jnew_0))))
                (JR/invoke (JR/fget this :gameLayerManager) :jm_setLayerProcessorList_1 @l_list)
                (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Initializing Game")))
            (JR/invoke this :jm_addPlayerGameInput_1 (JR/invoke (JR/fget this :gdGameInputProcessor) :jm_getPlayerGameInput_0))
            (JR/invoke this :jm_buildGame_1 false))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "_init" @l_e)) :else (throw jt))))))))

    
(defn jm_buildGame_1 [this p_isProgress]
  (let [ l_isProgress p_isProgress l_progressCanvas (volatile! nil) l_portion (volatile! nil) l_layerManager (volatile! nil)](JR/method
        (JR/fset this :specialAnimation (JR/scall 'GD1SpecialAnimation :jm_getInstance_2 this (JR/fget this :gameLayerManager)))
        (JR/invoke this :jm_setPlayingGameState_0)
        (JR/invoke this :jm_loadResources_1 (JR/invoke (JR/invoke (JR/fget this :gameLayerManager) :jm_getGameInfo_0) :jm_getCurrentLevel_0))
        (vreset! l_progressCanvas (JR/scall 'ProgressCanvasFactory :jm_getInstance_0))
        (vreset! l_portion 30)
        (if (and l_isProgress (JR/invoke this :jm_isMainCanvas_0))
            (do
            (JR/invoke @l_progressCanvas :jm_start_0)
            (JR/invoke (JR/invoke this :jm_getCustomCommandListener_0) :jm_commandAction_2 (JR/fget (JR/scall 'MyCommandsFactory :jm_getInstance_0) :SET_DISPLAYABLE) @l_progressCanvas)
            (vreset! l_portion 4)))
        (JR/invoke (JR/scall 'PrimaryPlayerQueueFactory :jm_getInstance_0) :jm_clear_0)
        (JR/invoke (JR/scall 'SecondaryPlayerQueueFactory :jm_getInstance_0) :jm_clear_0)
        (if (not (JR/invoke this :jm_isRunning_0))
            (do
            (JR/jreturn)))
        (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Building Game Level")
        (vreset! l_layerManager (JR/invoke this :jm_getLayerManager_0))
        (JR/invoke (GDGameTitleLevelBuilder/jnew_1 @l_layerManager) :jm_build_0)
        (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Set Background")
        (if (not (JR/invoke this :jm_isRunning_0))
            (do
            (JR/jreturn)))
        (JR/invoke @l_progressCanvas :jm_addNormalPortion_2 (JR/fget this :portion) "Ending Custom Build")
        (if (not (JR/eq (JR/invoke (JR/invoke (JR/fget this :gameLayerManager) :jm_getGameInfo_0) :jm_getGameType_0) (JR/fget (JR/scall 'GameTypeFactory :jm_getInstance_0) :BOT)))
            (do
            nil))
        (JR/invoke-super 'CombatGameCanvas this :jm_buildGame_1 (JR/fget this :portion))
        (JR/invoke (JR/invoke this :jm_getStartIntermissionInterface_0) :jm_setEnabled_1 true)
        (JR/invoke (JR/invoke this :jm_getEndLevelIntermissionInterface_0) :jm_setEnabled_1 false)
        (JR/invoke this :jm_setGameState_1 (JR/fget (JR/fget this :gameStateFactory) :PLAYING_GAME_STATE)))))
(JR/signature 'GDGameTitleCanvas :jm_buildGame_1 "Z" 'jm_buildGame_1)

    
(defn jm_setGameState_1 [this p_gameState]
  (let [ l_gameState p_gameState l_intermissionFactory (volatile! nil)]
        (JR/invoke-super 'CombatGameCanvas this :jm_setGameState_1 l_gameState)
        (vreset! l_intermissionFactory (JR/scall 'IntermissionFactory :jm_getInstance_0))
        (if (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget (JR/fget this :gameStateFactory) :PLAYING_GAME_STATE))
            (do
            (JR/invoke this :jm_setMainStateProcessor_1 (JR/invoke this :jm_getProcessGameProcessor_0)))
            (if (or (or (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget @l_intermissionFactory :WAIT_LEVEL_INTERMISSION_GAME_STATE)) (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget @l_intermissionFactory :SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) (JR/eq (JR/invoke this :jm_getGameState_0) (JR/fget @l_intermissionFactory :SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)))
            (do
            nil)
            (do
            (JR/invoke this :jm_setMainStateProcessor_1 (JR/invoke this :jm_getProcessGameProcessor_0)))))))
(JR/signature 'GDGameTitleCanvas :jm_setGameState_1 "Lorg/allbinary/game/state/GameState;" 'jm_setGameState_1)

    
(defn jm_draw_1 [this p_graphics]
  (let [ l_graphics p_graphics]
        (JR/invoke this :jm_clear_1 l_graphics)
        (JR/invoke (JR/fget this :basicSetColorUtil) :jm_setBasicColorP_2 l_graphics (JR/invoke (JR/fget this :gameLayerManager) :jm_getForegroundBasicColor_0))
        (JR/invoke (JR/fget this :tileLayerPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :gameLayerManager) :jm_paint_3 l_graphics 0 0)
        (JR/invoke (JR/fget this :nonBotPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :gameSpecificPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :touchPaintable) :jm_paint_1 l_graphics)
        (JR/invoke (JR/fget this :screenCapture) :jm_saveFrame_0)
        (JR/invoke (JR/invoke this :jm_getTouchPaintableP_0) :jm_paint_1 l_graphics)))
(JR/signature 'GDGameTitleCanvas :jm_draw_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_draw_1)

    
(defn jm_processGame_0 [this]
  (let []
        (if (JR/invoke (JR/fget this :playerTimeDelayHelper) :jm_isTimeTNT_0)
            (do
            (if (JR/invoke (JR/fget this :features) :jm_isFeature_1 (JR/fget this :soundGameFeature))
                (do
                nil))))
        (JR/invoke-super 'CombatGameCanvas this :jm_processGame_0)
        (JR/invoke (JR/fget this :gamePerformanceInitUpdatePaintable) :jm_update_0)))

    
(defn jm_processPlayingGame_0 [this]
  (let []
        (JR/invoke (JR/fget this :gdNodeStatsFactory) :jm_reset_0)
        (JR/invoke (JR/fget this :musicManager) :jm_process_0)
        (JR/invoke (JR/fget this :gdGameInputProcessor) :jm_process_2 (JR/fget this :gameLayerManager) (JR/fget this :specialAnimation))
        (JR/invoke-super 'CombatGameCanvas this :jm_processPlayingGame_0)
        (JR/invoke (JR/fget this :specialAnimation) :jm_process_0)
        (JR/invoke (JR/fget this :gdNodeStatsFactory) :jm_log_2 (JR/fget this :stringBuilder) this)))

    
(defn jm_nextSong_3 [this p_nextSongSound p_leftVolume p_rightVolume]
  (let [ l_nextSongSound p_nextSongSound l_leftVolume p_leftVolume l_rightVolume p_rightVolume]
        (JR/invoke (JR/fget this :musicManager) :jm_nextSong_3 l_nextSongSound l_leftVolume l_rightVolume)))
(JR/signature 'GDGameTitleCanvas :jm_nextSong_3 "Lorg/allbinary/media/audio/Sound;II" 'jm_nextSong_3)

    
(defn jm_endGameThread_0 [this]
  (let []
        (JR/invoke-super 'CombatGameCanvas this :jm_endGameThread_0)
        (JR/invoke (JR/fget this :musicManager) :jm_stop_0)))

    
(defn jm_addCommands_0 [this]
  (let [ l_gdGameCommandFactory (volatile! nil) l_gameCommandsFactory (volatile! nil) l_myCommandsFactory (volatile! nil)]
        (vreset! l_gdGameCommandFactory (JR/scall 'GDGameCommandFactory :jm_getInstance_0))
        (vreset! l_gameCommandsFactory (JR/scall 'GameCommandsFactory :jm_getInstance_0))
        (vreset! l_myCommandsFactory (JR/scall 'MyCommandsFactory :jm_getInstance_0))
        (if (not (JR/eq (JR/scall 'DebugFactory :jm_getInstance_0) (JR/scall 'NoDebug :jm_getInstance_0)))
            (do
            (JR/invoke this :jm_addCommand_1 (JR/fget @l_gameCommandsFactory :START_TRACE))))
        (JR/invoke this :jm_addCommand_1 (JR/fget @l_gameCommandsFactory :RESTART_COMMAND))
        (JR/invoke this :jm_addCommand_1 (JR/fget @l_myCommandsFactory :PAUSE_COMMAND))
        (JR/invoke this :jm_addCommand_1 (JR/fget @l_gameCommandsFactory :QUIT_COMMAND))))

    
(defn jm_handleRawKey_3 [this p_keyCode p_deviceId p_repeated]
  (let [ l_keyCode p_keyCode l_deviceId p_deviceId l_repeated p_repeated]</xsl:text>
<xsl:text>
        nil))
(JR/signature 'GDGameTitleCanvas :jm_handleRawKey_3 "IIZ" 'jm_handleRawKey_3)

    
(defn jm_addKeyInputListener_1 [this p_playerGameInput]
  (let [ l_playerGameInput p_playerGameInput]
        (JR/invoke-super 'CombatGameCanvas this :jm_addKeyInputListener_1 l_playerGameInput)
        (JR/invoke (JR/invoke (JR/fget this :downKeyEventHandler) :jm_getInstanceForPlayer_1 (JR/invoke l_playerGameInput :jm_getPlayerInputId_0)) :jm_addListenerSingleThreaded_1 l_playerGameInput)
        (JR/invoke (JR/invoke (JR/fget this :upKeyEventHandler) :jm_getInstanceForPlayer_1 (JR/invoke l_playerGameInput :jm_getPlayerInputId_0)) :jm_addListenerSingleThreaded_1 l_playerGameInput)))
(JR/signature 'GDGameTitleCanvas :jm_addKeyInputListener_1 "Lorg/allbinary/game/input/PlayerGameInput;" 'jm_addKeyInputListener_1)

    
(defn jm_removeKeyInputListener_1 [this p_playerGameInput]
  (let [ l_playerGameInput p_playerGameInput]
        (JR/invoke-super 'CombatGameCanvas this :jm_removeKeyInputListener_1 l_playerGameInput)
        (JR/invoke (JR/fget this :downKeyEventHandler) :jm_removeListener_1 l_playerGameInput)
        (JR/invoke (JR/fget this :upKeyEventHandler) :jm_removeListener_1 l_playerGameInput)))
(JR/signature 'GDGameTitleCanvas :jm_removeKeyInputListener_1 "Lorg/allbinary/game/input/PlayerGameInput;" 'jm_removeKeyInputListener_1)

    
(defn jm_setRunning_1 [this p_running]
  (let [ l_running p_running l_features (volatile! nil) l_currentDisplayableFactory (volatile! nil) l_e (volatile! nil)]
        (JR/invoke-super 'CombatGameCanvas this :jm_setRunning_1 l_running)
        (try (do
            (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
            (if (and (or (JR/invoke @l_features :jm_isDefault_1 (JR/fget (JR/scall 'OpenGLFeatureFactory :jm_getInstance_0) :OPENGL)) (JR/scall 'J2MEUtil :jm_isHTML_0)) (not l_running))
                (do
                (vreset! l_currentDisplayableFactory (JR/scall 'CurrentDisplayableFactory :jm_getInstance_0))
                (JR/invoke @l_currentDisplayableFactory :jm_clearRunnable_0)
                (JR/invoke this :jm_end_0))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/sget 'GDGameTitleCanvas "SET_RUNNING") @l_e)) :else (throw jt)))))))
(JR/signature 'GDGameTitleCanvas :jm_setRunning_1 "Z" 'jm_setRunning_1)

    
(defn jm_end2_0 [this]
  (let []
        nil))

    
(defn jm_end_0 [this]
  (let [ l_e (volatile! nil)]
        (try (do
            (JR/invoke-super 'CombatGameCanvas this :jm_end_0)
            (JR/invoke (JR/fget this :musicManager) :jm_stop_0)
            (JR/invoke this :jm_cleanupManager_0)
            (JR/invoke (JR/fget this :specialAnimation) :jm_reset_0)
            (JR/invoke (JR/scall 'GDGameGlobals :jm_getInstance_0) :jm_reset_0)
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :END) this (JR/fget (JR/fget this :commonStrings) :END)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :END) @l_e)) :else (throw jt)))))))



</xsl:text>
</xsl:when>
</xsl:choose></xsl:template>
</xsl:stylesheet>
