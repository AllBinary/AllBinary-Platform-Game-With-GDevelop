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

(defclass GDGameLayerFactory (JObject)
  ((f_logUtil :initform nil)
   (f_behaviorList :initform nil)
   (f_groupInterface :initform nil)
   (f_animationInterfaceFactoryInterfaceArray :initform nil)
   (f_proceduralAnimationInterfaceFactoryInterfaceArray :initform nil)
   (f_layerInfo :initform nil)
   (f_rectangleArrayOfArrays :initform nil)
   (f_animationBehaviorFactory :initform nil)
   (f_gameLayerList :initform nil)
   (f_gameLayerDestroyedList :initform nil)
   (f_resetAnimationBehavior :initform nil)))

    
(defun GDGameLayerFactory.jnew_10 (_gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory _resetAnimationBehavior)
  (declare (ignorable _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory _resetAnimationBehavior))
  (let ((this (make-instance 'GDGameLayerFactory)))
    (GDGameLayerFactory.jinit_10 this _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory _resetAnimationBehavior)
    this))

(defun GDGameLayerFactory.jinit_10 (this _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory _resetAnimationBehavior)
  (declare (ignorable this _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory _resetAnimationBehavior))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_groupInterface) _groupInterface)
        (setf (JR.lexicalField this 'f_behaviorList) _behaviorList)
        (setf (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) _animationInterfaceFactoryInterfaceArray)
        (setf (JR.lexicalField this 'f_proceduralAnimationInterfaceFactoryInterfaceArray) _proceduralAnimationInterfaceFactoryInterfaceArray)
        (setf (JR.lexicalField this 'f_layerInfo) _layerInfo)
        (setf (JR.lexicalField this 'f_rectangleArrayOfArrays) _rectangleArrayOfArrays)
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) _animationBehaviorFactory)
        (setf (JR.lexicalField this 'f_gameLayerList) _gameLayerList)
        (setf (JR.lexicalField this 'f_gameLayerDestroyedList) _gameLayerDestroyedList)
        (setf (JR.lexicalField this 'f_resetAnimationBehavior) _resetAnimationBehavior)))
  this)

    
(unless (fboundp 'jm_create_6) (defgeneric jm_create_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_create_6 ((this GDGameLayerFactory) _layoutIndex _name _gdObject _scaleX _scaleY _collidableBehavior)
  (declare (ignorable this _layoutIndex _name _gdObject _scaleX _scaleY _collidableBehavior))
  (let (_animationName _rectangle _gameLayer)
  (declare (ignorable _animationName _rectangle _gameLayer))
    (block jreturn
        (if (not (JR.startsWith _name (slot-value _gdObject 'f_name)))
            (progn
            (setf _animationName (if (> (length (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray)) 0) (JR.toString (aref (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) 0)) "empty"))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) _name) " GDObject name: ") (slot-value _gdObject 'f_name)) " animationInterfaceFactoryInterfaceArray size: ") (length (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray))) " animationInterfaceFactoryInterfaceArray[0]: ") _animationName)) this "create" (JR.newException "Exception"))))
        (setf _rectangle (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) (JR.i32 (* (coerce (jm_getWidth_0 (JR.lexicalField this 'f_layerInfo)) 'single-float) _scaleX)) (JR.i32 (* (coerce (jm_getHeight_0 (JR.lexicalField this 'f_layerInfo)) 'single-float) _scaleY))))
        (jm_updateScale_2 _gdObject _scaleX _scaleY)
        (setf _gameLayer (GDGameLayer.jnew_16 (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0) (JR.lexicalField this 'f_gameLayerList) (JR.lexicalField this 'f_gameLayerDestroyedList) (JR.lexicalField this 'f_behaviorList) (VelocityProperties.jnew_2 9600 9600) (RemoteInfo.jstatic_REMOTE_INFO) (JR.lexicalField this 'f_groupInterface) _name (JR.lexicalField this 'f_animationInterfaceFactoryInterfaceArray) (JR.lexicalField this 'f_proceduralAnimationInterfaceFactoryInterfaceArray) _rectangle (JR.lexicalField this 'f_rectangleArrayOfArrays) (ViewPosition.jm_getInstanceD_0) _gdObject (jm_create_0 (JR.lexicalField this 'f_animationBehaviorFactory)) (JR.lexicalField this 'f_resetAnimationBehavior)))
        (return-from jreturn _gameLayer))))


(JR.classPackage "GDGameLayerFactory" "org.allbinary.game.layer")

