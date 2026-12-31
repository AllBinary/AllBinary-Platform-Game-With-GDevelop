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

(defclass GDSingleAnimationBehavior (GDAnimationBehaviorBase)
  ((f_elapsedTime :initform 0)))

(defvar GDSingleAnimationBehavior.jcell_instance :jnone)
(defun GDSingleAnimationBehavior.jstatic_instance ()
  (when (eq GDSingleAnimationBehavior.jcell_instance :jnone) (setf GDSingleAnimationBehavior.jcell_instance (GDSingleAnimationBehavior.jnew_0)))
  GDSingleAnimationBehavior.jcell_instance)
(defun (setf GDSingleAnimationBehavior.jstatic_instance) (value) (setf GDSingleAnimationBehavior.jcell_instance value))

(defun GDSingleAnimationBehavior.jnew_0 ()
  (let ((this (make-instance 'GDSingleAnimationBehavior)))
    (GDSingleAnimationBehavior.jinit_0 this)
    this))

(defun GDSingleAnimationBehavior.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBase" 0 this)
    (setf (slot-value this 'f_elapsedTime) 0)
  this)

    
(defun GDSingleAnimationBehavior.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDSingleAnimationBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_animate_3) (defgeneric jm_animate_3 (this p1 p2 p3)))
(defmethod jm_animate_3 ((this GDSingleAnimationBehavior) _gdObject _initIndexedAnimationInterfaceArray _timeDelta)
  (declare (ignorable this _gdObject _initIndexedAnimationInterfaceArray _timeDelta))
  (when (and _gdObject (next-method-p) (find-class 'GDObject nil) (not (typep _gdObject 'GDObject))) (return-from jm_animate_3 (call-next-method)))
  (let (_commonStrings)
  (declare (ignorable _commonStrings))
    (block jreturn
        (handler-case (progn
            (setf (JR.lexicalField this 'f_elapsedTime) (JR.i64 (+ (JR.lexicalField this 'f_elapsedTime) _timeDelta)))
            (if (> (JR.lexicalField this 'f_elapsedTime) 200)
                (progn
                (setf (JR.lexicalField this 'f_elapsedTime) (JR.i64 (- (JR.lexicalField this 'f_elapsedTime) 200)))
                (jm_nextFrame_0 (aref _initIndexedAnimationInterfaceArray (slot-value _gdObject 'f_animation)))))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this "animate" _e))) (t (error jcaught))))))))
(JR.inheritStatics "GDSingleAnimationBehavior" "GDAnimationBehaviorBase")


(JR.classPackage "GDSingleAnimationBehavior" "org.allbinary.game.layer")

