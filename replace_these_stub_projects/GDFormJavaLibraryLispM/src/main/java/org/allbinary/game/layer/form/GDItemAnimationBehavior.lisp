;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDItemAnimationBehavior (GDAnimationBehaviorBase)
  ((f_gameKeyFactory :initform nil)
   (f_hasFocus :initform nil)))

(defun GDItemAnimationBehavior.jnew_0 ()
  (let ((this (make-instance 'GDItemAnimationBehavior)))
    (GDItemAnimationBehavior.jinit_0 this)
    this))

(defun GDItemAnimationBehavior.jinit_0 (this)
  (JR.superInit "GDAnimationBehaviorBase" 0 this)
    (setf (slot-value this 'f_gameKeyFactory) (GameKeyFactory.jm_getInstance_0))
    
  this)

    
(unless (fboundp 'jm_select_2) (defgeneric jm_select_2 (this p1 p2)))
(defmethod jm_select_2 ((this GDItemAnimationBehavior) _gameKey _keyCode)
  (declare (ignorable this _gameKey _keyCode))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (defgeneric jm_onMotionGestureEvent_1 (this p1)))
(defmethod jm_onMotionGestureEvent_1 ((this GDItemAnimationBehavior) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_keyPressed_1) (defgeneric jm_keyPressed_1 (this p1)))
(defmethod jm_keyPressed_1 ((this GDItemAnimationBehavior) _keyCode)
  (declare (ignorable this _keyCode))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_isFocusable_0) (defgeneric jm_isFocusable_0 (this)))
(defmethod jm_isFocusable_0 ((this GDItemAnimationBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_setFocus_1) (defgeneric jm_setFocus_1 (this p1)))
(defmethod jm_setFocus_1 ((this GDItemAnimationBehavior) _hasFocus)
  (declare (ignorable this _hasFocus))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_hasFocus) _hasFocus))))

    
(unless (fboundp 'jm_hasFocus_0) (defgeneric jm_hasFocus_0 (this)))
(defmethod jm_hasFocus_0 ((this GDItemAnimationBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_hasFocus)))))

    
(unless (fboundp 'jm_traverse_4) (defgeneric jm_traverse_4 (this p1 p2 p3 p4)))
(defmethod jm_traverse_4 ((this GDItemAnimationBehavior) _gameKeyCode _top _bottom _action)
  (declare (ignorable this _gameKeyCode _top _bottom _action))
  (let ()
    (block jreturn
        (return-from jreturn 0))))
(JR.inheritStatics "GDItemAnimationBehavior" "GDAnimationBehaviorBase")


(JR.classPackage "GDItemAnimationBehavior" "org.allbinary.game.layer.form")

