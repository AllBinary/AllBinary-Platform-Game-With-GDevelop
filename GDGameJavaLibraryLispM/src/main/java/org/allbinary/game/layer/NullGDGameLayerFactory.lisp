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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass NullGDGameLayerFactory (GDGameLayerFactory)
  ())

(defvar NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY :jnone)
(defun NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY ()
  (when (eq NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY :jnone) (setf NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY (NullGDGameLayerFactory.jnew_0)))
  NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY)
(defun (setf NullGDGameLayerFactory.jstatic_NULL_GD_GAME_LAYER_FACTORY) (value) (setf NullGDGameLayerFactory.jcell_NULL_GD_GAME_LAYER_FACTORY value))

    
(defun NullGDGameLayerFactory.jnew_0 ()
  (let ((this (make-instance 'NullGDGameLayerFactory)))
    (NullGDGameLayerFactory.jinit_0 this)
    this))

(defun NullGDGameLayerFactory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "GDGameLayerFactory" 10 this (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)) (slot-value (GroupFactory.jm_getInstance_0) 'f_NULL_GROUP_ARRAY) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)) (vector (NullRotationAnimationFactory.jm_getFactoryInstance_0)) (vector (NullRotationAnimationFactory.jm_getFactoryInstance_0)) (RectangleFactory.jstatic_SINGLETON) (RectangleFactory.jstatic_ARRAY_OF_ARRAYS) (GDRotationBehaviorFactory.jm_getInstance_0) nil) nil)))
  this)

    
(unless (fboundp 'jm_create_1) (defgeneric jm_create_1 (this p1)))
(defmethod jm_create_1 ((this NullGDGameLayerFactory) _gdObject)
  (declare (ignorable this _gdObject))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "NullGDGameLayerFactory" "GDGameLayerFactory")


(JR.classPackage "NullGDGameLayerFactory" "org.allbinary.game.layer")

