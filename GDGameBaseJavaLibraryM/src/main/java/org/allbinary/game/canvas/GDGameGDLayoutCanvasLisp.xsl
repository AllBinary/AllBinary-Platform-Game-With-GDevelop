<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;;
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;;
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;;
;;;; Created By: Travis Berthelot
;;;; 
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGamePhase1Canvas (CombatGameCanvas)
  ((f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_imageCache :initform nil)
   (f_GD_LAYOUT_COLOR :initform nil)
   (f_WAIT :initform 0)
   (f_portion :initform 0)
   (f_gdResources :initform nil)
   (f_gdNodeStatsFactory :initform nil)
   (f_stringBuilder :initform nil)
   (f_specialAnimation :initform nil)
   (f_tileLayerPaintable :initform nil)
   (f_gdGameInputProcessor :initform nil)
   (f_downKeyEventHandler :initform nil)
   (f_upKeyEventHandler :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_musicManager :initform nil)
   (f_abeClientInformation :initform nil)
   (f_initGameProcessor :initform nil)
   (f_gamePerformanceInitUpdatePaintable :initform nil)
   (f_gyroOrientationSensor :initform nil)
   (f_accelerometerOrientationSensor :initform nil)
   (f_playerTimeDelayHelper :initform nil)
   (f_primaryPlayerQueue :initform nil)
   (f_secondaryPlayerQueue :initform nil)
   (f_features :initform nil)
   (f_soundGameFeature :initform nil)))

    
