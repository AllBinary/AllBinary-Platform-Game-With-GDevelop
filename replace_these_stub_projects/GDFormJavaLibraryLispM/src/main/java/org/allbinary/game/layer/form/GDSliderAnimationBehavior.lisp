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

(defclass GDSliderAnimationBehavior (GDItemAnimationBehavior)
  ())

(JR.registerInterfaces (quote GDSliderAnimationBehavior) (quote (GDGameLayerItemStateListener )))

    
(defun GDSliderAnimationBehavior.jnew_0 ()
  (let ((this (make-instance 'GDSliderAnimationBehavior)))
    (GDSliderAnimationBehavior.jinit_0 this)
    this))

(defun GDSliderAnimationBehavior.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "GDItemAnimationBehavior" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this GDSliderAnimationBehavior) _gdObject _animationInterfaceFactoryInterfaceArray)
  (declare (ignorable this _gdObject _animationInterfaceFactoryInterfaceArray))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setAnimationArray_1) (defgeneric jm_setAnimationArray_1 (this p1)))
(defmethod jm_setAnimationArray_1 ((this GDSliderAnimationBehavior) _animationArray)
  (declare (ignorable this _animationArray))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setValue_1) (defgeneric jm_setValue_1 (this p1)))
(defmethod jm_setValue_1 ((this GDSliderAnimationBehavior) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_add_1) (defgeneric jm_add_1 (this p1)))
(defmethod jm_add_1 ((this GDSliderAnimationBehavior) _gameLayer)
  (declare (ignorable this _gameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_itemStateChanged_1) (defgeneric jm_itemStateChanged_1 (this p1)))
(defmethod jm_itemStateChanged_1 ((this GDSliderAnimationBehavior) _gameLayerAsItem)
  (declare (ignorable this _gameLayerAsItem))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_Value_0) (defgeneric jm_Value_0 (this)))
(defmethod jm_Value_0 ((this GDSliderAnimationBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "GDSliderAnimationBehavior" "GDItemAnimationBehavior")
(JR.inheritStatics "GDSliderAnimationBehavior" "GDGameLayerItemStateListener")


(JR.classPackage "GDSliderAnimationBehavior" "org.allbinary.game.layer.form")

