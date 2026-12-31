;;;;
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

(defclass GDGameGameCanvas (AllBinaryGameCanvas)
  ((f_WAIT :initform 0)
   (f_portion :initform 0)
   (f_abeClientInformation :initform nil)
   (f_gamePerformanceInitUpdatePaintable :initform nil)
   (f_gyroOrientationSensor :initform nil)
   (f_accelerometerOrientationSensor :initform nil)
   (f_playerTimeDelayHelper :initform nil)
   (f_primaryPlayerQueue :initform nil)
   (f_secondaryPlayerQueue :initform nil)
   (f_features :initform nil)
   (f_soundGameFeature :initform nil)))

(defclass GDGameGameCanvas_GDStartIntermissionPaintable (StartIntermissionPaintable)
  ())

            
(defun GDGameGameCanvas_GDStartIntermissionPaintable.jnew_1 (_combatGameCanvas)
  (declare (ignorable _combatGameCanvas))
  (let ((this (make-instance 'GDGameGameCanvas_GDStartIntermissionPaintable)))
    (JR.rememberOuter this)
    (GDGameGameCanvas_GDStartIntermissionPaintable.jinit_1 this _combatGameCanvas)
    this))

(defun GDGameGameCanvas_GDStartIntermissionPaintable.jinit_1 (this _combatGameCanvas)
  (declare (ignorable this _combatGameCanvas))
  (let ()
    (block jreturn
                (progn (JR.superInit "StartIntermissionPaintable" 4 this _combatGameCanvas (vector (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) (Font.jm_getDefaultFont_0)) nil)
                (setf (JR.lexicalField this 'f_lineYOffsetArray) (vector 0))))
  this)
(JR.inheritStatics "GDGameGameCanvas_GDStartIntermissionPaintable" "StartIntermissionPaintable")


    
(defun GDGameGameCanvas.jnew_3 (_abeClientInformation _commandListener _allBinaryGameLayerManager)
  (declare (ignorable _abeClientInformation _commandListener _allBinaryGameLayerManager))
  (let ((this (make-instance 'GDGameGameCanvas)))
    (GDGameGameCanvas.jinit_3 this _abeClientInformation _commandListener _allBinaryGameLayerManager)
    this))

(defun GDGameGameCanvas.jinit_3 (this _abeClientInformation _commandListener _allBinaryGameLayerManager)
  (declare (ignorable this _abeClientInformation _commandListener _allBinaryGameLayerManager))
  (let ()
    (block jreturn
        (progn (JR.superInit "AllBinaryGameCanvas" 5 this _commandListener _allBinaryGameLayerManager (BasicHighScoresFactory.jnew_2 _abeClientInformation (GDGameSoftwareInfo.jm_getInstance_0)) (GDGameStaticInitializerFactory.jnew_0) nil)
    (setf (slot-value this 'f_WAIT) (jm_getDelay_0 (GameSpeed.jm_getInstance_0)))
    (setf (slot-value this 'f_portion) 4)
    
    (setf (slot-value this 'f_gamePerformanceInitUpdatePaintable) (GamePerformanceInitUpdatePaintable.jnew_0))
    (setf (slot-value this 'f_gyroOrientationSensor) (GyroSensorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_accelerometerOrientationSensor) (AccelerometerSensorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_playerTimeDelayHelper) (TimeDelayHelper.jnew_1 2000))
    (setf (slot-value this 'f_primaryPlayerQueue) (PrimaryPlayerQueueFactory.jm_getInstance_0))
    (setf (slot-value this 'f_secondaryPlayerQueue) (SecondaryPlayerQueueFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_soundGameFeature) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_SOUND)) nil)
        (setf (JR.lexicalField this 'f_abeClientInformation) _abeClientInformation)))
  this)

    
(unless (fboundp 'jm_initSpecialPaint_0) (defgeneric jm_initSpecialPaint_0 (this)))
(defmethod jm_initSpecialPaint_0 ((this GDGameGameCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote AllBinaryGameCanvas) (function jm_initSpecialPaint_0) this)
        nil
        (jm_setStartIntermissionPaintable_1 this (let ((*JR.enclosingInstance* this)) (GDGameGameCanvas_GDStartIntermissionPaintable.jnew_1 this))))))

    
(unless (fboundp 'jm_mediaInit_0) (defgeneric jm_mediaInit_0 (this)))
(defmethod jm_mediaInit_0 ((this GDGameGameCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "mediaInit")
        (AllBinaryMediaManager.jm_init_1 (GDGameSoundsFactory.jm_getInstance_0)))))

    
(unless (fboundp 'jm_updateTouch_0) (defgeneric jm_updateTouch_0 (this)))
(defmethod jm_updateTouch_0 ((this GDGameGameCanvas))
  (declare (ignorable this))
  (let (_gameInfo _nextTouchInputFactory)
  (declare (ignorable _gameInfo _nextTouchInputFactory))
    (block jreturn
        (setf _gameInfo (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager)))
        (if (not (eq (jm_getGameType_0 _gameInfo) (slot-value (GameTypeFactory.jm_getInstance_0) 'f_BOT)))
            (progn
            (setf _nextTouchInputFactory (GDGameTouchButtonsBuilder.jm_getInstance_1 (jm_getSensorGameUpdateProcessor_0 this)))
            (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (TouchFeatureFactory.jm_getInstance_0) 'f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))
                (progn
                (if (>= (JR.i32 (- (jm_getCurrentLevel_0 _gameInfo) (jm_getStartLevel_0 this))) 1)
                    (progn
                    (setf _nextTouchInputFactory (GDGameNeededTouchButtonsBuilder.jm_getInstance_1 (jm_getSensorGameUpdateProcessor_0 this)))))))
            (jm_updateCurrentTouchInputFactory_1 this _nextTouchInputFactory))))))

    
(unless (fboundp 'jm_initConfigurable_1) (defgeneric jm_initConfigurable_1 (this p1)))
(defmethod jm_initConfigurable_1 ((this GDGameGameCanvas) _abeClientInformation)
  (declare (ignorable this _abeClientInformation))
  (let (_progressCanvas)
  (declare (ignorable _progressCanvas))
    (block jreturn
        (handler-case (progn
            (setf _progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (if (jm_isChanged_0 (ChangedGameFeatureListener.jm_getInstance_0))
                (progn
                (JR.superCall (quote AllBinaryGameCanvas) (function jm_initConfigurable_1) this _abeClientInformation)
                (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Group Manager")
                (jm_init_1 (GroupLayerManagerListener.jm_getInstance_0) 3)
                (AllBinaryVibration.jm_init_0)
                (jm_setChanged_1 (ChangedGameFeatureListener.jm_getInstance_0) nil)
                (if (not (jm_isRunning_0 this))
                    (progn
                    (return-from jreturn))))
                (progn
                (jm_addNormalPortion_2 _progressCanvas 4 "Skipping Configurable")))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "initConfigurable" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_threadInit_0) (defgeneric jm_threadInit_0 (this)))
(defmethod jm_threadInit_0 ((this GDGameGameCanvas))
  (declare (ignorable this))
  (let (_portion _progressCanvas _list _features _gameFeatureFactory)
  (declare (ignorable _portion _progressCanvas _list _features _gameFeatureFactory))
    (block jreturn
        (handler-case (progn
            (setf _portion 60)
            (JR.superCall (quote AllBinaryGameCanvas) (function jm_initApp_1) this (JR.lexicalField this 'f_abeClientInformation))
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
                (if (jm_isFeature_1 _features (slot-value _gameFeatureFactory 'f_COLLIDABLE_INTERFACE_LAYER_PROCESSOR))
                    (progn
                    (jm_add_1 _list (OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jnew_0))))
                (if (jm_isFeature_1 _features (slot-value _gameFeatureFactory 'f_TICKABLE_LAYER_PROCESSOR))
                    (progn
                    (jm_add_1 _list (OptimizedTickableLayerProcessor.jnew_0))))
                (jm_setLayerProcessorList_1 (JR.lexicalField this 'f_gameLayerManager) _list)
                (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Initializing Game")))
            (jm_buildGameInit_1 this nil)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "_init" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_buildGameInit_1) (defgeneric jm_buildGameInit_1 (this p1)))
(defmethod jm_buildGameInit_1 ((this GDGameGameCanvas) _isProgress)
  (declare (ignorable this _isProgress))
  (let (_progressCanvas _portion)
  (declare (ignorable _progressCanvas _portion))
    (block jreturn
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
        (jm_cleanup_0 (JR.lexicalField this 'f_gameLayerManager))
        (if (not (jm_isRunning_0 this))
            (progn
            (return-from jreturn)))
        (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Building Game Level")
        (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Set Background")
        (if (not (jm_isRunning_0 this))
            (progn
            (return-from jreturn)))
        (jm_append_1 (JR.lexicalField this 'f_gameLayerManager) (PlayerGameInputGameLayer.jnew_1 0))
        (jm_addNormalPortion_2 _progressCanvas (JR.lexicalField this 'f_portion) "Ending Custom Build")
        (if (not (eq (jm_getGameType_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))) (slot-value (GameTypeFactory.jm_getInstance_0) 'f_BOT)))
            (progn
            nil))
        (JR.superCall (quote AllBinaryGameCanvas) (function jm_buildGame_1) this (JR.lexicalField this 'f_portion))
        (jm_setEnabled_1 (jm_getStartIntermissionInterface_0 this) t)
        (jm_setEnabled_1 (jm_getEndLevelIntermissionInterface_0 this) nil)
        (jm_setGameState_1 this (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE)))))

    
(unless (fboundp 'jm_setGameState_1) (defgeneric jm_setGameState_1 (this p1)))
(defmethod jm_setGameState_1 ((this GDGameGameCanvas) _gameState)
  (declare (ignorable this _gameState))
  (when (and _gameState (next-method-p) (find-class 'GameState nil) (not (typep _gameState 'GameState))) (return-from jm_setGameState_1 (call-next-method)))
  (let (_intermissionFactory)
  (declare (ignorable _intermissionFactory))
    (block jreturn
        (JR.superCall (quote AllBinaryGameCanvas) (function jm_setGameState_1) this _gameState)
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
(defmethod jm_draw_1 ((this GDGameGameCanvas) _graphics)
  (declare (ignorable this _graphics))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_draw_1 (call-next-method)))
  (let (_halfHeight)
  (declare (ignorable _halfHeight))
    (block jreturn
        (jm_clear_1 this _graphics)
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) _graphics (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager)))
        (jm_paint_3 (JR.lexicalField this 'f_gameLayerManager) _graphics 0 0)
        (jm_paint_1 (JR.lexicalField this 'f_nonBotPaintable) _graphics)
        (jm_paint_1 (JR.lexicalField this 'f_gameSpecificPaintable) _graphics)
        (jm_paint_1 (JR.lexicalField this 'f_gamePerformanceInitUpdatePaintable) _graphics)
        (jm_paint_1 (JR.lexicalField this 'f_touchPaintable) _graphics)
        (jm_saveFrame_0 (JR.lexicalField this 'f_screenCapture))
        (setf _halfHeight (jm_getLastHalfHeight_0 (GameTickDisplayInfoSingleton.jm_getInstance_0)))
        (jm_drawString_4 _graphics (jm_toString_0 (JR.lexicalField this 'f_gyroOrientationSensor)) 0 (JR.i32 (+ (JR.i32 (+ _halfHeight 30)) 60)) 0)
        (jm_drawString_4 _graphics (jm_toString_0 (JR.lexicalField this 'f_accelerometerOrientationSensor)) 0 (JR.i32 (+ (JR.i32 (+ _halfHeight 30)) 75)) 0)
        (jm_paint_1 (jm_getTouchPaintableP_0 this) _graphics))))

    
(unless (fboundp 'jm_processGame_0) (defgeneric jm_processGame_0 (this)))
(defmethod jm_processGame_0 ((this GDGameGameCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_playerTimeDelayHelper))
            (progn
            (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (JR.lexicalField this 'f_soundGameFeature))
                (progn
                nil))))
        (JR.superCall (quote AllBinaryGameCanvas) (function jm_processGame_0) this)
        (jm_update_0 (JR.lexicalField this 'f_gamePerformanceInitUpdatePaintable)))))
(JR.inheritStatics "GDGameGameCanvas" "AllBinaryGameCanvas")


(JR.classPackage "GDGameGameCanvas" "org.allbinary.game.canvas")

