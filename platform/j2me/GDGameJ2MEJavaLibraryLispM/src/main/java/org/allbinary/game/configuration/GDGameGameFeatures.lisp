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
;;;; package org.allbinary.game.configuration

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameGameFeatures (JObject)
  ((f_GRAPHICS_OPTIONS :initform nil)))

(JR.registerInterfaces (quote GDGameGameFeatures) (quote (InitInterface )))

    
(defun GDGameGameFeatures.jnew_0 ()
  (let ((this (make-instance 'GDGameGameFeatures)))
    (GDGameGameFeatures.jinit_0 this)
    this))

(defun GDGameGameFeatures.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_GRAPHICS_OPTIONS) "Graphics Options")
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GDGameGameFeatures))
  (declare (ignorable this))
  (let (_sensorFeatureFactory _gameFeatureFactory _gameConfigurationSingleton _gameConfigurationCentral _multipleList)
  (declare (ignorable _sensorFeatureFactory _gameFeatureFactory _gameConfigurationSingleton _gameConfigurationCentral _multipleList))
    (block jreturn
        (setf _sensorFeatureFactory (SensorFeatureFactory.jm_getInstance_0))
        (setf _gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
        (setf _gameConfigurationSingleton (GameConfigurationSingleton.jm_getInstance_0))
        (setf _gameConfigurationCentral (GameConfigurationCentral.jm_getInstance_0))
        (jm_add_1 _gameConfigurationSingleton (slot-value _gameConfigurationCentral 'f_VIBRATION))
        (jm_add_1 _gameConfigurationSingleton (slot-value _gameConfigurationCentral 'f_ORIENTATION))
        (jm_add_1 _gameConfigurationSingleton (slot-value _gameConfigurationCentral 'f_SPEED))
        (setf _multipleList (BasicArrayListD.jnew_0))
        (jm_add_1 _multipleList (slot-value _gameFeatureFactory 'f_SOUND))
        (jm_add_1 _multipleList (slot-value _gameFeatureFactory 'f_SCREEN_SHAKE))
        (jm_add_2 (GameFeatureChoiceGroups.jm_getMultipleInstance_0) (JR.lexicalField this 'f_GRAPHICS_OPTIONS) _multipleList))))
(JR.inheritStatics "GDGameGameFeatures" "InitInterface")


(JR.classPackage "GDGameGameFeatures" "org.allbinary.game.configuration")

