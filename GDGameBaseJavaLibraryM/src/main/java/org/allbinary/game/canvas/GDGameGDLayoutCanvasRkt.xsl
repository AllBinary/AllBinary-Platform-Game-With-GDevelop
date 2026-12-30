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
<xsl:text>#lang racket/base
;;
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

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/combat/canvas/CombatGameCanvas.rkt")
(lazy-require ["../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../org/allbinary/game/init/GDGameStaticInitializerFactory.rkt" (GDGameStaticInitializerFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/level/GDGamePhase1LevelBuilder.rkt" (GDGamePhase1LevelBuilder.jnew_1)])
(lazy-require ["../../../../org/allbinary/input/accelerometer/AccelerometerSensorFactory.rkt" (AccelerometerSensorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/gyro/GyroSensorFactory.rkt" (GyroSensorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/GDGameSoundsFactory.rkt" (GDGameSoundsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.rkt" (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jnew_0)])
(lazy-require ["../../../../org/allbinary/animation/special/SpecialAnimation.rkt" (SpecialAnimation.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/GameTypeFactory.rkt" (GameTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/IntermissionFactory.rkt" (IntermissionFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/canvas/FullScreenUtil.rkt" (FullScreenUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/debug/DebugFactory.rkt" (DebugFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/debug/NoDebug.rkt" (NoDebug.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/GDGameCommandFactory.rkt" (GDGameCommandFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/GameSpeed.rkt" (GameSpeed.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener.rkt" (ChangedGameFeatureListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/BaseMenuBehavior.rkt" (BaseMenuBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.rkt" (GamePerformanceInitUpdatePaintable.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/input/event/DownKeyEventHandler.rkt" (DownKeyEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/event/UpKeyEventHandler.rkt" (UpKeyEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.rkt" (OptimizedGameInputLayerProcessorForCollidableLayer.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener.rkt" (GroupLayerManagerListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeStatsFactory.rkt" (GDNodeStatsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/score/NoHighScoresFactory.rkt" (NoHighScoresFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/tick/OptimizedTickableLayerProcessor.rkt" (OptimizedTickableLayerProcessor.jnew_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory.rkt" (MyCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/music/MusicManagerFactory.rkt" (MusicManagerFactory.jm_createMusicManager_1)])
(lazy-require ["../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/CurrentDisplayableFactory.rkt" (CurrentDisplayableFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable.rkt" (NullInitUpdatePaintable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/paint/Paintable.rkt" (Paintable.jnew_0 Paintable.jclassValue Paintable.jinit_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/layer/event/LayerManagerEventHandler.rkt" (LayerManagerEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/AllBinaryVibration.rkt" (AllBinaryVibration.jm_init_0)])
(lazy-require ["../../../../org/allbinary/media/audio/AllBinaryMediaManager.rkt" (AllBinaryMediaManager.jm_init_1)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/GameProcessor.rkt" (GameProcessor.jnew_1)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/InitGameProcessor.rkt" (InitGameProcessor.jnew_1)])
(lazy-require ["../../../../org/allbinary/media/audio/GD0GameMusicFactory.rkt" (GD0GameMusicFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory.rkt" (PrimaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory.rkt" (SecondaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./GDGameInputProcessor.rkt" (GDGameInputProcessor.jnew_0)])
(lazy-require ["./GD0SpecialAnimation.rkt" (GD0SpecialAnimation.jm_getInstance_0 GD0SpecialAnimation.jm_getInstance_2)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/combat/canvas/CombatGameCanvas.rkt"))

(define GDGamePhase1Canvas%
  (class (let ([jvs CombatGameCanvas%]) (if (method-in-interface? 'jm_draw_1 (class-&gt;interface jvs)) (class jvs (super-new) (define/override (jm_draw_1 jp1) (send this jm_draw_1/jbody_GDGamePhase1Canvas jp1)) (define/public (jvsuper_GDGamePhase1Canvas_jm_draw_1 jp1) (super jm_draw_1 jp1))) (class jvs (super-new) (define/public (jm_draw_1 jp1) (send this jm_draw_1/jbody_GDGamePhase1Canvas jp1)) (define/public (jvsuper_GDGamePhase1Canvas_jm_draw_1 jp1) (void)))))
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGamePhase1Canvas")
    (inherit/super jm_initConfigurablePortion_1 jm_initApp_1)
    (field [f_basicColorUtil JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_imageCache JR.null])
    (field [f_GD_LAYOUT_COLOR JR.null])
    (field [f_WAIT 0])
    (field [f_portion 0])
    (field [f_gdResources JR.null])
    (field [f_gdNodeStatsFactory JR.null])
    (field [f_stringBuilder JR.null])
    (field [f_specialAnimation JR.null])
    (field [f_tileLayerPaintable JR.null])
    (field [f_gdGameInputProcessor JR.null])
    (field [f_downKeyEventHandler JR.null])
    (field [f_upKeyEventHandler JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_musicManager JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_initGameProcessor JR.null])
    (field [f_gamePerformanceInitUpdatePaintable JR.null])
    (field [f_gyroOrientationSensor JR.null])
    (field [f_accelerometerOrientationSensor JR.null])
    (field [f_playerTimeDelayHelper JR.null])
    (field [f_primaryPlayerQueue_pGDGamePhase1Canvas JR.null])
    (field [f_secondaryPlayerQueue_pGDGamePhase1Canvas JR.null])
    (field [f_features JR.null])
    (field [f_soundGameFeature JR.null])
    (define/override (jm_getInGameMenuBehavior_0)
    (let ()
      (let/ec jreturn
        (jreturn (BaseMenuBehavior.jm_getInstance_0)))))
    (define/override (jm_setProcessGameProcessorInit_0)
    (let ()
      (let/ec jreturn
        (if (JR.send (ProgressCanvasFactory.jm_getInstance_0) jm_isInGame_0)
            (begin
            (JR.send this jm_setProcessGameProcessor_1 (GameProcessor.jnew_1 this))
            (when (eq? (JR.send this jm_getMainStateProcessor_0) (JR.get-field f_initGameProcessor this))
                (begin
                (when (eq? (JR.send this jm_getGameState_0) (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this)))
                    (begin
                    (JR.send this jm_setMainStateProcessor_1 (JR.send this jm_getProcessGameProcessor_0)))))))
            (begin
            (JR.send this jm_setProcessGameProcessor_1 (JR.get-field f_initGameProcessor this)))))))
    (define/public (jm_setPlayingGameState_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setWait_1 (JR.get-field f_WAIT this))
        (JR.send this jm_setGameSpecificPaintableP_1 (let* (
      [_specialAnimation (GD0SpecialAnimation.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _graphics)
    (let ()
      (let/ec jreturn
                (send _specialAnimation jm_paintXY_3 _graphics 0 0))))]
      [janon_m2 (lambda (janonSelf _graphics)
    (let ()
      (let/ec jreturn
                (send _specialAnimation jm_paintThreedXYZ_4 _graphics 0 0 0))))]
      [janon (new (class (Paintable.jclassValue) (super-new)
        (define/override (jm_paint_1 _graphics) (janon_m1 janonThis _graphics))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        (define/override (jm_paintThreed_1 _graphics) (janon_m2 janonThis _graphics))) [jclass "Paintable"])])
    (JR.clinitChain (Paintable.jclassValue))
    (Paintable.jinit_0 janon)
    janon)))))
    (define/override (jm_open_0)
    (let ()
      (let/ec jreturn
        (super jm_open_0)
        (JR.send (JR.get-field f_specialAnimation this) jm_open_0))))
    (define/override (jm_close_0)
    (let ()
      (let/ec jreturn
        (super jm_close_0)
        (JR.send (JR.get-field f_specialAnimation this) jm_close_0))))
    (define/override (jm_initSpecialPaint_0)
    (let ()
      (let/ec jreturn
        (super jm_initSpecialPaint_0)
        (JR.set-field! f_enabled (GameNotificationEventHandler.jm_getInstance_0) #f)
        (JR.send this jm_setStartIntermissionPaintable_1 (NullInitUpdatePaintable.jm_getInstance_0)))))
    (define/override (jm_mediaInit_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "mediaInit")
        (AllBinaryMediaManager.jm_init_1 (GDGameSoundsFactory.jm_getInstance_0)))))
    (define/override (jm_updateTouch_0)
    (let ([_gameInfo JR.null])
      (let/ec jreturn
        (set! _gameInfo (JR.send (JR.get-field f_gameLayerManager this) jm_getGameInfo_0)))))
    (define/override (jm_initConfigurable_1 _abeClientInformation)
    (let ([_progressCanvas JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "initConfigurable" _e)))])
            (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (if (JR.send (ChangedGameFeatureListener.jm_getInstance_0) jm_isChanged_0)
                (begin
                (super jm_initConfigurable_1 _abeClientInformation)
                (AllBinaryVibration.jm_init_0)
                (super jm_initConfigurablePortion_1 (JR.get-field f_portion this))
                (JR.send (ChangedGameFeatureListener.jm_getInstance_0) jm_setChanged_1 #f)
                (when (not (JR.send this jm_isRunning_0))
                    (begin
                    (jreturn (void)))))
                (begin
                (JR.send _progressCanvas jm_addNormalPortion_2 4 "Skipping Configurable")))))))
    (define/override (jm_threadInit_0)
    (let ([_portion JR.null][_progressCanvas JR.null][_list JR.null][_features JR.null][_gameFeatureFactory JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "_init" _e)))])
            (set! _portion 60)
            (super jm_initApp_1 (JR.get-field f_abeClientInformation this))
            (when (not (JR.send this jm_isRunning_0))
                (begin
                (jreturn (void))))
            (when (not (JR.send this jm_isInitialized_0))
                (begin
                (when (not (JR.send this jm_isRunning_0))
                    (begin
                    (jreturn (void))))
                (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Main Processors")
                (JR.send this jm_setWait_1 (JR.get-field f_WAIT this))
                (JR.send this jm_loadState_0)
                (set! _list (BasicArrayListD.jnew_0))
                (set! _features (Features.jm_getInstance_0))
                (set! _gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
                (when (JR.send _features jm_isFeature_1 (JR.get-field f_ARTIFICIAL_INTELLEGENCE_PROCESSOR _gameFeatureFactory))
                    (begin
                    (JR.send _list jm_add_1 (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jnew_0))))
                (when (JR.send _features jm_isFeature_1 (JR.get-field f_GAME_INPUT_LAYER_PROCESSOR _gameFeatureFactory))
                    (begin
                    (JR.send _list jm_add_1 (OptimizedGameInputLayerProcessorForCollidableLayer.jnew_0))))
                (when (JR.send _features jm_isFeature_1 (JR.get-field f_TICKABLE_LAYER_PROCESSOR _gameFeatureFactory))
                    (begin
                    (JR.send _list jm_add_1 (OptimizedTickableLayerProcessor.jnew_0))))
                (JR.send (JR.get-field f_gameLayerManager this) jm_setLayerProcessorList_1 _list)
                (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Initializing Game")))
            (JR.send this jm_addPlayerGameInput_1 (JR.send (JR.get-field f_gdGameInputProcessor this) jm_getPlayerGameInput_0))
            (JR.send this jm_buildGame_1 #f)
            (JR.send (FullScreenUtil.jm_getInstance_0) jm_initOnRun_2 this (JR.send this jm_getCustomCommandListener_0))))))
    (define/override (jm_buildGame_1 _isProgress)
      (if (and (boolean? _isProgress)) (let () 
    (let ([_progressCanvas JR.null][_portion JR.null][_layerManager JR.null])
      (let/ec jreturn
        (JR.set-field! f_specialAnimation this (GD0SpecialAnimation.jm_getInstance_2 this (JR.get-field f_gameLayerManager this)))
        (JR.send this jm_setPlayingGameState_0)
        (JR.send this jm_loadResources_1 (JR.send (JR.send (JR.get-field f_gameLayerManager this) jm_getGameInfo_0) jm_getCurrentLevel_0))
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (set! _portion 30)
        (when (and _isProgress (JR.send this jm_isMainCanvas_0))
            (begin
            (JR.send _progressCanvas jm_start_0)
            (JR.send (JR.send this jm_getCustomCommandListener_0) jm_commandAction_2 (JR.get-field f_SET_DISPLAYABLE (MyCommandsFactory.jm_getInstance_0)) _progressCanvas)
            (set! _portion 4)))
        (JR.send (PrimaryPlayerQueueFactory.jm_getInstance_0) jm_clear_0)
        (JR.send (SecondaryPlayerQueueFactory.jm_getInstance_0) jm_clear_0)
        (when (not (JR.send this jm_isRunning_0))
            (begin
            (jreturn (void))))
        (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Building Game Level")
        (set! _layerManager (JR.send this jm_getLayerManager_0))
        (JR.send (GDGamePhase1LevelBuilder.jnew_1 _layerManager) jm_build_0)
        (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Set Background")
        (when (not (JR.send this jm_isRunning_0))
            (begin
            (jreturn (void))))
        (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Ending Custom Build")
        (when (not (eq? (JR.send (JR.send (JR.get-field f_gameLayerManager this) jm_getGameInfo_0) jm_getGameType_0) (JR.get-field f_BOT (GameTypeFactory.jm_getInstance_0))))
            (begin
            (void)))
        (super jm_buildGame_1 (JR.get-field f_portion this))
        (JR.send (JR.send this jm_getStartIntermissionInterface_0) jm_setEnabled_1 #t)
        (JR.send (JR.send this jm_getEndLevelIntermissionInterface_0) jm_setEnabled_1 #f)
        (JR.send this jm_setGameState_1 (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this)))))) (super jm_buildGame_1 _isProgress)))
    (define/override (jm_setGameState_1 _gameState)
    (let ([_intermissionFactory JR.null])
      (let/ec jreturn
        (super jm_setGameState_1 _gameState)
        (set! _intermissionFactory (IntermissionFactory.jm_getInstance_0))
        (if (eq? (JR.send this jm_getGameState_0) (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this)))
            (begin
            (JR.send this jm_setMainStateProcessor_1 (JR.send this jm_getProcessGameProcessor_0)))
            (if (or (or (eq? (JR.send this jm_getGameState_0) (JR.get-field f_WAIT_LEVEL_INTERMISSION_GAME_STATE _intermissionFactory)) (eq? (JR.send this jm_getGameState_0) (JR.get-field f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE _intermissionFactory))) (eq? (JR.send this jm_getGameState_0) (JR.get-field f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE _intermissionFactory)))
            (begin
            (void))
            (begin
            (JR.send this jm_setMainStateProcessor_1 (JR.send this jm_getProcessGameProcessor_0))))))))
    (define/public (jm_draw_1/jbody_GDGamePhase1Canvas _graphics)
    (let ()
      (let/ec jreturn
        (JR.send this jm_clear_1 _graphics)
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP_2 _graphics (JR.send (JR.get-field f_gameLayerManager this) jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_tileLayerPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_gameLayerManager this) jm_paint_3 _graphics 0 0)
        (JR.send (JR.get-field f_nonBotPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_gameSpecificPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_touchPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_screenCapture this) jm_saveFrame_0)
        (JR.send (JR.send this jm_getTouchPaintableP_0) jm_paint_1 _graphics))))
    (define/override (jm_processGame_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_playerTimeDelayHelper this) jm_isTimeTNT_0)
            (begin
            (when (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_soundGameFeature this))
                (begin
                (void)))))
        (super jm_processGame_0)
        (JR.send (JR.get-field f_gamePerformanceInitUpdatePaintable this) jm_update_0))))
    (define/override (jm_processPlayingGame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gdNodeStatsFactory this) jm_reset_0)
        (JR.send (JR.get-field f_musicManager this) jm_process_0)
        (JR.send (JR.get-field f_gdGameInputProcessor this) jm_process_2 (JR.get-field f_gameLayerManager this) (JR.get-field f_specialAnimation this))
        (super jm_processPlayingGame_0)
        (JR.send (JR.get-field f_specialAnimation this) jm_process_0)
        (JR.send (JR.get-field f_gdNodeStatsFactory this) jm_log_2 (JR.get-field f_stringBuilder this) this))))
    (define/override (jm_nextSong_3 _nextSongSound _leftVolume _rightVolume)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_musicManager this) jm_nextSong_3 _nextSongSound _leftVolume _rightVolume))))
    (define/override (jm_endGameThread_0)
    (let ()
      (let/ec jreturn
        (super jm_endGameThread_0)
        (JR.send (JR.get-field f_musicManager this) jm_stop_0))))
    (define/override (jm_addCommands_0)
    (let ([_gdGameCommandFactory JR.null][_gameCommandsFactory JR.null][_myCommandsFactory JR.null])
      (let/ec jreturn
        (set! _gdGameCommandFactory (GDGameCommandFactory.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        (set! _gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (set! _myCommandsFactory (MyCommandsFactory.jm_getInstance_0))
        (when (not (eq? (DebugFactory.jm_getInstance_0) (NoDebug.jm_getInstance_0)))
            (begin
            (JR.send this jm_addCommand_1 (JR.get-field f_START_TRACE _gameCommandsFactory))))
        (JR.send this jm_addCommand_1 (JR.get-field f_RESTART_COMMAND _gameCommandsFactory))
        (JR.send this jm_addCommand_1 (JR.get-field f_PAUSE_COMMAND _myCommandsFactory))
        (JR.send this jm_addCommand_1 (JR.get-field f_QUIT_COMMAND _gameCommandsFactory)))))
    (define/override (jm_handleRawKey_3 _keyCode _deviceId _repeated)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_addKeyInputListener_1 _playerGameInput)
    (let ()
      (let/ec jreturn
        (super jm_addKeyInputListener_1 _playerGameInput)
        (JR.send (JR.send (JR.get-field f_downKeyEventHandler this) jm_getInstanceForPlayer_1 (JR.send _playerGameInput jm_getPlayerInputId_0)) jm_addListenerSingleThreaded_1 _playerGameInput)
        (JR.send (JR.send (JR.get-field f_upKeyEventHandler this) jm_getInstanceForPlayer_1 (JR.send _playerGameInput jm_getPlayerInputId_0)) jm_addListenerSingleThreaded_1 _playerGameInput))))
    (define/override (jm_removeAllGameKeyInputListenersOnBuild_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_removeKeyInputListener_1 _playerGameInput)
    (let ()
      (let/ec jreturn
        (super jm_removeKeyInputListener_1 _playerGameInput)
        (JR.send (JR.get-field f_downKeyEventHandler this) jm_removeListener_1 _playerGameInput)
        (JR.send (JR.get-field f_upKeyEventHandler this) jm_removeListener_1 _playerGameInput))))
    (define/override (jm_setRunning_1 _running)
    (let ([_features JR.null][_currentDisplayableFactory JR.null])
      (let/ec jreturn
        (super jm_setRunning_1 _running)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_SET_RUNNING this) _e)))])
            (set! _features (Features.jm_getInstance_0))
            (when (and (or (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0))) (J2MEUtil.jm_isHTML_0)) (not _running))
                (begin
                (set! _currentDisplayableFactory (CurrentDisplayableFactory.jm_getInstance_0))
                (JR.send _currentDisplayableFactory jm_clearRunnable_0)
                (JR.send this jm_end_0)))))))
    (define/override (jm_end2_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_end_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_END (JR.get-field f_commonStrings this)) _e)))])
            (super jm_end_0)
            (JR.send (JR.get-field f_musicManager this) jm_stop_0)
            (JR.send this jm_cleanupManager_0)
            (JR.send (JR.get-field f_specialAnimation this) jm_reset_0)
            (JR.send (GDGameGlobals.jm_getInstance_0) jm_reset_0)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_END (JR.get-field f_commonStrings this)))))))))
