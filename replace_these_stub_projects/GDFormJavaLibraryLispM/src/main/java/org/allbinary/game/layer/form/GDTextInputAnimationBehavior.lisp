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
;;;; package org.allbinary.game.layer.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDTextInputAnimationBehavior (GDItemAnimationBehavior)
  ())

(JR.registerInterfaces (quote GDTextInputAnimationBehavior) (quote (GDGameLayerItemStateListener )))

    
(defun GDTextInputAnimationBehavior.jnew_0 ()
  (let ((this (make-instance 'GDTextInputAnimationBehavior)))
    (GDTextInputAnimationBehavior.jinit_0 this)
    this))

(defun GDTextInputAnimationBehavior.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "GDItemAnimationBehavior" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GDTextInputAnimationBehavior) _gdObject _animationInterfaceFactoryInterfaceArray)
  (declare (ignorable this _gdObject _animationInterfaceFactoryInterfaceArray))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setAnimationArray_1) (defgeneric jm_setAnimationArray_1 (this p1)))
(defmethod jm_setAnimationArray_1 ((this GDTextInputAnimationBehavior) _animationArray)
  (declare (ignorable this _animationArray))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_add_1) (defgeneric jm_add_1 (this p1)))
(defmethod jm_add_1 ((this GDTextInputAnimationBehavior) _gameLayer)
  (declare (ignorable this _gameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_itemStateChanged_1) (defgeneric jm_itemStateChanged_1 (this p1)))
(defmethod jm_itemStateChanged_1 ((this GDTextInputAnimationBehavior) _gameLayerAsItem)
  (declare (ignorable this _gameLayerAsItem))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (defgeneric jm_onMotionGestureEvent_1 (this p1)))
(defmethod jm_onMotionGestureEvent_1 ((this GDTextInputAnimationBehavior) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (when (and _motionGestureEvent (next-method-p) (find-class 'MotionGestureEvent nil) (not (typep _motionGestureEvent 'MotionGestureEvent))) (return-from jm_onMotionGestureEvent_1 (call-next-method)))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_keyPressed_1) (defgeneric jm_keyPressed_1 (this p1)))
(defmethod jm_keyPressed_1 ((this GDTextInputAnimationBehavior) _keyCode)
  (declare (ignorable this _keyCode))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setFocus_1) (defgeneric jm_setFocus_1 (this p1)))
(defmethod jm_setFocus_1 ((this GDTextInputAnimationBehavior) _hasFocus)
  (declare (ignorable this _hasFocus))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDTextInputAnimationBehavior" "GDItemAnimationBehavior")
(JR.inheritStatics "GDTextInputAnimationBehavior" "GDGameLayerItemStateListener")


(JR.classPackage "GDTextInputAnimationBehavior" "org.allbinary.game.layer.form")

