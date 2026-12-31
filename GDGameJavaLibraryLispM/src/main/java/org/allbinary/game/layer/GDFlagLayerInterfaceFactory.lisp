;;;; 
;;;; To change this template, choose Tools | Templates 
;;;; and open the template in the editor.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDFlagLayerInterfaceFactory (JObject)
  ((f_logUtil :initform nil)
   (f_index :initform 0)))

(JR.registerInterfaces (quote GDFlagLayerInterfaceFactory) (quote (LayerInterfaceFactoryInterface )))

(defvar GDFlagLayerInterfaceFactory.jcell_instance :jnone)
(defun GDFlagLayerInterfaceFactory.jstatic_instance ()
  (when (eq GDFlagLayerInterfaceFactory.jcell_instance :jnone) (setf GDFlagLayerInterfaceFactory.jcell_instance (GDFlagLayerInterfaceFactory.jnew_0)))
  GDFlagLayerInterfaceFactory.jcell_instance)
(defun (setf GDFlagLayerInterfaceFactory.jstatic_instance) (value) (setf GDFlagLayerInterfaceFactory.jcell_instance value))

(defvar GDFlagLayerInterfaceFactory.jcell_NAME :jnone)
(defun GDFlagLayerInterfaceFactory.jstatic_NAME ()
  (when (eq GDFlagLayerInterfaceFactory.jcell_NAME :jnone) (setf GDFlagLayerInterfaceFactory.jcell_NAME "GDFlagLayerInterfaceFactory"))
  GDFlagLayerInterfaceFactory.jcell_NAME)
(defun (setf GDFlagLayerInterfaceFactory.jstatic_NAME) (value) (setf GDFlagLayerInterfaceFactory.jcell_NAME value))

    
(defun GDFlagLayerInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDFlagLayerInterfaceFactory.jstatic_instance)))))

    
(defun GDFlagLayerInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'GDFlagLayerInterfaceFactory)))
    (GDFlagLayerInterfaceFactory.jinit_0 this)
    this))

(defun GDFlagLayerInterfaceFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_index) 0)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getNextInstance_4) (defgeneric jm_getNextInstance_4 (this p1 p2 p3 p4)))
(defmethod jm_getNextInstance_4 ((this GDFlagLayerInterfaceFactory) _hashtable _x _y _z)
  (declare (ignorable this _hashtable _x _y _z))
  (let (_gameLayerList _gameLayerDestroyedList _behaviorList _groupInterface _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gameLayerFactory _gdObject _layer)
  (declare (ignorable _gameLayerList _gameLayerDestroyedList _behaviorList _groupInterface _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gameLayerFactory _gdObject _layer))
    (block jreturn
        (setf _gameLayerList (BasicArrayListD.jnew_0))
        (setf _gameLayerDestroyedList (BasicArrayListD.jnew_0))
        (setf _behaviorList (BasicArrayListD.jnew_0))
        (setf _groupInterface (vector))
        (setf _animationInterfaceFactoryInterfaceArray (vector (NullRotationAnimationFactory.jm_getFactoryInstance_0)))
        (setf _proceduralAnimationInterfaceFactoryInterfaceArray (vector (NullRotationAnimationFactory.jm_getFactoryInstance_0)))
        (setf _layerInfo (RectangleFactory.jstatic_SINGLETON))
        (setf _rectangleArrayOfArrays (RectangleFactory.jstatic_ARRAY_OF_ARRAYS))
        (setf _gameLayerFactory (GDGameLayerFactory.jnew_10 _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays (GDRotationBehaviorFactory.jm_getInstance_0) nil))
        (setf _gdObject (GDObject.jnew_4 0 0 (GDFlagLayerInterfaceFactory.jstatic_NAME) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (jm_set_4 _gdObject (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) _x _y _z)
        (setf _layer (jm_create_6 _gameLayerFactory (JR.i32 (- 1)) (GDFlagLayerInterfaceFactory.jstatic_NAME) _gdObject 0.0f0 0.0f0 (GDConditionWithGroupActions.jnew_0)))
        (jm_setAllBinaryGameLayerManager_1 _layer (jm_get_1 _hashtable (AllBinaryGameLayerManager.jstatic_ID)))
        (return-from jreturn _layer))))
(JR.inheritStatics "GDFlagLayerInterfaceFactory" "LayerInterfaceFactoryInterface")


(JR.classPackage "GDFlagLayerInterfaceFactory" "org.allbinary.game.layer")