(define (GDGamePhase1Canvas.jclassValue) GDGamePhase1Canvas%)
(JR.registerType "GDGamePhase1Canvas" GDGamePhase1Canvas%)

(JR.registerClass! GDGamePhase1Canvas% CombatGameCanvas% #f)

(define (GDGamePhase1Canvas.jinit_3 this _abeClientInformation _commandListener _allBinaryGameLayerManager)
  (CombatGameCanvas.jinit_5 this _commandListener _allBinaryGameLayerManager (NoHighScoresFactory.jm_getInstance_0) (GDGameStaticInitializerFactory.jnew_0) #f)
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_imageCache this (ImageCacheFactory.jm_getInstance_0))
    (set-field! f_GD_LAYOUT_COLOR this "GDLayout1Color")
    (set-field! f_WAIT this (JR.send (GameSpeed.jm_getInstance_0) jm_getDelay_0))
    (set-field! f_portion this 4)
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    (set-field! f_gdNodeStatsFactory this (GDNodeStatsFactory.jm_getInstance_0))
    (set-field! f_stringBuilder this (StringMaker.jnew_0))
    (set-field! f_specialAnimation this (SpecialAnimation.jm_getInstance_0))
    (set-field! f_tileLayerPaintable this (NullPaintable.jm_getInstance_0))
    (set-field! f_gdGameInputProcessor this (GDGameInputProcessor.jnew_0))
    (set-field! f_downKeyEventHandler this (DownKeyEventHandler.jm_getInstance_0))
    (set-field! f_upKeyEventHandler this (UpKeyEventHandler.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    
    
    (set-field! f_initGameProcessor this (InitGameProcessor.jnew_1 this))
    (set-field! f_gamePerformanceInitUpdatePaintable this (GamePerformanceInitUpdatePaintable.jnew_0))
    (set-field! f_gyroOrientationSensor this (GyroSensorFactory.jm_getInstance_0))
    (set-field! f_accelerometerOrientationSensor this (AccelerometerSensorFactory.jm_getInstance_0))
    (set-field! f_playerTimeDelayHelper this (TimeDelayHelper.jnew_1 2000))
    (set-field! f_primaryPlayerQueue_pGDGamePhase1Canvas this (PrimaryPlayerQueueFactory.jm_getInstance_0))
    (set-field! f_secondaryPlayerQueue_pGDGamePhase1Canvas this (SecondaryPlayerQueueFactory.jm_getInstance_0))
    (set-field! f_features this (Features.jm_getInstance_0))
    (set-field! f_soundGameFeature this (JR.get-field f_SOUND (GameFeatureFactory.jm_getInstance_0)))
    (let ([_backgroundBasicColor JR.null][_foregroundBasicColor JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_currentLayoutRequiredTotal (JR.get-field f_gdResources this) 0)
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.set-field! f_musicManager this (MusicManagerFactory.jm_createMusicManager_1 (JR.get-field f_soundList (GD0GameMusicFactory.jm_getInstance_0))))
        (JR.send this jm_cleanupGame_0)
        (JR.send (LayerManagerEventHandler.jm_getInstance_0) jm_addListener_1 (GroupLayerManagerListener.jm_getInstance_0))
        (set! _backgroundBasicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 99 99 99)))
        (set! _foregroundBasicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 (JR.i32 (- 255 (JR.get-field f_red _backgroundBasicColor))) (JR.i32 (- 255 (JR.get-field f_green _backgroundBasicColor))) (JR.i32 (- 255 (JR.get-field f_blue _backgroundBasicColor))))))
        (JR.send (JR.get-field f_gameLayerManager this) jm_setBackgroundBasicColor_1 _backgroundBasicColor)
        (JR.send (JR.get-field f_gameLayerManager this) jm_setForegroundBasicColor_1 _foregroundBasicColor))))
