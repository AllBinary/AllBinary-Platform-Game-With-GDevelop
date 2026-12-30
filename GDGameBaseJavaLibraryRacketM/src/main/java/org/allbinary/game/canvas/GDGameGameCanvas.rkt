#lang racket/base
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

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.rkt"
  "../../../../org/allbinary/game/displayable/canvas/StartIntermissionPaintable.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getDefaultFont_0)])
(lazy-require ["../../../../org/allbinary/game/init/GDGameStaticInitializerFactory.rkt" (GDGameStaticInitializerFactory.jnew_0)])
(lazy-require ["../../../../org/allbinary/input/accelerometer/AccelerometerSensorFactory.rkt" (AccelerometerSensorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/gyro/GyroSensorFactory.rkt" (GyroSensorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/GDGameSoundsFactory.rkt" (GDGameSoundsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.rkt" (OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/GameTypeFactory.rkt" (GameTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/IntermissionFactory.rkt" (IntermissionFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.rkt" (OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/GameSpeed.rkt" (GameSpeed.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener.rkt" (ChangedGameFeatureListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/Features.rkt" (Features.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/GameFeatureFactory.rkt" (GameFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/configuration/feature/TouchFeatureFactory.rkt" (TouchFeatureFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.rkt" (GamePerformanceInitUpdatePaintable.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.rkt" (OptimizedGameInputLayerProcessorForCollidableLayer.jnew_0)])
(lazy-require ["../../../../org/allbinary/game/layer/PlayerGameInputGameLayer.rkt" (PlayerGameInputGameLayer.jnew_1)])
(lazy-require ["../../../../org/allbinary/game/layer/identification/GroupLayerManagerListener.rkt" (GroupLayerManagerListener.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/score/BasicHighScoresFactory.rkt" (BasicHighScoresFactory.jnew_2)])
(lazy-require ["../../../../org/allbinary/game/tick/OptimizedTickableLayerProcessor.rkt" (OptimizedTickableLayerProcessor.jnew_0)])
(lazy-require ["../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.rkt" (ProgressCanvasFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.rkt" (GameTickDisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory.rkt" (MyCommandsFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder.rkt" (GDGameNeededTouchButtonsBuilder.jm_getInstance_1)])
(lazy-require ["../../../../org/allbinary/input/motion/button/GDGameTouchButtonsBuilder.rkt" (GDGameTouchButtonsBuilder.jm_getInstance_1)])
(lazy-require ["../../../../org/allbinary/media/AllBinaryVibration.rkt" (AllBinaryVibration.jm_init_0)])
(lazy-require ["../../../../org/allbinary/media/audio/AllBinaryMediaManager.rkt" (AllBinaryMediaManager.jm_init_1)])
(lazy-require ["../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory.rkt" (PrimaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory.rkt" (SecondaryPlayerQueueFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/time/TimeDelayHelper.rkt" (TimeDelayHelper.jnew_1)])
(lazy-require ["./GDGameSoftwareInfo.rkt" (GDGameSoftwareInfo.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.rkt"))

(define GDGameGameCanvas%
  (class (let ([jvs AllBinaryGameCanvas%]) (if (method-in-interface? 'jm_draw_1 (class->interface jvs)) (class jvs (super-new) (define/override (jm_draw_1 jp1) (send this jm_draw_1/jbody_GDGameGameCanvas jp1)) (define/public (jvsuper_GDGameGameCanvas_jm_draw_1 jp1) (super jm_draw_1 jp1))) (class jvs (super-new) (define/public (jm_draw_1 jp1) (send this jm_draw_1/jbody_GDGameGameCanvas jp1)) (define/public (jvsuper_GDGameGameCanvas_jm_draw_1 jp1) (void)))))
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameGameCanvas")
    (inherit/super jm_initApp_1 jm_buildGame_1)
    (field [f_WAIT 0])
    (field [f_portion 0])
    (field [f_abeClientInformation JR.null])
    (field [f_gamePerformanceInitUpdatePaintable JR.null])
    (field [f_gyroOrientationSensor JR.null])
    (field [f_accelerometerOrientationSensor JR.null])
    (field [f_playerTimeDelayHelper JR.null])
    (field [f_primaryPlayerQueue_pGDGameGameCanvas JR.null])
    (field [f_secondaryPlayerQueue_pGDGameGameCanvas JR.null])
    (field [f_features JR.null])
    (field [f_soundGameFeature JR.null])
    (define/override (jm_initSpecialPaint_0)
    (let ()
      (let/ec jreturn
        (super jm_initSpecialPaint_0)
        (void)
        (JR.send this jm_setStartIntermissionPaintable_1 (GDGameGameCanvas_GDStartIntermissionPaintable.jnew_1 this this)))))
    (define/override (jm_mediaInit_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "mediaInit")
        (AllBinaryMediaManager.jm_init_1 (GDGameSoundsFactory.jm_getInstance_0)))))
    (define/override (jm_updateTouch_0)
    (let ([_gameInfo JR.null][_nextTouchInputFactory JR.null])
      (let/ec jreturn
        (set! _gameInfo (JR.send (JR.get-field f_gameLayerManager this) jm_getGameInfo_0))
        (when (not (eq? (JR.send _gameInfo jm_getGameType_0) (JR.get-field f_BOT (GameTypeFactory.jm_getInstance_0))))
            (begin
            (set! _nextTouchInputFactory (GDGameTouchButtonsBuilder.jm_getInstance_1 (JR.send this jm_getSensorGameUpdateProcessor_0)))
            (when (JR.send (Features.jm_getInstance_0) jm_isFeature_1 (JR.get-field f_AUTO_HIDE_SHOW_SCREEN_BUTTONS (TouchFeatureFactory.jm_getInstance_0)))
                (begin
                (when (>= (JR.i32 (- (JR.send _gameInfo jm_getCurrentLevel_0) (JR.send this jm_getStartLevel_0))) 1)
                    (begin
                    (set! _nextTouchInputFactory (GDGameNeededTouchButtonsBuilder.jm_getInstance_1 (JR.send this jm_getSensorGameUpdateProcessor_0)))))))
            (JR.send this jm_updateCurrentTouchInputFactory_1 _nextTouchInputFactory))))))
    (define/override (jm_initConfigurable_1 _abeClientInformation)
    (let ([_progressCanvas JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "initConfigurable" _e)))])
            (set! _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (if (JR.send (ChangedGameFeatureListener.jm_getInstance_0) jm_isChanged_0)
                (begin
                (super jm_initConfigurable_1 _abeClientInformation)
                (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Group Manager")
                (JR.send (GroupLayerManagerListener.jm_getInstance_0) jm_init_1 3)
                (AllBinaryVibration.jm_init_0)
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
                (when (JR.send _features jm_isFeature_1 (JR.get-field f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR _gameFeatureFactory))
                    (begin
                    (JR.send _list jm_add_1 (OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jnew_0))))
                (when (JR.send _features jm_isFeature_1 (JR.get-field f_TICKABLE_LAYER_PROCESSOR _gameFeatureFactory))
                    (begin
                    (JR.send _list jm_add_1 (OptimizedTickableLayerProcessor.jnew_0))))
                (JR.send (JR.get-field f_gameLayerManager this) jm_setLayerProcessorList_1 _list)
                (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Initializing Game")))
            (JR.send this jm_buildGameInit_1 #f)))))
    (define/override (jm_buildGameInit_1 _isProgress)
    (let ([_progressCanvas JR.null][_portion JR.null])
      (let/ec jreturn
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
        (JR.send (JR.get-field f_gameLayerManager this) jm_cleanup_0)
        (when (not (JR.send this jm_isRunning_0))
            (begin
            (jreturn (void))))
        (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Building Game Level")
        (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Set Background")
        (when (not (JR.send this jm_isRunning_0))
            (begin
            (jreturn (void))))
        (JR.send (JR.get-field f_gameLayerManager this) jm_append_1 (PlayerGameInputGameLayer.jnew_1 0))
        (JR.send _progressCanvas jm_addNormalPortion_2 (JR.get-field f_portion this) "Ending Custom Build")
        (when (not (eq? (JR.send (JR.send (JR.get-field f_gameLayerManager this) jm_getGameInfo_0) jm_getGameType_0) (JR.get-field f_BOT (GameTypeFactory.jm_getInstance_0))))
            (begin
            (void)))
        (super jm_buildGame_1 (JR.get-field f_portion this))
        (JR.send (JR.send this jm_getStartIntermissionInterface_0) jm_setEnabled_1 #t)
        (JR.send (JR.send this jm_getEndLevelIntermissionInterface_0) jm_setEnabled_1 #f)
        (JR.send this jm_setGameState_1 (JR.get-field f_PLAYING_GAME_STATE (JR.get-field f_gameStateFactory this))))))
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
    (define/public (jm_draw_1/jbody_GDGameGameCanvas _graphics)
    (let ([_halfHeight JR.null])
      (let/ec jreturn
        (JR.send this jm_clear_1 _graphics)
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP_2 _graphics (JR.send (JR.get-field f_gameLayerManager this) jm_getForegroundBasicColor_0))
        (JR.send (JR.get-field f_gameLayerManager this) jm_paint_3 _graphics 0 0)
        (JR.send (JR.get-field f_nonBotPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_gameSpecificPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_gamePerformanceInitUpdatePaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_touchPaintable this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_screenCapture this) jm_saveFrame_0)
        (set! _halfHeight (JR.send (GameTickDisplayInfoSingleton.jm_getInstance_0) jm_getLastHalfHeight_0))
        (JR.send _graphics jm_drawString_4 (JR.send (JR.get-field f_gyroOrientationSensor this) jm_toString_0) 0 (JR.i32 (+ (JR.i32 (+ _halfHeight 30)) 60)) 0)
        (JR.send _graphics jm_drawString_4 (JR.send (JR.get-field f_accelerometerOrientationSensor this) jm_toString_0) 0 (JR.i32 (+ (JR.i32 (+ _halfHeight 30)) 75)) 0)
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
        (JR.send (JR.get-field f_gamePerformanceInitUpdatePaintable this) jm_update_0))))))
(define (GDGameGameCanvas.jclassValue) GDGameGameCanvas%)
(JR.registerType "GDGameGameCanvas" GDGameGameCanvas%)

(JR.registerClass! GDGameGameCanvas% AllBinaryGameCanvas% #f)

(define (GDGameGameCanvas.jinit_3 this _abeClientInformation _commandListener _allBinaryGameLayerManager)
  (AllBinaryGameCanvas.jinit_5 this _commandListener _allBinaryGameLayerManager (BasicHighScoresFactory.jnew_2 _abeClientInformation (GDGameSoftwareInfo.jm_getInstance_0)) (GDGameStaticInitializerFactory.jnew_0) #f)
    (set-field! f_WAIT this (JR.send (GameSpeed.jm_getInstance_0) jm_getDelay_0))
    (set-field! f_portion this 4)
    
    (set-field! f_gamePerformanceInitUpdatePaintable this (GamePerformanceInitUpdatePaintable.jnew_0))
    (set-field! f_gyroOrientationSensor this (GyroSensorFactory.jm_getInstance_0))
    (set-field! f_accelerometerOrientationSensor this (AccelerometerSensorFactory.jm_getInstance_0))
    (set-field! f_playerTimeDelayHelper this (TimeDelayHelper.jnew_1 2000))
    (set-field! f_primaryPlayerQueue_pGDGameGameCanvas this (PrimaryPlayerQueueFactory.jm_getInstance_0))
    (set-field! f_secondaryPlayerQueue_pGDGameGameCanvas this (SecondaryPlayerQueueFactory.jm_getInstance_0))
    (set-field! f_features this (Features.jm_getInstance_0))
    (set-field! f_soundGameFeature this (JR.get-field f_SOUND (GameFeatureFactory.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abeClientInformation this _abeClientInformation))))
(define (GDGameGameCanvas.jnew_3 _abeClientInformation _commandListener _allBinaryGameLayerManager)
  (JR.clinitChain AllBinaryGameCanvas%)
  (define this (new GDGameGameCanvas% [jclass "GDGameGameCanvas"]))
  (GDGameGameCanvas.jinit_3 this _abeClientInformation _commandListener _allBinaryGameLayerManager)
  this)

(define GDGameGameCanvas_GDStartIntermissionPaintable%
  (class StartIntermissionPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDGameGameCanvas_GDStartIntermissionPaintable")
    (field [f_jlocalOuter JR.null])))
(define (GDGameGameCanvas_GDStartIntermissionPaintable.jclassValue) GDGameGameCanvas_GDStartIntermissionPaintable%)
(JR.registerType "GDGameGameCanvas_GDStartIntermissionPaintable" GDGameGameCanvas_GDStartIntermissionPaintable%)

(JR.registerClass! GDGameGameCanvas_GDStartIntermissionPaintable% StartIntermissionPaintable% #f)

(define (GDGameGameCanvas_GDStartIntermissionPaintable.jinit_1 this _combatGameCanvas)
  (StartIntermissionPaintable.jinit_4 this _combatGameCanvas (vector (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))) (JR.get-field f_RED (BasicColorFactory.jm_getInstance_0)) (Font.jm_getDefaultFont_0))
    (let ()
      (let/ec jreturn
                (void)
                (JR.set-field! f_lineYOffsetArray this (JR.typedArray #\I (vector 0))))))
(define (GDGameGameCanvas_GDStartIntermissionPaintable.jnew_1 jlocalOuter _combatGameCanvas)
  (JR.clinitChain StartIntermissionPaintable%)
  (define this (new GDGameGameCanvas_GDStartIntermissionPaintable% [jclass "GDGameGameCanvas_GDStartIntermissionPaintable"]))
  (set-field! f_jlocalOuter this jlocalOuter)
  (GDGameGameCanvas_GDStartIntermissionPaintable.jinit_1 this _combatGameCanvas)
  this)




