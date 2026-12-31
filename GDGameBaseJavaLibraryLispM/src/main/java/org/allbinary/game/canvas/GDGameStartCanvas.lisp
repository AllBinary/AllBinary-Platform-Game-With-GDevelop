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

(defclass GDGameStartCanvas (DemoCanvas)
  ((f_WAIT :initform 0)))

    
(defun GDGameStartCanvas.jnew_2 (_abeClientInformation _commandListener)
  (declare (ignorable _abeClientInformation _commandListener))
  (let ((this (make-instance 'GDGameStartCanvas)))
    (GDGameStartCanvas.jinit_2 this _abeClientInformation _commandListener)
    this))

(defun GDGameStartCanvas.jinit_2 (this _abeClientInformation _commandListener)
  (declare (ignorable this _abeClientInformation _commandListener))
  (let ()
    (block jreturn
        (progn (JR.superInit "DemoCanvas" 7 this _abeClientInformation _commandListener (BasicHighScoresFactory.jnew_2 _abeClientInformation (GDGameSoftwareInfo.jm_getInstance_0)) (NullPaintable.jm_getInstance_0) (NullInitUpdatePaintable.jm_getInstance_0) (GDGameStaticInitializerFactory.jnew_0) nil)
    (setf (slot-value this 'f_WAIT) (ash (JR.i32 (* (jm_getDelay_0 (GameSpeed.jm_getInstance_0)) 3)) (- (logand 1 31)))) nil)
        (jm_setWait_1 this (JR.lexicalField this 'f_WAIT))
        (GD0SpecialAnimation.jm_getInstance_2 this (AllBinaryGameLayerManager.jm_getNullInstance_0))))
  this)

    
(unless (fboundp 'jm_initPostPaint_0) (defgeneric jm_initPostPaint_0 (this)))
(defmethod jm_initPostPaint_0 ((this GDGameStartCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setBasicGameDemoPaintable_1 this (GDGameMenuPaintable.jnew_1 (FormPaintable.jnew_1 (jm_getMenuForm_0 this))))
        (jm_setSpecialAnimationInterface_1 this (GD0SpecialAnimation.jm_getInstance_0))
        (jm_setDefaultPaintableInterface_1 this (jm_getInstance_2 (ColorFillPaintableFactory.jm_getInstance_0) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) nil)))))

    
(unless (fboundp 'jm_getNextRandom_0) (defgeneric jm_getNextRandom_0 (this)))
(defmethod jm_getNextRandom_0 ((this GDGameStartCanvas))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (PreLogUtil.jm_put_3 "******************Demo Next Random Is Always 1" this "getNextRandom")
        (return-from jreturn 1))))

    
(unless (fboundp 'jm_createGameLayerManager_1) (defgeneric jm_createGameLayerManager_1 (this p1)))
(defmethod jm_createGameLayerManager_1 ((this GDGameStartCanvas) _randomValue)
  (declare (ignorable this _randomValue))
  (let (_gameInfo _basicColorFactory)
  (declare (ignorable _gameInfo _basicColorFactory))
    (block jreturn
        (setf _gameInfo (GameInfo.jnew_5 (slot-value (GameTypeFactory.jm_getInstance_0) 'f_BOT) (GameMode.jstatic_SERVER) (slot-value (PlayerTypesFactory.jm_getInstance_0) 'f_PLAYER_TYPE_ONE) (GDGameLayerManager.jstatic_MAX_LEVEL) _randomValue))
        (setf _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (return-from jreturn (GDGameLayerManager.jnew_3 (slot-value _basicColorFactory 'f_NULL_COLOR) (slot-value _basicColorFactory 'f_NULL_COLOR) _gameInfo)))))

    
(unless (fboundp 'jm_createRunnable_1) (defgeneric jm_createRunnable_1 (this p1)))
(defmethod jm_createRunnable_1 ((this GDGameStartCanvas) _randomValue)
  (declare (ignorable this _randomValue))
  (let ()
    (block jreturn
        (return-from jreturn (GDGameGameCanvas.jnew_3 (JR.lexicalField this 'f_abeClientInformation) (NullCommandListener.jstatic_NULL_COMMAND_LISTENER) (jm_createGameLayerManager_1 this (jm_getNextRandom_0 this)))))))
(JR.inheritStatics "GDGameStartCanvas" "DemoCanvas")


(JR.classPackage "GDGameStartCanvas" "org.allbinary.game.canvas")