(define (GDGamePhase1Canvas.jnew_3 _abeClientInformation _commandListener _allBinaryGameLayerManager)
  (JR.clinitChain CombatGameCanvas%)
  (define this (new GDGamePhase1Canvas% [jclass "GDGamePhase1Canvas"]))
  (GDGamePhase1Canvas.jinit_3 this _abeClientInformation _commandListener _allBinaryGameLayerManager)
  this)



</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#lang racket/base
;;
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

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/combat/canvas/CombatGameCanvas.rkt")
(lazy-require ["../../../../org/allbinary/J2MEUtil.rkt" (J2MEUtil.jm_isHTML_0)])
(lazy-require ["../../../../org/allbinary/game/init/GDGameStaticInitializerFactory.rkt" (GDGameStaticInitializerFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/level/GDGameTitleLevelBuilder.rkt" (GDGameTitleLevelBuilder.jnew_1)])
(lazy-require ["../../../../org/allbinary/input/accelerometer/AccelerometerSensorFactory.rkt" (AccelerometerSensorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/gyro/GyroSensorFactory.rkt" (GyroSensorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/GDGameSoundsFactory.rkt" (GDGameSoundsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.rkt" (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jnew_0)])
(lazy-require ["../../../../org/allbinary/animation/special/SpecialAnimation.rkt" (SpecialAnimation.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/GameTypeFactory.rkt" (GameTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/IntermissionFactory.rkt" (IntermissionFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/debug/DebugFactory.rkt" (DebugFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/debug/NoDebug.rkt" (NoDebug.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/GDGameCommandFactory.rkt" (GDGameCommandFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/GameSpeed.rkt" (GameSpeed.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener.rkt" (ChangedGameFeatureListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/commands/GameCommandsFactory.rkt" (GameCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/BaseMenuBehavior.rkt" (BaseMenuBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.rkt" (GamePerformanceInitUpdatePaintable.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/input/event/DownKeyEventHandler.rkt" (DownKeyEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/event/UpKeyEventHandler.rkt" (UpKeyEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.rkt" (OptimizedGameInputLayerProcessorForCollidableLayer.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener.rkt" (GroupLayerManagerListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/layout/GDNodeStatsFactory.rkt" (GDNodeStatsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/gd/resource/GDResources.rkt" (GDResources.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/score/NoHighScoresFactory.rkt" (NoHighScoresFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/tick/OptimizedTickableLayerProcessor.rkt" (OptimizedTickableLayerProcessor.jnew_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/SmallBasicColorCacheFactory.rkt" (SmallBasicColorCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorUtil.rkt" (BasicColorUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory.rkt" (MyCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/music/MusicManagerFactory.rkt" (MusicManagerFactory.jm_createMusicManager_1)])
(lazy-require ["../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler.rkt" (GameNotificationEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/CurrentDisplayableFactory.rkt" (CurrentDisplayableFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory.rkt" (OpenGLFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable.rkt" (NullInitUpdatePaintable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/paint/Paintable.rkt" (Paintable.jnew_0 Paintable.jclassValue Paintable.jinit_0)])
(lazy-require ["../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/layer/event/LayerManagerEventHandler.rkt" (LayerManagerEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/AllBinaryVibration.rkt" (AllBinaryVibration.jm_init_0)])
(lazy-require ["../../../../org/allbinary/media/audio/AllBinaryMediaManager.rkt" (AllBinaryMediaManager.jm_init_1)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/GameProcessor.rkt" (GameProcessor.jnew_1)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/InitGameProcessor.rkt" (InitGameProcessor.jnew_1)])
(lazy-require ["../../../../org/allbinary/media/audio/GD1GameMusicFactory.rkt" (GD1GameMusicFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory.rkt" (PrimaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory.rkt" (SecondaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./GDGameInputProcessor.rkt" (GDGameInputProcessor.jnew_0)])
(lazy-require ["./GD1SpecialAnimation.rkt" (GD1SpecialAnimation.jm_getInstance_0 GD1SpecialAnimation.jm_getInstance_2)])
(lazy-require ["./GDGameGlobals.rkt" (GDGameGlobals.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/combat/canvas/CombatGameCanvas.rkt"))

(define GDGameTitleCanvas%
  (class (let ([jvs CombatGameCanvas%]) (if (method-in-interface? 'jm_draw_1 (class-&gt;interface jvs)) (class jvs (super-new) (define/override (jm_draw_1 jp1) (send this jm_draw_1/jbody_GDGameTitleCanvas jp1)) (define/public (jvsuper_GDGameTitleCanvas_jm_draw_1 jp1) (super jm_draw_1 jp1))) (class jvs (super-new) (define/public (jm_draw_1 jp1) (send this jm_draw_1/jbody_GDGameTitleCanvas jp1)) (define/public (jvsuper_GDGameTitleCanvas_jm_draw_1 jp1) (void)))))
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameTitleCanvas")
    (inherit/super jm_initConfigurablePortion_1 jm_initApp_1)
    (field [f_basicColorUtil JR.null])
    (field [f_smallBasicColorCacheFactory JR.null])
    (field [f_imageCache JR.null])
    (field [f_GD_LAYOUT_COLOR JR.null])
    (field [f_WAIT 0])
    (field [f_portion 0])
    (field [f_gdResources JR.null])
    (field [f_gdNodeStatsFactory JR.null])
    (field [f_stringBuilder JR.null])
    (field [f_specialAnimation JR.null])
    (field [f_tileLayerPaintable JR.null])
    (field [f_gdGameInputProcessor JR.null])
    (field [f_downKeyEventHandler JR.null])
    (field [f_upKeyEventHandler JR.null])
    (field [f_smallIntegerSingletonFactory JR.null])
    (field [f_musicManager JR.null])
    (field [f_abeClientInformation JR.null])
    (field [f_initGameProcessor JR.null])
    (field [f_gamePerformanceInitUpdatePaintable JR.null])
    (field [f_gyroOrientationSensor JR.null])
    (field [f_accelerometerOrientationSensor JR.null])
    (field [f_playerTimeDelayHelper JR.null])
    (field [f_primaryPlayerQueue_pGDGameTitleCanvas JR.null])
    (field [f_secondaryPlayerQueue_pGDGameTitleCanvas JR.null])
    (field [f_features JR.null])
    (field [f_soundGameFeature JR.null])
    (define/override (jm_getInGameMenuBehavior_0)
    (let ()
      (let/ec jreturn
        (jreturn (BaseMenuBehavior.jm_getInstance_0)))))
    (define/override (jm_setProcessGameProcessorInit_0)
    (let ()
      (let/ec jreturn
        (if (JR.send (ProgressCanvasFactory.jm_getInstance_0) jm_isInGame_0)
            (begin
            (JR.send this jm_setProcessGameProcessor_1 (GameProcessor.jnew_1 this))
            (when (eq? (JR.send this jm_getMainStateProcessor_0) (JR.get-field f_initGameProcessor this))
                (begin
                (when (eq? (JR.send this jm_getGameState_0) (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this)))
                    (begin
                    (JR.send this jm_setMainStateProcessor_1 (JR.send this jm_getProcessGameProcessor_0)))))))
            (begin
            (JR.send this jm_setProcessGameProcessor_1 (JR.get-field f_initGameProcessor this)))))))
    (define/public (jm_setPlayingGameState_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setWait_1 (JR.get-field f_WAIT this))
        (JR.send this jm_setGameSpecificPaintableP_1 (let* (
      [_specialAnimation (GD1SpecialAnimation.jm_getInstance_0)]
      [janon_m1 (lambda (janonSelf _graphics)
    (let ()
      (let/ec jreturn
                (send _specialAnimation jm_paintXY_3 _graphics 0 0))))]
      [janon_m2 (lambda (janonSelf _graphics)
    (let ()
      (let/ec jreturn
                (send _specialAnimation jm_paintThreedXYZ_4 _graphics 0 0 0))))]
      [janon (new (class (Paintable.jclassValue) (super-new)
        (define/override (jm_paint_1 _graphics) (janon_m1 janonThis _graphics))
        (define/override (jm_paintThreed_1 _graphics) (janon_m2 janonThis _graphics))) [jclass "Paintable"])])
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    (JR.clinitChain (Paintable.jclassValue))
    (Paintable.jinit_0 janon)
    janon)))))
    (define/override (jm_open_0)
    (let ()
      (let/ec jreturn
        (super jm_open_0)
        (JR.send (JR.get-field f_specialAnimation this) jm_open_0))))
    (define/override (jm_close_0)
    (let ()
      (let/ec jreturn
        (super jm_close_0)
        (JR.send (JR.get-field f_specialAnimation this) jm_close_0))))
    (define/override (jm_initSpecialPaint_0)
    (let ()
      (let/ec jreturn
        (super jm_initSpecialPaint_0)
        (JR.set-field! f_enabled (GameNotificationEventHandler.jm_getInstance_0) #f)
        (JR.send this jm_setStartIntermissionPaintable_1 (NullInitUpdatePaintable.jm_getInstance_0)))))
    (define/override (jm_mediaInit_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "mediaInit")
        (AllBinaryMediaManager.jm_init_1 (GDGameSoundsFactory.jm_getInstance_0)))))
    (define/override (jm_updateTouch_0)
    (let ([_gameInfo JR.null])
      (let/ec jreturn
        (set! _gameInfo (JR.send (JR.get-field f_gameLayerManager this) jm_getGameInfo_0)))))
    (define/override (jm_initConfigurable_1 _abeClientInformation)
    (let ([_progressCanvas JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "initConfigurable" _e)))])
            (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (if (JR.send (ChangedGameFeatureListener.jm_getInstance_0) jm_isChanged_0)
                (begin
                (super jm_initConfigurable_1 _abeClientInformation)
                (AllBinaryVibration.jm_init_0)
                (super jm_initConfigurablePortion_1 (JR.get-field f_portion this))
                (JR.send (ChangedGameFeatureListener.jm_getInstance_0) jm_setChanged_1 #f)
                (when (not (JR.send this jm_isRunning_0))
                    (begin
                    (jreturn (void)))))
                (begin
                (JR.send _progressCanvas jm_addNormalPortion_2 4 "Skipping Configurable")))))))
    (define/override (jm_threadInit_0)
    (let ([_portion JR.null][_progressCanvas JR.null][_list JR.null][_features JR.null][_gameFeatureFactory JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "_init" _e)))])
            (set! _portion 60)
            (super jm_initApp_1 (JR.get-field f_abeClientInformation this))
            (when (not (JR.send this jm_isRunning_0))
                (begin
                (jreturn (void))))
            (when (not (JR.send this jm_isInitialized_0))
                (begin
                (when (not (JR.send this jm_isRunning_0))
                    (begin
                    (jreturn (void))))
                (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Main Processors")
                (JR.send this jm_setWait_1 (JR.get-field f_WAIT this))
                (JR.send this jm_loadState_0)
                (set! _list (BasicArrayListD.jnew_0))
                (set! _features (Features.jm_getInstance_0))
                (set! _gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
                (when (JR.send _features jm_isFeature_1 (JR.get-field f_ARTIFICIAL_INTELLEGENCE_PROCESSOR _gameFeatureFactory))
                    (begin
                    (JR.send _list jm_add_1 (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jnew_0))))
                (when (JR.send _features jm_isFeature_1 (JR.get-field f_GAME_INPUT_LAYER_PROCESSOR _gameFeatureFactory))
                    (begin
                    (JR.send _list jm_add_1 (OptimizedGameInputLayerProcessorForCollidableLayer.jnew_0))))
                (when (JR.send _features jm_isFeature_1 (JR.get-field f_TICKABLE_LAYER_PROCESSOR _gameFeatureFactory))
                    (begin
                    (JR.send _list jm_add_1 (OptimizedTickableLayerProcessor.jnew_0))))
                (JR.send (JR.get-field f_gameLayerManager this) jm_setLayerProcessorList_1 _list)
                (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Initializing Game")))
            (JR.send this jm_addPlayerGameInput_1 (JR.send (JR.get-field f_gdGameInputProcessor this) jm_getPlayerGameInput_0))
            (JR.send this jm_buildGame_1 #f)))))
    (define/override (jm_buildGame_1 _isProgress)
      (if (and (boolean? _isProgress)) (let () 
    (let ([_progressCanvas JR.null][_portion JR.null][_layerManager JR.null])
      (let/ec jreturn
        (JR.set-field! f_specialAnimation this (GD1SpecialAnimation.jm_getInstance_2 this (JR.get-field f_gameLayerManager this)))
        (JR.send this jm_setPlayingGameState_0)
        (JR.send this jm_loadResources_1 (JR.send (JR.send (JR.get-field f_gameLayerManager this) jm_getGameInfo_0) jm_getCurrentLevel_0))
        (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (set! _portion 30)
        (when (and _isProgress (JR.send this jm_isMainCanvas_0))
            (begin
            (JR.send _progressCanvas jm_start_0)
            (JR.send (JR.send this jm_getCustomCommandListener_0) jm_commandAction_2 (JR.get-field f_SET_DISPLAYABLE (MyCommandsFactory.jm_getInstance_0)) _progressCanvas)
            (set! _portion 4)))
        (JR.send (PrimaryPlayerQueueFactory.jm_getInstance_0) jm_clear_0)
        (JR.send (SecondaryPlayerQueueFactory.jm_getInstance_0) jm_clear_0)
        (when (not (JR.send this jm_isRunning_0))
            (begin
            (jreturn (void))))
        (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Building Game Level")
        (set! _layerManager (JR.send this jm_getLayerManager_0))
        (JR.send (GDGameTitleLevelBuilder.jnew_1 _layerManager) jm_build_0)
        (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Set Background")
        (when (not (JR.send this jm_isRunning_0))
            (begin
            (jreturn (void))))
        (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Ending Custom Build")
        (when (not (eq? (JR.send (JR.send (JR.get-field f_gameLayerManager this) jm_getGameInfo_0) jm_getGameType_0) (JR.get-field f_BOT (GameTypeFactory.jm_getInstance_0))))
            (begin
            (void)))
        (super jm_buildGame_1 (JR.get-field f_portion this))
        (JR.send (JR.send this jm_getStartIntermissionInterface_0) jm_setEnabled_1 #t)
        (JR.send (JR.send this jm_getEndLevelIntermissionInterface_0) jm_setEnabled_1 #f)
        (JR.send this jm_setGameState_1 (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this)))))) (super jm_buildGame_1 _isProgress)))
    (define/override (jm_setGameState_1 _gameState)
    (let ([_intermissionFactory JR.null])
      (let/ec jreturn
        (super jm_setGameState_1 _gameState)
        (set! _intermissionFactory (IntermissionFactory.jm_getInstance_0))
        (if (eq? (JR.send this jm_getGameState_0) (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this)))
            (begin
            (JR.send this jm_setMainStateProcessor_1 (JR.send this jm_getProcessGameProcessor_0)))
            (if (or (or (eq? (JR.send this jm_getGameState_0) (JR.get-field f_WAIT_LEVEL_INTERMISSION_GAME_STATE _intermissionFactory)) (eq? (JR.send this jm_getGameState_0) (JR.get-field f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE _intermissionFactory))) (eq? (JR.send this jm_getGameState_0) (JR.get-field f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE _intermissionFactory)))
            (begin
            (void))
            (begin
            (JR.send this jm_setMainStateProcessor_1 (JR.send this jm_getProcessGameProcessor_0))))))))
    (define/public (jm_draw_1/jbody_GDGameTitleCanvas _graphics)
    (let ()
      (let/ec jreturn
        (JR.send this jm_clear_1 _graphics)
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP_2 _graphics (JR.send (JR.get-field f_gameLayerManager this) jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_tileLayerPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_gameLayerManager this) jm_paint_3 _graphics 0 0)
        (JR.send (JR.get-field f_nonBotPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_gameSpecificPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_touchPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_screenCapture this) jm_saveFrame_0)
        (JR.send (JR.send this jm_getTouchPaintableP_0) jm_paint_1 _graphics))))
    (define/override (jm_processGame_0)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_playerTimeDelayHelper this) jm_isTimeTNT_0)
            (begin
            (when (JR.send (JR.get-field f_features this) jm_isFeature_1 (JR.get-field f_soundGameFeature this))
                (begin
                (void)))))
        (super jm_processGame_0)
        (JR.send (JR.get-field f_gamePerformanceInitUpdatePaintable this) jm_update_0))))
    (define/override (jm_processPlayingGame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gdNodeStatsFactory this) jm_reset_0)
        (JR.send (JR.get-field f_musicManager this) jm_process_0)
        (JR.send (JR.get-field f_gdGameInputProcessor this) jm_process_2 (JR.get-field f_gameLayerManager this) (JR.get-field f_specialAnimation this))
        (super jm_processPlayingGame_0)
        (JR.send (JR.get-field f_specialAnimation this) jm_process_0)
        (JR.send (JR.get-field f_gdNodeStatsFactory this) jm_log_2 (JR.get-field f_stringBuilder this) this))))
    (define/override (jm_nextSong_3 _nextSongSound _leftVolume _rightVolume)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_musicManager this) jm_nextSong_3 _nextSongSound _leftVolume _rightVolume))))
    (define/override (jm_endGameThread_0)
    (let ()
      (let/ec jreturn
        (super jm_endGameThread_0)
        (JR.send (JR.get-field f_musicManager this) jm_stop_0))))
    (define/override (jm_addCommands_0)
    (let ([_gdGameCommandFactory JR.null][_gameCommandsFactory JR.null][_myCommandsFactory JR.null])
      (let/ec jreturn
        (set! _gdGameCommandFactory (GDGameCommandFactory.jm_getInstance_0))
        (set! _gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (set! _myCommandsFactory (MyCommandsFactory.jm_getInstance_0))
        (when (not (eq? (DebugFactory.jm_getInstance_0) (NoDebug.jm_getInstance_0)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            (begin
            (JR.send this jm_addCommand_1 (JR.get-field f_START_TRACE _gameCommandsFactory))))
        (JR.send this jm_addCommand_1 (JR.get-field f_RESTART_COMMAND _gameCommandsFactory))
        (JR.send this jm_addCommand_1 (JR.get-field f_PAUSE_COMMAND _myCommandsFactory))
        (JR.send this jm_addCommand_1 (JR.get-field f_QUIT_COMMAND _gameCommandsFactory)))))
    (define/override (jm_handleRawKey_3 _keyCode _deviceId _repeated)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_addKeyInputListener_1 _playerGameInput)
    (let ()
      (let/ec jreturn
        (super jm_addKeyInputListener_1 _playerGameInput)
        (JR.send (JR.send (JR.get-field f_downKeyEventHandler this) jm_getInstanceForPlayer_1 (JR.send _playerGameInput jm_getPlayerInputId_0)) jm_addListenerSingleThreaded_1 _playerGameInput)
        (JR.send (JR.send (JR.get-field f_upKeyEventHandler this) jm_getInstanceForPlayer_1 (JR.send _playerGameInput jm_getPlayerInputId_0)) jm_addListenerSingleThreaded_1 _playerGameInput))))
    (define/override (jm_removeKeyInputListener_1 _playerGameInput)
    (let ()
      (let/ec jreturn
        (super jm_removeKeyInputListener_1 _playerGameInput)
        (JR.send (JR.get-field f_downKeyEventHandler this) jm_removeListener_1 _playerGameInput)
        (JR.send (JR.get-field f_upKeyEventHandler this) jm_removeListener_1 _playerGameInput))))
    (define/override (jm_setRunning_1 _running)
    (let ([_features JR.null][_currentDisplayableFactory JR.null])
      (let/ec jreturn
        (super jm_setRunning_1 _running)
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_SET_RUNNING this) _e)))])
            (set! _features (Features.jm_getInstance_0))
            (when (and (or (JR.send _features jm_isDefault_1 (JR.get-field f_OPENGL (OpenGLFeatureFactory.jm_getInstance_0))) (J2MEUtil.jm_isHTML_0)) (not _running))
                (begin
                (set! _currentDisplayableFactory (CurrentDisplayableFactory.jm_getInstance_0))
                (JR.send _currentDisplayableFactory jm_clearRunnable_0)
                (JR.send this jm_end_0)))))))
    (define/override (jm_end2_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_end_0)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_END (JR.get-field f_commonStrings this)) _e)))])
            (super jm_end_0)
            (JR.send (JR.get-field f_musicManager this) jm_stop_0)
            (JR.send this jm_cleanupManager_0)
            (JR.send (JR.get-field f_specialAnimation this) jm_reset_0)
            (JR.send (GDGameGlobals.jm_getInstance_0) jm_reset_0)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_END (JR.get-field f_commonStrings this)) this (JR.get-field f_END (JR.get-field f_commonStrings this)))))))))
(define (GDGameTitleCanvas.jclassValue) GDGameTitleCanvas%)
(JR.registerType "GDGameTitleCanvas" GDGameTitleCanvas%)

(JR.registerClass! GDGameTitleCanvas% CombatGameCanvas% #f)

(define (GDGameTitleCanvas.jinit_3 this _abeClientInformation _commandListener _allBinaryGameLayerManager)
  (CombatGameCanvas.jinit_5 this _commandListener _allBinaryGameLayerManager (NoHighScoresFactory.jm_getInstance_0) (GDGameStaticInitializerFactory.jnew_0) #f)
    (set-field! f_basicColorUtil this (BasicColorUtil.jm_getInstance_0))
    (set-field! f_smallBasicColorCacheFactory this (SmallBasicColorCacheFactory.jm_getInstance_0))
    (set-field! f_imageCache this (ImageCacheFactory.jm_getInstance_0))
    (set-field! f_GD_LAYOUT_COLOR this "GDLayout2Color")
    (set-field! f_WAIT this (JR.send (GameSpeed.jm_getInstance_0) jm_getDelay_0))
    (set-field! f_portion this 4)
    (set-field! f_gdResources this (GDResources.jm_getInstance_0))
    (set-field! f_gdNodeStatsFactory this (GDNodeStatsFactory.jm_getInstance_0))
    (set-field! f_stringBuilder this (StringMaker.jnew_0))
    (set-field! f_specialAnimation this (SpecialAnimation.jm_getInstance_0))
    (set-field! f_tileLayerPaintable this (NullPaintable.jm_getInstance_0))
    (set-field! f_gdGameInputProcessor this (GDGameInputProcessor.jnew_0))
    (set-field! f_downKeyEventHandler this (DownKeyEventHandler.jm_getInstance_0))
    (set-field! f_upKeyEventHandler this (UpKeyEventHandler.jm_getInstance_0))
    (set-field! f_smallIntegerSingletonFactory this (SmallIntegerSingletonFactory.jm_getInstance_0))
    
    
    (set-field! f_initGameProcessor this (InitGameProcessor.jnew_1 this))
    (set-field! f_gamePerformanceInitUpdatePaintable this (GamePerformanceInitUpdatePaintable.jnew_0))
    (set-field! f_gyroOrientationSensor this (GyroSensorFactory.jm_getInstance_0))
    (set-field! f_accelerometerOrientationSensor this (AccelerometerSensorFactory.jm_getInstance_0))
    (set-field! f_playerTimeDelayHelper this (TimeDelayHelper.jnew_1 2000))
    (set-field! f_primaryPlayerQueue_pGDGameTitleCanvas this (PrimaryPlayerQueueFactory.jm_getInstance_0))
    (set-field! f_secondaryPlayerQueue_pGDGameTitleCanvas this (SecondaryPlayerQueueFactory.jm_getInstance_0))
    (set-field! f_features this (Features.jm_getInstance_0))
    (set-field! f_soundGameFeature this (JR.get-field f_SOUND (GameFeatureFactory.jm_getInstance_0)))
    (let ([_resourceStringArray JR.null][_backgroundBasicColor JR.null][_foregroundBasicColor JR.null])
      (let/ec jreturn
        (void)
        (JR.send (JR.get-field f_imageCache this) jm_initProgress_0)
        (set! _resourceStringArray (JR.get-field f_resourceStringArray (JR.get-field f_gdResources this)))
        (JR.set-field! f_currentLayoutRequiredTotal (JR.get-field f_gdResources this) (JR.length _resourceStringArray))
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.set-field! f_musicManager this (MusicManagerFactory.jm_createMusicManager_1 (JR.get-field f_soundList (GD1GameMusicFactory.jm_getInstance_0))))
        (JR.send this jm_cleanupGame_0)
        (JR.send (LayerManagerEventHandler.jm_getInstance_0) jm_addListener_1 (GroupLayerManagerListener.jm_getInstance_0))
        (set! _backgroundBasicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 209 209 209)))
        (set! _foregroundBasicColor (JR.send (JR.get-field f_smallBasicColorCacheFactory this) jm_getAndOrCreate_1 (JR.send (JR.get-field f_basicColorUtil this) jm_getARGB_4 255 (JR.i32 (- 255 (JR.get-field f_red _backgroundBasicColor))) (JR.i32 (- 255 (JR.get-field f_green _backgroundBasicColor))) (JR.i32 (- 255 (JR.get-field f_blue _backgroundBasicColor))))))
        (JR.send (JR.get-field f_gameLayerManager this) jm_setBackgroundBasicColor_1 _backgroundBasicColor)
        (JR.send (JR.get-field f_gameLayerManager this) jm_setForegroundBasicColor_1 _foregroundBasicColor))))
(define (GDGameTitleCanvas.jnew_3 _abeClientInformation _commandListener _allBinaryGameLayerManager)
  (JR.clinitChain CombatGameCanvas%)
  (define this (new GDGameTitleCanvas% [jclass "GDGameTitleCanvas"]))
  (GDGameTitleCanvas.jinit_3 this _abeClientInformation _commandListener _allBinaryGameLayerManager)
  this)



</xsl:text>
</xsl:template>
</xsl:stylesheet>