(defun GDGamePhase1Canvas.jnew_3 (_abeClientInformation _commandListener _allBinaryGameLayerManager)
  (declare (ignorable _abeClientInformation _commandListener _allBinaryGameLayerManager))
  (let ((this (make-instance 'GDGamePhase1Canvas)))
    (GDGamePhase1Canvas.jinit_3 this _abeClientInformation _commandListener _allBinaryGameLayerManager)
    this))

(defun GDGamePhase1Canvas.jinit_3 (this _abeClientInformation _commandListener _allBinaryGameLayerManager)
  (declare (ignorable this _abeClientInformation _commandListener _allBinaryGameLayerManager))
  (let (_backgroundBasicColor _foregroundBasicColor)
  (declare (ignorable _backgroundBasicColor _foregroundBasicColor))
    (block jreturn
        (progn (JR.superInit "CombatGameCanvas" 5 this _commandListener _allBinaryGameLayerManager (NoHighScoresFactory.jm_getInstance_0) (GDGameStaticInitializerFactory.jnew_0) nil)
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageCache) (ImageCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_GD_LAYOUT_COLOR) "GDLayout1Color")
    (setf (slot-value this 'f_WAIT) (jm_getDelay_0 (GameSpeed.jm_getInstance_0)))
    (setf (slot-value this 'f_portion) 4)
    (setf (slot-value this 'f_gdResources) (GDResources.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_stringBuilder) (StringMaker.jnew_0))
    (setf (slot-value this 'f_specialAnimation) (SpecialAnimation.jm_getInstance_0))
    (setf (slot-value this 'f_tileLayerPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_gdGameInputProcessor) (GDGameInputProcessor.jnew_0))
    (setf (slot-value this 'f_downKeyEventHandler) (DownKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_upKeyEventHandler) (UpKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_initGameProcessor) (InitGameProcessor.jnew_1 this))
    (setf (slot-value this 'f_gamePerformanceInitUpdatePaintable) (GamePerformanceInitUpdatePaintable.jnew_0))
    (setf (slot-value this 'f_gyroOrientationSensor) (GyroSensorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_accelerometerOrientationSensor) (AccelerometerSensorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_playerTimeDelayHelper) (TimeDelayHelper.jnew_1 2000))
    (setf (slot-value this 'f_primaryPlayerQueue) (PrimaryPlayerQueueFactory.jm_getInstance_0))
    (setf (slot-value this 'f_secondaryPlayerQueue) (SecondaryPlayerQueueFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_soundGameFeature) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_SOUND)) nil)
        (setf (slot-value (JR.lexicalField this 'f_gdResources) 'f_currentLayoutRequiredTotal) 0)
        (setf (JR.lexicalField this 'f_abeClientInformation) _abeClientInformation)
        (setf (JR.lexicalField this 'f_musicManager) (MusicManagerFactory.jm_createMusicManager_1 (slot-value (GD0GameMusicFactory.jm_getInstance_0) 'f_soundList)))
        (jm_cleanupGame_0 this)
        (jm_addListener_1 (LayerManagerEventHandler.jm_getInstance_0) (GroupLayerManagerListener.jm_getInstance_0))
        (setf _backgroundBasicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 99 99 99)))
        (setf _foregroundBasicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 (JR.i32 (- 255 (JR.i32 (slot-value _backgroundBasicColor 'f_red)))) (JR.i32 (- 255 (JR.i32 (slot-value _backgroundBasicColor 'f_green)))) (JR.i32 (- 255 (JR.i32 (slot-value _backgroundBasicColor 'f_blue)))))))
        (jm_setBackgroundBasicColor_1 (JR.lexicalField this 'f_gameLayerManager) _backgroundBasicColor)
        (jm_setForegroundBasicColor_1 (JR.lexicalField this 'f_gameLayerManager) _foregroundBasicColor)))
  this)

    
(unless (fboundp 'jm_getInGameMenuBehavior_0) (defgeneric jm_getInGameMenuBehavior_0 (this)))
(defmethod jm_getInGameMenuBehavior_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (BaseMenuBehavior.jm_getInstance_0)))))

    
(unless (fboundp 'jm_setProcessGameProcessorInit_0) (defgeneric jm_setProcessGameProcessorInit_0 (this)))
(defmethod jm_setProcessGameProcessorInit_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isInGame_0 (ProgressCanvasFactory.jm_getInstance_0))
            (progn
            (jm_setProcessGameProcessor_1 this (GameProcessor.jnew_1 this))
            (if (eq (jm_getMainStateProcessor_0 this) (JR.lexicalField this 'f_initGameProcessor))
                (progn
                (if (eq (jm_getGameState_0 this) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE))
                    (progn
                    (jm_setMainStateProcessor_1 this (jm_getProcessGameProcessor_0 this)))))))
            (progn
            (jm_setProcessGameProcessor_1 this (JR.lexicalField this 'f_initGameProcessor)))))))

    
(unless (fboundp 'jm_setPlayingGameState_0) (defgeneric jm_setPlayingGameState_0 (this)))
(defmethod jm_setPlayingGameState_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setWait_1 this (JR.lexicalField this 'f_WAIT))
        (jm_setGameSpecificPaintableP_1 this (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GDGamePhase1Canvas_1))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _graphics) (declare (ignorable janonSelf _graphics)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                (jm_paintXY_3 (JR.lexicalField this 'f_specialAnimation) _graphics 0 0))))) (lambda (janonSelf _graphics) (declare (ignorable janonSelf _graphics)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_specialAnimation) _graphics 0 0 0))))))) (JR.superInit "Paintable" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_specialAnimation) (GD0SpecialAnimation.jm_getInstance_0)) ) janon)))))

    
(unless (fboundp 'jm_open_0) (defgeneric jm_open_0 (this)))
(defmethod jm_open_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_open_0) this)
        (jm_open_0 (JR.lexicalField this 'f_specialAnimation)))))

    
(unless (fboundp 'jm_close_0) (defgeneric jm_close_0 (this)))
(defmethod jm_close_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_close_0) this)
        (jm_close_0 (JR.lexicalField this 'f_specialAnimation)))))

    
(unless (fboundp 'jm_initSpecialPaint_0) (defgeneric jm_initSpecialPaint_0 (this)))
(defmethod jm_initSpecialPaint_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_initSpecialPaint_0) this)
        (setf (slot-value (GameNotificationEventHandler.jm_getInstance_0) 'f_enabled) nil)
        (jm_setStartIntermissionPaintable_1 this (NullInitUpdatePaintable.jm_getInstance_0)))))

    
(unless (fboundp 'jm_mediaInit_0) (defgeneric jm_mediaInit_0 (this)))
(defmethod jm_mediaInit_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "mediaInit")
        (AllBinaryMediaManager.jm_init_1 (GDGameSoundsFactory.jm_getInstance_0)))))

    
(unless (fboundp 'jm_updateTouch_0) (defgeneric jm_updateTouch_0 (this)))
(defmethod jm_updateTouch_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let (_gameInfo)
  (declare (ignorable _gameInfo))
    (block jreturn
        (setf _gameInfo (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))))))

    
(unless (fboundp 'jm_initConfigurable_1) (defgeneric jm_initConfigurable_1 (this p1)))
(defmethod jm_initConfigurable_1 ((this GDGamePhase1Canvas) _abeClientInformation)
  (declare (ignorable this _abeClientInformation))
  (let (_progressCanvas)
  (declare (ignorable _progressCanvas))
    (block jreturn
        (handler-case (progn
            (setf _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (if (jm_isChanged_0 (ChangedGameFeatureListener.jm_getInstance_0))
                (progn
                (JR.superCall (quote CombatGameCanvas) (function jm_initConfigurable_1) this _abeClientInformation)
                (AllBinaryVibration.jm_init_0)
                (JR.superCall (quote CombatGameCanvas) (function jm_initConfigurablePortion_1) this (JR.lexicalField this 'f_portion))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                (jm_setChanged_1 (ChangedGameFeatureListener.jm_getInstance_0) nil)
                (if (not (jm_isRunning_0 this))
                    (progn
                    (return-from jreturn))))
                (progn
                (jm_addNormalPortion_2 _progressCanvas 4 "Skipping Configurable")))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "initConfigurable" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_threadInit_0) (defgeneric jm_threadInit_0 (this)))
(defmethod jm_threadInit_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let (_portion _progressCanvas _list _features _gameFeatureFactory)
  (declare (ignorable _portion _progressCanvas _list _features _gameFeatureFactory))
    (block jreturn
        (handler-case (progn
            (setf _portion 60)
            (JR.superCall (quote CombatGameCanvas) (function jm_initApp_1) this (JR.lexicalField this 'f_abeClientInformation))
            (if (not (jm_isRunning_0 this))
                (progn
                (return-from jreturn)))
            (if (not (jm_isInitialized_0 this))
                (progn
                (if (not (jm_isRunning_0 this))
                    (progn
                    (return-from jreturn)))
                (setf _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Main Processors")
                (jm_setWait_1 this (JR.lexicalField this 'f_WAIT))
                (jm_loadState_0 this)
                (setf _list (BasicArrayListD.jnew_0))
                (setf _features (Features.jm_getInstance_0))
                (setf _gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
                (if (jm_isFeature_1 _features (slot-value _gameFeatureFactory 'f_ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                    (progn
                    (jm_add_1 _list (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jnew_0))))
                (if (jm_isFeature_1 _features (slot-value _gameFeatureFactory 'f_GAME_INPUT_LAYER_PROCESSOR))
                    (progn
                    (jm_add_1 _list (OptimizedGameInputLayerProcessorForCollidableLayer.jnew_0))))
                (if (jm_isFeature_1 _features (slot-value _gameFeatureFactory 'f_TICKABLE_LAYER_PROCESSOR))
                    (progn
                    (jm_add_1 _list (OptimizedTickableLayerProcessor.jnew_0))))
                (jm_setLayerProcessorList_1 (JR.lexicalField this 'f_gameLayerManager) _list)
                (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Initializing Game")))
            (jm_addPlayerGameInput_1 this (jm_getPlayerGameInput_0 (JR.lexicalField this 'f_gdGameInputProcessor)))
            (jm_buildGame_1 this nil)
            (jm_initOnRun_2 (FullScreenUtil.jm_getInstance_0) this (jm_getCustomCommandListener_0 this))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "_init" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_buildGame_1) (defgeneric jm_buildGame_1 (this p1)))
(defmethod jm_buildGame_1 ((this GDGamePhase1Canvas) _isProgress)
  (declare (ignorable this _isProgress))
  (let (_progressCanvas _portion _layerManager)
  (declare (ignorable _progressCanvas _portion _layerManager))
    (block jreturn
        (setf (JR.lexicalField this 'f_specialAnimation) (GD0SpecialAnimation.jm_getInstance_2 this (JR.lexicalField this 'f_gameLayerManager)))
        (jm_setPlayingGameState_0 this)
        (jm_loadResources_1 this (jm_getCurrentLevel_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))))
        (setf _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (setf _portion 30)
        (if (and _isProgress (jm_isMainCanvas_0 this))
            (progn
            (jm_start_0 _progressCanvas)
            (jm_commandAction_2 (jm_getCustomCommandListener_0 this) (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_SET_DISPLAYABLE) _progressCanvas)
            (setf _portion 4)))
        (jm_clear_0 (PrimaryPlayerQueueFactory.jm_getInstance_0))
        (jm_clear_0 (SecondaryPlayerQueueFactory.jm_getInstance_0))
        (if (not (jm_isRunning_0 this))
            (progn
            (return-from jreturn)))
        (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Building Game Level")
        (setf _layerManager (jm_getLayerManager_0 this))
        (jm_build_0 (GDGamePhase1LevelBuilder.jnew_1 _layerManager))
        (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Set Background")
        (if (not (jm_isRunning_0 this))
            (progn
            (return-from jreturn)))
        (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Ending Custom Build")
        (if (not (eq (jm_getGameType_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))) (slot-value (GameTypeFactory.jm_getInstance_0) 'f_BOT)))
            (progn
            nil))
        (JR.superCall (quote CombatGameCanvas) (function jm_buildGame_1) this (JR.lexicalField this 'f_portion))
        (jm_setEnabled_1 (jm_getStartIntermissionInterface_0 this) t)
        (jm_setEnabled_1 (jm_getEndLevelIntermissionInterface_0 this) nil)
        (jm_setGameState_1 this (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE)))))

    
(unless (fboundp 'jm_setGameState_1) (defgeneric jm_setGameState_1 (this p1)))
(defmethod jm_setGameState_1 ((this GDGamePhase1Canvas) _gameState)
  (declare (ignorable this _gameState))
  (let (_intermissionFactory)
  (declare (ignorable _intermissionFactory))
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_setGameState_1) this _gameState)
        (setf _intermissionFactory (IntermissionFactory.jm_getInstance_0))
        (if (eq (jm_getGameState_0 this) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE))
            (progn
            (jm_setMainStateProcessor_1 this (jm_getProcessGameProcessor_0 this)))
            (if (or (or (eq (jm_getGameState_0 this) (slot-value _intermissionFactory 'f_WAIT_LEVEL_INTERMISSION_GAME_STATE)) (eq (jm_getGameState_0 this) (slot-value _intermissionFactory 'f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) (eq (jm_getGameState_0 this) (slot-value _intermissionFactory 'f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)))
            (progn
            nil)
            (progn
            (jm_setMainStateProcessor_1 this (jm_getProcessGameProcessor_0 this))))))))

    
(unless (fboundp 'jm_draw_1) (defgeneric jm_draw_1 (this p1)))
(defmethod jm_draw_1 ((this GDGamePhase1Canvas) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_clear_1 this _graphics)
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) _graphics (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager)))
        (jm_paint_1 (JR.lexicalField this 'f_tileLayerPaintable) _graphics)
        (jm_paint_3 (JR.lexicalField this 'f_gameLayerManager) _graphics 0 0)
        (jm_paint_1 (JR.lexicalField this 'f_nonBotPaintable) _graphics)
        (jm_paint_1 (JR.lexicalField this 'f_gameSpecificPaintable) _graphics)
        (jm_paint_1 (JR.lexicalField this 'f_touchPaintable) _graphics)
        (jm_saveFrame_0 (JR.lexicalField this 'f_screenCapture))
        (jm_paint_1 (jm_getTouchPaintableP_0 this) _graphics))))

    
(unless (fboundp 'jm_processGame_0) (defgeneric jm_processGame_0 (this)))
(defmethod jm_processGame_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_playerTimeDelayHelper))
            (progn
            (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (JR.lexicalField this 'f_soundGameFeature))
                (progn
                nil))))
        (JR.superCall (quote CombatGameCanvas) (function jm_processGame_0) this)
        (jm_update_0 (JR.lexicalField this 'f_gamePerformanceInitUpdatePaintable)))))

    
(unless (fboundp 'jm_processPlayingGame_0) (defgeneric jm_processPlayingGame_0 (this)))
(defmethod jm_processPlayingGame_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_reset_0 (JR.lexicalField this 'f_gdNodeStatsFactory))
        (jm_process_0 (JR.lexicalField this 'f_musicManager))
        (jm_process_2 (JR.lexicalField this 'f_gdGameInputProcessor) (JR.lexicalField this 'f_gameLayerManager) (JR.lexicalField this 'f_specialAnimation))
        (JR.superCall (quote CombatGameCanvas) (function jm_processPlayingGame_0) this)
        (jm_process_0 (JR.lexicalField this 'f_specialAnimation))
        (jm_log_2 (JR.lexicalField this 'f_gdNodeStatsFactory) (JR.lexicalField this 'f_stringBuilder) this))))

    
(unless (fboundp 'jm_nextSong_3) (defgeneric jm_nextSong_3 (this p1 p2 p3)))
(defmethod jm_nextSong_3 ((this GDGamePhase1Canvas) _nextSongSound _leftVolume _rightVolume)
  (declare (ignorable this _nextSongSound _leftVolume _rightVolume))
  (let ()
    (block jreturn
        (jm_nextSong_3 (JR.lexicalField this 'f_musicManager) _nextSongSound _leftVolume _rightVolume))))

    
(unless (fboundp 'jm_endGameThread_0) (defgeneric jm_endGameThread_0 (this)))
(defmethod jm_endGameThread_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_endGameThread_0) this)
        (jm_stop_0 (JR.lexicalField this 'f_musicManager)))))

    
(unless (fboundp 'jm_addCommands_0) (defgeneric jm_addCommands_0 (this)))
(defmethod jm_addCommands_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let (_gdGameCommandFactory _gameCommandsFactory _myCommandsFactory)
  (declare (ignorable _gdGameCommandFactory _gameCommandsFactory _myCommandsFactory))
    (block jreturn
        (setf _gdGameCommandFactory (GDGameCommandFactory.jm_getInstance_0))
        (setf _gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (setf _myCommandsFactory (MyCommandsFactory.jm_getInstance_0))
        (if (not (eq (DebugFactory.jm_getInstance_0) (NoDebug.jm_getInstance_0)))
            (progn
            (jm_addCommand_1 this (slot-value _gameCommandsFactory 'f_START_TRACE))))
        (jm_addCommand_1 this (slot-value _gameCommandsFactory 'f_RESTART_COMMAND))
        (jm_addCommand_1 this (slot-value _myCommandsFactory 'f_PAUSE_COMMAND))
        (jm_addCommand_1 this (slot-value _gameCommandsFactory 'f_QUIT_COMMAND)))))

    
(unless (fboundp 'jm_handleRawKey_3) (defgeneric jm_handleRawKey_3 (this p1 p2 p3)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>(defmethod jm_handleRawKey_3 ((this GDGamePhase1Canvas) _keyCode _deviceId _repeated)
  (declare (ignorable this _keyCode _deviceId _repeated))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_addKeyInputListener_1) (defgeneric jm_addKeyInputListener_1 (this p1)))
(defmethod jm_addKeyInputListener_1 ((this GDGamePhase1Canvas) _playerGameInput)
  (declare (ignorable this _playerGameInput))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_addKeyInputListener_1) this _playerGameInput)
        (jm_addListenerSingleThreaded_1 (jm_getInstanceForPlayer_1 (JR.lexicalField this 'f_downKeyEventHandler) (jm_getPlayerInputId_0 _playerGameInput)) _playerGameInput)
        (jm_addListenerSingleThreaded_1 (jm_getInstanceForPlayer_1 (JR.lexicalField this 'f_upKeyEventHandler) (jm_getPlayerInputId_0 _playerGameInput)) _playerGameInput))))

    
(unless (fboundp 'jm_removeAllGameKeyInputListenersOnBuild_0) (defgeneric jm_removeAllGameKeyInputListenersOnBuild_0 (this)))
(defmethod jm_removeAllGameKeyInputListenersOnBuild_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_removeKeyInputListener_1) (defgeneric jm_removeKeyInputListener_1 (this p1)))
(defmethod jm_removeKeyInputListener_1 ((this GDGamePhase1Canvas) _playerGameInput)
  (declare (ignorable this _playerGameInput))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_removeKeyInputListener_1) this _playerGameInput)
        (jm_removeListener_1 (JR.lexicalField this 'f_downKeyEventHandler) _playerGameInput)
        (jm_removeListener_1 (JR.lexicalField this 'f_upKeyEventHandler) _playerGameInput))))

    
(unless (fboundp 'jm_setRunning_1) (defgeneric jm_setRunning_1 (this p1)))
(defmethod jm_setRunning_1 ((this GDGamePhase1Canvas) _running)
  (declare (ignorable this _running))
  (let (_features _currentDisplayableFactory)
  (declare (ignorable _features _currentDisplayableFactory))
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_setRunning_1) this _running)
        (handler-case (progn
            (setf _features (Features.jm_getInstance_0))
            (if (and (or (jm_isDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL)) (J2MEUtil.jm_isHTML_0)) (not _running))
                (progn
                (setf _currentDisplayableFactory (CurrentDisplayableFactory.jm_getInstance_0))
                (jm_clearRunnable_0 _currentDisplayableFactory)
                (jm_end_0 this)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_SET_RUNNING) _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_end2_0) (defgeneric jm_end2_0 (this)))
(defmethod jm_end2_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_end_0) (defgeneric jm_end_0 (this)))
(defmethod jm_end_0 ((this GDGamePhase1Canvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (JR.superCall (quote CombatGameCanvas) (function jm_end_0) this)
            (jm_stop_0 (JR.lexicalField this 'f_musicManager))
            (jm_cleanupManager_0 this)
            (jm_reset_0 (JR.lexicalField this 'f_specialAnimation))
            (jm_reset_0 (GDGameGlobals.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) _e))) (t (error jcaught))))))))
(JR.inheritStatics "GDGamePhase1Canvas" "CombatGameCanvas")


(JR.classPackage "GDGamePhase1Canvas" "org.allbinary.game.canvas")

(defclass JAnonymous_org_allbinary_game_canvas_GDGamePhase1Canvas_1 (Paintable) ((jcallbacks :initform #()) (f_specialAnimation :initform nil)))
(JR.defmethod jm_paint_1 ((this JAnonymous_org_allbinary_game_canvas_GDGamePhase1Canvas_1) _graphics) (funcall (aref (slot-value this 'jcallbacks) 0) this _graphics))

(JR.defmethod jm_paintThreed_1 ((this JAnonymous_org_allbinary_game_canvas_GDGamePhase1Canvas_1) _graphics) (funcall (aref (slot-value this 'jcallbacks) 1) this _graphics))

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;;
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;;
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;;
;;;; Created By: Travis Berthelot
;;;; 
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameTitleCanvas (CombatGameCanvas)
  ((f_basicColorUtil :initform nil)
   (f_smallBasicColorCacheFactory :initform nil)
   (f_imageCache :initform nil)
   (f_GD_LAYOUT_COLOR :initform nil)
   (f_WAIT :initform 0)
   (f_portion :initform 0)
   (f_gdResources :initform nil)
   (f_gdNodeStatsFactory :initform nil)
   (f_stringBuilder :initform nil)
   (f_specialAnimation :initform nil)
   (f_tileLayerPaintable :initform nil)
   (f_gdGameInputProcessor :initform nil)
   (f_downKeyEventHandler :initform nil)
   (f_upKeyEventHandler :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_musicManager :initform nil)
   (f_abeClientInformation :initform nil)
   (f_initGameProcessor :initform nil)
   (f_gamePerformanceInitUpdatePaintable :initform nil)
   (f_gyroOrientationSensor :initform nil)
   (f_accelerometerOrientationSensor :initform nil)
   (f_playerTimeDelayHelper :initform nil)
   (f_primaryPlayerQueue :initform nil)
   (f_secondaryPlayerQueue :initform nil)
   (f_features :initform nil)
   (f_soundGameFeature :initform nil)))

    
(defun GDGameTitleCanvas.jnew_3 (_abeClientInformation _commandListener _allBinaryGameLayerManager)
  (declare (ignorable _abeClientInformation _commandListener _allBinaryGameLayerManager))
  (let ((this (make-instance 'GDGameTitleCanvas)))
    (GDGameTitleCanvas.jinit_3 this _abeClientInformation _commandListener _allBinaryGameLayerManager)
    this))

(defun GDGameTitleCanvas.jinit_3 (this _abeClientInformation _commandListener _allBinaryGameLayerManager)
  (declare (ignorable this _abeClientInformation _commandListener _allBinaryGameLayerManager))
  (let (_resourceStringArray _backgroundBasicColor _foregroundBasicColor)
  (declare (ignorable _resourceStringArray _backgroundBasicColor _foregroundBasicColor))
    (block jreturn
        (progn (JR.superInit "CombatGameCanvas" 5 this _commandListener _allBinaryGameLayerManager (NoHighScoresFactory.jm_getInstance_0) (GDGameStaticInitializerFactory.jnew_0) nil)
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_smallBasicColorCacheFactory) (SmallBasicColorCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_imageCache) (ImageCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_GD_LAYOUT_COLOR) "GDLayout2Color")
    (setf (slot-value this 'f_WAIT) (jm_getDelay_0 (GameSpeed.jm_getInstance_0)))
    (setf (slot-value this 'f_portion) 4)
    (setf (slot-value this 'f_gdResources) (GDResources.jm_getInstance_0))
    (setf (slot-value this 'f_gdNodeStatsFactory) (GDNodeStatsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_stringBuilder) (StringMaker.jnew_0))
    (setf (slot-value this 'f_specialAnimation) (SpecialAnimation.jm_getInstance_0))
    (setf (slot-value this 'f_tileLayerPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_gdGameInputProcessor) (GDGameInputProcessor.jnew_0))
    (setf (slot-value this 'f_downKeyEventHandler) (DownKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_upKeyEventHandler) (UpKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_initGameProcessor) (InitGameProcessor.jnew_1 this))
    (setf (slot-value this 'f_gamePerformanceInitUpdatePaintable) (GamePerformanceInitUpdatePaintable.jnew_0))
    (setf (slot-value this 'f_gyroOrientationSensor) (GyroSensorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_accelerometerOrientationSensor) (AccelerometerSensorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_playerTimeDelayHelper) (TimeDelayHelper.jnew_1 2000))
    (setf (slot-value this 'f_primaryPlayerQueue) (PrimaryPlayerQueueFactory.jm_getInstance_0))
    (setf (slot-value this 'f_secondaryPlayerQueue) (SecondaryPlayerQueueFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_soundGameFeature) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_SOUND)) nil)
        (jm_initProgress_0 (JR.lexicalField this 'f_imageCache))
        (setf _resourceStringArray (slot-value (JR.lexicalField this 'f_gdResources) 'f_resourceStringArray))
        (setf (slot-value (JR.lexicalField this 'f_gdResources) 'f_currentLayoutRequiredTotal) (length _resourceStringArray))
        (setf (JR.lexicalField this 'f_abeClientInformation) _abeClientInformation)
        (setf (JR.lexicalField this 'f_musicManager) (MusicManagerFactory.jm_createMusicManager_1 (slot-value (GD1GameMusicFactory.jm_getInstance_0) 'f_soundList)))
        (jm_cleanupGame_0 this)
        (jm_addListener_1 (LayerManagerEventHandler.jm_getInstance_0) (GroupLayerManagerListener.jm_getInstance_0))
        (setf _backgroundBasicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 209 209 209)))
        (setf _foregroundBasicColor (jm_getAndOrCreate_1 (JR.lexicalField this 'f_smallBasicColorCacheFactory) (jm_getARGB_4 (JR.lexicalField this 'f_basicColorUtil) 255 (JR.i32 (- 255 (JR.i32 (slot-value _backgroundBasicColor 'f_red)))) (JR.i32 (- 255 (JR.i32 (slot-value _backgroundBasicColor 'f_green)))) (JR.i32 (- 255 (JR.i32 (slot-value _backgroundBasicColor 'f_blue)))))))
        (jm_setBackgroundBasicColor_1 (JR.lexicalField this 'f_gameLayerManager) _backgroundBasicColor)
        (jm_setForegroundBasicColor_1 (JR.lexicalField this 'f_gameLayerManager) _foregroundBasicColor)))
  this)

    
(unless (fboundp 'jm_getInGameMenuBehavior_0) (defgeneric jm_getInGameMenuBehavior_0 (this)))
(defmethod jm_getInGameMenuBehavior_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (BaseMenuBehavior.jm_getInstance_0)))))

    
(unless (fboundp 'jm_setProcessGameProcessorInit_0) (defgeneric jm_setProcessGameProcessorInit_0 (this)))
(defmethod jm_setProcessGameProcessorInit_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isInGame_0 (ProgressCanvasFactory.jm_getInstance_0))
            (progn
            (jm_setProcessGameProcessor_1 this (GameProcessor.jnew_1 this))
            (if (eq (jm_getMainStateProcessor_0 this) (JR.lexicalField this 'f_initGameProcessor))
                (progn
                (if (eq (jm_getGameState_0 this) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE))
                    (progn
                    (jm_setMainStateProcessor_1 this (jm_getProcessGameProcessor_0 this)))))))
            (progn
            (jm_setProcessGameProcessor_1 this (JR.lexicalField this 'f_initGameProcessor)))))))

    
(unless (fboundp 'jm_setPlayingGameState_0) (defgeneric jm_setPlayingGameState_0 (this)))
(defmethod jm_setPlayingGameState_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setWait_1 this (JR.lexicalField this 'f_WAIT))
        (jm_setGameSpecificPaintableP_1 this (let ((janon (make-instance 'JAnonymous_org_allbinary_game_canvas_GDGameTitleCanvas_1))) (let ((*JR.enclosingInstance* this)) (JR.rememberOuter janon)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf _graphics) (declare (ignorable janonSelf _graphics)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                (jm_paintXY_3 (JR.lexicalField this 'f_specialAnimation) _graphics 0 0))))) (lambda (janonSelf _graphics) (declare (ignorable janonSelf _graphics)) (let ((this janonSelf)) (declare (ignorable this))
  (let ()
    (block jreturn
                (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_specialAnimation) _graphics 0 0 0))))))) (JR.superInit "Paintable" 0 janon ) (let ((this janon)) (setf (slot-value this 'f_specialAnimation) (GD1SpecialAnimation.jm_getInstance_0)) ) janon)))))

    
(unless (fboundp 'jm_open_0) (defgeneric jm_open_0 (this)))
(defmethod jm_open_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_open_0) this)
        (jm_open_0 (JR.lexicalField this 'f_specialAnimation)))))

    
(unless (fboundp 'jm_close_0) (defgeneric jm_close_0 (this)))
(defmethod jm_close_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_close_0) this)
        (jm_close_0 (JR.lexicalField this 'f_specialAnimation)))))

    
(unless (fboundp 'jm_initSpecialPaint_0) (defgeneric jm_initSpecialPaint_0 (this)))
(defmethod jm_initSpecialPaint_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_initSpecialPaint_0) this)
        (setf (slot-value (GameNotificationEventHandler.jm_getInstance_0) 'f_enabled) nil)
        (jm_setStartIntermissionPaintable_1 this (NullInitUpdatePaintable.jm_getInstance_0)))))

    
(unless (fboundp 'jm_mediaInit_0) (defgeneric jm_mediaInit_0 (this)))
(defmethod jm_mediaInit_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "mediaInit")
        (AllBinaryMediaManager.jm_init_1 (GDGameSoundsFactory.jm_getInstance_0)))))

    
(unless (fboundp 'jm_updateTouch_0) (defgeneric jm_updateTouch_0 (this)))
(defmethod jm_updateTouch_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let (_gameInfo)
  (declare (ignorable _gameInfo))
    (block jreturn
        (setf _gameInfo (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))))))

    
(unless (fboundp 'jm_initConfigurable_1) (defgeneric jm_initConfigurable_1 (this p1)))
(defmethod jm_initConfigurable_1 ((this GDGameTitleCanvas) _abeClientInformation)
  (declare (ignorable this _abeClientInformation))
  (let (_progressCanvas)
  (declare (ignorable _progressCanvas))
    (block jreturn
        (handler-case (progn
            (setf _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (if (jm_isChanged_0 (ChangedGameFeatureListener.jm_getInstance_0))
                (progn
                (JR.superCall (quote CombatGameCanvas) (function jm_initConfigurable_1) this _abeClientInformation)
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                (AllBinaryVibration.jm_init_0)
                (JR.superCall (quote CombatGameCanvas) (function jm_initConfigurablePortion_1) this (JR.lexicalField this 'f_portion))
                (jm_setChanged_1 (ChangedGameFeatureListener.jm_getInstance_0) nil)
                (if (not (jm_isRunning_0 this))
                    (progn
                    (return-from jreturn))))
                (progn
                (jm_addNormalPortion_2 _progressCanvas 4 "Skipping Configurable")))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "initConfigurable" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_threadInit_0) (defgeneric jm_threadInit_0 (this)))
(defmethod jm_threadInit_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let (_portion _progressCanvas _list _features _gameFeatureFactory)
  (declare (ignorable _portion _progressCanvas _list _features _gameFeatureFactory))
    (block jreturn
        (handler-case (progn
            (setf _portion 60)
            (JR.superCall (quote CombatGameCanvas) (function jm_initApp_1) this (JR.lexicalField this 'f_abeClientInformation))
            (if (not (jm_isRunning_0 this))
                (progn
                (return-from jreturn)))
            (if (not (jm_isInitialized_0 this))
                (progn
                (if (not (jm_isRunning_0 this))
                    (progn
                    (return-from jreturn)))
                (setf _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Main Processors")
                (jm_setWait_1 this (JR.lexicalField this 'f_WAIT))
                (jm_loadState_0 this)
                (setf _list (BasicArrayListD.jnew_0))
                (setf _features (Features.jm_getInstance_0))
                (setf _gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
                (if (jm_isFeature_1 _features (slot-value _gameFeatureFactory 'f_ARTIFICIAL_INTELLEGENCE_PROCESSOR))
                    (progn
                    (jm_add_1 _list (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jnew_0))))
                (if (jm_isFeature_1 _features (slot-value _gameFeatureFactory 'f_GAME_INPUT_LAYER_PROCESSOR))
                    (progn
                    (jm_add_1 _list (OptimizedGameInputLayerProcessorForCollidableLayer.jnew_0))))
                (if (jm_isFeature_1 _features (slot-value _gameFeatureFactory 'f_TICKABLE_LAYER_PROCESSOR))
                    (progn
                    (jm_add_1 _list (OptimizedTickableLayerProcessor.jnew_0))))
                (jm_setLayerProcessorList_1 (JR.lexicalField this 'f_gameLayerManager) _list)
                (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Initializing Game")))
            (jm_addPlayerGameInput_1 this (jm_getPlayerGameInput_0 (JR.lexicalField this 'f_gdGameInputProcessor)))
            (jm_buildGame_1 this nil)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "_init" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_buildGame_1) (defgeneric jm_buildGame_1 (this p1)))
(defmethod jm_buildGame_1 ((this GDGameTitleCanvas) _isProgress)
  (declare (ignorable this _isProgress))
  (let (_progressCanvas _portion _layerManager)
  (declare (ignorable _progressCanvas _portion _layerManager))
    (block jreturn
        (setf (JR.lexicalField this 'f_specialAnimation) (GD1SpecialAnimation.jm_getInstance_2 this (JR.lexicalField this 'f_gameLayerManager)))
        (jm_setPlayingGameState_0 this)
        (jm_loadResources_1 this (jm_getCurrentLevel_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))))
        (setf _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (setf _portion 30)
        (if (and _isProgress (jm_isMainCanvas_0 this))
            (progn
            (jm_start_0 _progressCanvas)
            (jm_commandAction_2 (jm_getCustomCommandListener_0 this) (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_SET_DISPLAYABLE) _progressCanvas)
            (setf _portion 4)))
        (jm_clear_0 (PrimaryPlayerQueueFactory.jm_getInstance_0))
        (jm_clear_0 (SecondaryPlayerQueueFactory.jm_getInstance_0))
        (if (not (jm_isRunning_0 this))
            (progn
            (return-from jreturn)))
        (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Building Game Level")
        (setf _layerManager (jm_getLayerManager_0 this))
        (jm_build_0 (GDGameTitleLevelBuilder.jnew_1 _layerManager))
        (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Set Background")
        (if (not (jm_isRunning_0 this))
            (progn
            (return-from jreturn)))
        (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Ending Custom Build")
        (if (not (eq (jm_getGameType_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))) (slot-value (GameTypeFactory.jm_getInstance_0) 'f_BOT)))
            (progn
            nil))
        (JR.superCall (quote CombatGameCanvas) (function jm_buildGame_1) this (JR.lexicalField this 'f_portion))
        (jm_setEnabled_1 (jm_getStartIntermissionInterface_0 this) t)
        (jm_setEnabled_1 (jm_getEndLevelIntermissionInterface_0 this) nil)
        (jm_setGameState_1 this (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE)))))

    
(unless (fboundp 'jm_setGameState_1) (defgeneric jm_setGameState_1 (this p1)))
(defmethod jm_setGameState_1 ((this GDGameTitleCanvas) _gameState)
  (declare (ignorable this _gameState))
  (let (_intermissionFactory)
  (declare (ignorable _intermissionFactory))
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_setGameState_1) this _gameState)
        (setf _intermissionFactory (IntermissionFactory.jm_getInstance_0))
        (if (eq (jm_getGameState_0 this) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE))
            (progn
            (jm_setMainStateProcessor_1 this (jm_getProcessGameProcessor_0 this)))
            (if (or (or (eq (jm_getGameState_0 this) (slot-value _intermissionFactory 'f_WAIT_LEVEL_INTERMISSION_GAME_STATE)) (eq (jm_getGameState_0 this) (slot-value _intermissionFactory 'f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE))) (eq (jm_getGameState_0 this) (slot-value _intermissionFactory 'f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)))
            (progn
            nil)
            (progn
            (jm_setMainStateProcessor_1 this (jm_getProcessGameProcessor_0 this))))))))

    
(unless (fboundp 'jm_draw_1) (defgeneric jm_draw_1 (this p1)))
(defmethod jm_draw_1 ((this GDGameTitleCanvas) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_clear_1 this _graphics)
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) _graphics (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager)))
        (jm_paint_1 (JR.lexicalField this 'f_tileLayerPaintable) _graphics)
        (jm_paint_3 (JR.lexicalField this 'f_gameLayerManager) _graphics 0 0)
        (jm_paint_1 (JR.lexicalField this 'f_nonBotPaintable) _graphics)
        (jm_paint_1 (JR.lexicalField this 'f_gameSpecificPaintable) _graphics)
        (jm_paint_1 (JR.lexicalField this 'f_touchPaintable) _graphics)
        (jm_saveFrame_0 (JR.lexicalField this 'f_screenCapture))
        (jm_paint_1 (jm_getTouchPaintableP_0 this) _graphics))))

    
(unless (fboundp 'jm_processGame_0) (defgeneric jm_processGame_0 (this)))
(defmethod jm_processGame_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_playerTimeDelayHelper))
            (progn
            (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (JR.lexicalField this 'f_soundGameFeature))
                (progn
                nil))))
        (JR.superCall (quote CombatGameCanvas) (function jm_processGame_0) this)
        (jm_update_0 (JR.lexicalField this 'f_gamePerformanceInitUpdatePaintable)))))

    
(unless (fboundp 'jm_processPlayingGame_0) (defgeneric jm_processPlayingGame_0 (this)))
(defmethod jm_processPlayingGame_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_reset_0 (JR.lexicalField this 'f_gdNodeStatsFactory))
        (jm_process_0 (JR.lexicalField this 'f_musicManager))
        (jm_process_2 (JR.lexicalField this 'f_gdGameInputProcessor) (JR.lexicalField this 'f_gameLayerManager) (JR.lexicalField this 'f_specialAnimation))
        (JR.superCall (quote CombatGameCanvas) (function jm_processPlayingGame_0) this)
        (jm_process_0 (JR.lexicalField this 'f_specialAnimation))
        (jm_log_2 (JR.lexicalField this 'f_gdNodeStatsFactory) (JR.lexicalField this 'f_stringBuilder) this))))

    
(unless (fboundp 'jm_nextSong_3) (defgeneric jm_nextSong_3 (this p1 p2 p3)))
(defmethod jm_nextSong_3 ((this GDGameTitleCanvas) _nextSongSound _leftVolume _rightVolume)
  (declare (ignorable this _nextSongSound _leftVolume _rightVolume))
  (let ()
    (block jreturn
        (jm_nextSong_3 (JR.lexicalField this 'f_musicManager) _nextSongSound _leftVolume _rightVolume))))

    
(unless (fboundp 'jm_endGameThread_0) (defgeneric jm_endGameThread_0 (this)))
(defmethod jm_endGameThread_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_endGameThread_0) this)
        (jm_stop_0 (JR.lexicalField this 'f_musicManager)))))

    
(unless (fboundp 'jm_addCommands_0) (defgeneric jm_addCommands_0 (this)))
(defmethod jm_addCommands_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let (_gdGameCommandFactory _gameCommandsFactory _myCommandsFactory)
  (declare (ignorable _gdGameCommandFactory _gameCommandsFactory _myCommandsFactory))
    (block jreturn
        (setf _gdGameCommandFactory (GDGameCommandFactory.jm_getInstance_0))
        (setf _gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (setf _myCommandsFactory (MyCommandsFactory.jm_getInstance_0))
        (if (not (eq (DebugFactory.jm_getInstance_0) (NoDebug.jm_getInstance_0)))
            (progn
            (jm_addCommand_1 this (slot-value _gameCommandsFactory 'f_START_TRACE))))
        (jm_addCommand_1 this (slot-value _gameCommandsFactory 'f_RESTART_COMMAND))
        (jm_addCommand_1 this (slot-value _myCommandsFactory 'f_PAUSE_COMMAND))
        (jm_addCommand_1 this (slot-value _gameCommandsFactory 'f_QUIT_COMMAND)))))

    
(unless (fboundp 'jm_handleRawKey_3) (defgeneric jm_handleRawKey_3 (this p1 p2 p3)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>(defmethod jm_handleRawKey_3 ((this GDGameTitleCanvas) _keyCode _deviceId _repeated)
  (declare (ignorable this _keyCode _deviceId _repeated))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_addKeyInputListener_1) (defgeneric jm_addKeyInputListener_1 (this p1)))
(defmethod jm_addKeyInputListener_1 ((this GDGameTitleCanvas) _playerGameInput)
  (declare (ignorable this _playerGameInput))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_addKeyInputListener_1) this _playerGameInput)
        (jm_addListenerSingleThreaded_1 (jm_getInstanceForPlayer_1 (JR.lexicalField this 'f_downKeyEventHandler) (jm_getPlayerInputId_0 _playerGameInput)) _playerGameInput)
        (jm_addListenerSingleThreaded_1 (jm_getInstanceForPlayer_1 (JR.lexicalField this 'f_upKeyEventHandler) (jm_getPlayerInputId_0 _playerGameInput)) _playerGameInput))))

    
(unless (fboundp 'jm_removeKeyInputListener_1) (defgeneric jm_removeKeyInputListener_1 (this p1)))
(defmethod jm_removeKeyInputListener_1 ((this GDGameTitleCanvas) _playerGameInput)
  (declare (ignorable this _playerGameInput))
  (let ()
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_removeKeyInputListener_1) this _playerGameInput)
        (jm_removeListener_1 (JR.lexicalField this 'f_downKeyEventHandler) _playerGameInput)
        (jm_removeListener_1 (JR.lexicalField this 'f_upKeyEventHandler) _playerGameInput))))

    
(unless (fboundp 'jm_setRunning_1) (defgeneric jm_setRunning_1 (this p1)))
(defmethod jm_setRunning_1 ((this GDGameTitleCanvas) _running)
  (declare (ignorable this _running))
  (let (_features _currentDisplayableFactory)
  (declare (ignorable _features _currentDisplayableFactory))
    (block jreturn
        (JR.superCall (quote CombatGameCanvas) (function jm_setRunning_1) this _running)
        (handler-case (progn
            (setf _features (Features.jm_getInstance_0))
            (if (and (or (jm_isDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL)) (J2MEUtil.jm_isHTML_0)) (not _running))
                (progn
                (setf _currentDisplayableFactory (CurrentDisplayableFactory.jm_getInstance_0))
                (jm_clearRunnable_0 _currentDisplayableFactory)
                (jm_end_0 this)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_SET_RUNNING) _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_end2_0) (defgeneric jm_end2_0 (this)))
(defmethod jm_end2_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_end_0) (defgeneric jm_end_0 (this)))
(defmethod jm_end_0 ((this GDGameTitleCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (JR.superCall (quote CombatGameCanvas) (function jm_end_0) this)
            (jm_stop_0 (JR.lexicalField this 'f_musicManager))
            (jm_cleanupManager_0 this)
            (jm_reset_0 (JR.lexicalField this 'f_specialAnimation))
            (jm_reset_0 (GDGameGlobals.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) _e))) (t (error jcaught))))))))
(JR.inheritStatics "GDGameTitleCanvas" "CombatGameCanvas")


(JR.classPackage "GDGameTitleCanvas" "org.allbinary.game.canvas")

(defclass JAnonymous_org_allbinary_game_canvas_GDGameTitleCanvas_1 (Paintable) ((jcallbacks :initform #()) (f_specialAnimation :initform nil)))
(JR.defmethod jm_paint_1 ((this JAnonymous_org_allbinary_game_canvas_GDGameTitleCanvas_1) _graphics) (funcall (aref (slot-value this 'jcallbacks) 0) this _graphics))

(JR.defmethod jm_paintThreed_1 ((this JAnonymous_org_allbinary_game_canvas_GDGameTitleCanvas_1) _graphics) (funcall (aref (slot-value this 'jcallbacks) 1) this _graphics))

</xsl:text>
</xsl:template>
</xsl:stylesheet>
