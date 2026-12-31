;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDIndividualAnimationBehavior (GDAnimationBehaviorBase)
  ())

(defvar GDIndividualAnimationBehavior.jcell_instance :jnone)
(defun GDIndividualAnimationBehavior.jstatic_instance ()
  (when (eq GDIndividualAnimationBehavior.jcell_instance :jnone) (setf GDIndividualAnimationBehavior.jcell_instance (GDIndividualAnimationBehavior.jnew_0)))
  GDIndividualAnimationBehavior.jcell_instance)
(defun (setf GDIndividualAnimationBehavior.jstatic_instance) (value) (setf GDIndividualAnimationBehavior.jcell_instance value))

(defun GDIndividualAnimationBehavior.jnew_0 ()
  (let ((this (make-instance 'GDIndividualAnimationBehavior)))
    (GDIndividualAnimationBehavior.jinit_0 this)
    this))

(defun GDIndividualAnimationBehavior.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBase" 0 this)
  this)

    
(defun GDIndividualAnimationBehavior.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDIndividualAnimationBehavior.jstatic_instance)))))

    
(defun GDIndividualAnimationBehavior.jm_hasAnimationEnded_1 (_current)
  (declare (ignorable _current))
  (let (_behavior)
  (declare (ignorable _behavior))
    (block jreturn
        (if (or (not (jm_isLastFrame_0 _current)) (not (typep (jm_getAnimationBehavior_0 _current) 'IndexedAnimationBehavior)))
            (progn
            (return-from jreturn nil)))
        (setf _behavior (jm_getAnimationBehavior_0 _current))
        (return-from jreturn (and (>= (slot-value _behavior 'f_loopTotal) 0) (>= (slot-value _behavior 'f_elapsedTime) (slot-value _behavior 'f_frameDelayTime)))))))

    
(unless (fboundp 'jm_animate_3) (defgeneric jm_animate_3 (this p1 p2 p3)))
(defmethod jm_animate_3 ((this GDIndividualAnimationBehavior) _gdObject _initIndexedAnimationInterfaceArray _timeDelta)
  (declare (ignorable this _gdObject _initIndexedAnimationInterfaceArray _timeDelta))
  (when (and _gdObject (next-method-p) (find-class 'GDObject nil) (not (typep _gdObject 'GDObject))) (return-from jm_animate_3 (call-next-method)))
  (let (_indexedAnimation _expected _timing _forward _looping _delay _scaledDelta _elapsed _steps _size _commonStrings)
  (declare (ignorable _indexedAnimation _expected _timing _forward _looping _delay _scaledDelta _elapsed _steps _size _commonStrings))
    (block jreturn
        (handler-case (progn
            (if (or (<= _timeDelta 0) (= (slot-value _gdObject 'f_timeScale) 0.0f0))
                (progn
                (return-from jreturn)))
            (setf _indexedAnimation (aref _initIndexedAnimationInterfaceArray (slot-value _gdObject 'f_animation)))
            (setf _expected (jm_animationFrameCount_0 _gdObject))
            (if (and (> _expected 0) (/= _expected (jm_getSize_0 _indexedAnimation)))
                (progn
                (return-from jreturn)))
            (setf _timing (jm_getAnimationBehavior_0 _indexedAnimation))
            (setf _forward (> (slot-value _gdObject 'f_timeScale) 0.0f0))
            (setf _looping (< (slot-value _timing 'f_loopTotal) 0))
            (setf _delay (slot-value _timing 'f_frameDelayTime))
            (setf _scaledDelta (JR.round (JR.i64 (* _timeDelta (abs (coerce (slot-value _gdObject 'f_timeScale) 'double-float))))))
            (setf _elapsed (JR.i64 (+ (min (slot-value _timing 'f_elapsedTime) (JR.i64 (- (Long.jstatic_MAX_VALUE) _scaledDelta))) _scaledDelta)))
            (setf _steps (if (> _delay 0) (JR.ldiv _elapsed _delay) 1))
            (setf (slot-value _timing 'f_elapsedTime) (if (> _delay 0) (rem _elapsed _delay) 0))
            (setf _size (jm_getSize_0 _indexedAnimation))
            (if (and _looping (> _size 0))
                (progn
                (setf _steps (rem _steps (JR.i64 _size))))
                (progn
                (setf _steps (min _steps (max 1 _size)))))
            (block jbreak (loop while (> _steps 0) do
                    (block jcontinue
                (if (and (and (not _looping) _forward) (jm_isLastFrame_0 _indexedAnimation))
                    (progn
                    (setf (slot-value _timing 'f_elapsedTime) _delay)
                    (return-from jbreak)))
                (if _forward
                    (progn
                    (jm_nextFrame_0 _indexedAnimation))
                    (progn
                    (jm_previousFrame_0 _indexedAnimation)))
                (setf _steps (JR.i64 (- _steps 1))))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this "animate" _e))) (t (error jcaught))))))))
(JR.inheritStatics "GDIndividualAnimationBehavior" "GDAnimationBehaviorBase")


(JR.classPackage "GDIndividualAnimationBehavior" "org.allbinary.game.layer")

