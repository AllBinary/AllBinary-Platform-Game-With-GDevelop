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
;;;; package org.allbinary.game

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;Similar to DemoRunnable
(defclass StartRunnable (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_demoGameMidlet :initform nil)
   (f_startDemoGameMidletEvent :initform nil)))

(JR.registerInterfaces (quote StartRunnable) (quote (Runnable )))

    
(defun StartRunnable.jnew_1 (_demoGameMidlet)
  (declare (ignorable _demoGameMidlet))
  (let ((this (make-instance 'StartRunnable)))
    (StartRunnable.jinit_1 this _demoGameMidlet)
    this))

(defun StartRunnable.jinit_1 (this _demoGameMidlet)
  (declare (ignorable this _demoGameMidlet))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_demoGameMidlet) _demoGameMidlet)
        (setf (JR.lexicalField this 'f_startDemoGameMidletEvent) (DemoGameMidletEvent.jnew_2 (JR.lexicalField this 'f_demoGameMidlet) (slot-value (DemoGameMidletStateFactory.jm_getInstance_0) 'f_START_DEMO)))))
  this)

    
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this StartRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL) "GameCanvasRunnableInterface") this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_commandAction_2 (JR.lexicalField this 'f_demoGameMidlet) (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_SET_DISPLAYABLE) (ProgressCanvasFactory.jm_getInstance_0))
            (jm_setGameCanvasRunnableInterface_1 (JR.lexicalField this 'f_demoGameMidlet) (jm_createDemoGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet)))
            (jm_demoSetup_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_fireEvent_1 (DemoGameMidletEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_startDemoGameMidletEvent))
            (jm_startGameCanvasRunnableInterface_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_postDemoSetup_0 (JR.lexicalField this 'f_demoGameMidlet))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) _e))) (t (error jcaught))))))))
(JR.inheritStatics "StartRunnable" "Runnable")


(JR.classPackage "StartRunnable" "org.allbinary.game")

