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
;;;; package org.allbinary.game.gd.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameGameInputMappingFactory (JObject)
  ((f_gameInputMappingArray :initform nil)))

(defvar GDGameGameInputMappingFactory.jcell_SINGLETON :jnone)
(defun GDGameGameInputMappingFactory.jstatic_SINGLETON ()
  (when (eq GDGameGameInputMappingFactory.jcell_SINGLETON :jnone) (setf GDGameGameInputMappingFactory.jcell_SINGLETON (GDGameGameInputMappingFactory.jnew_0)))
  GDGameGameInputMappingFactory.jcell_SINGLETON)
(defun (setf GDGameGameInputMappingFactory.jstatic_SINGLETON) (value) (setf GDGameGameInputMappingFactory.jcell_SINGLETON value))

    
(defun GDGameGameInputMappingFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDGameGameInputMappingFactory.jstatic_SINGLETON)))))

    
(defun GDGameGameInputMappingFactory.jnew_0 ()
  (let ((this (make-instance 'GDGameGameInputMappingFactory)))
    (GDGameGameInputMappingFactory.jinit_0 this)
    this))

(defun GDGameGameInputMappingFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_gameInputMappingArray) (JR.newArray nil 7))
  (let (_gameKeyFactory)
  (declare (ignorable _gameKeyFactory))
    (block jreturn
        (setf _gameKeyFactory (GameKeyFactory.jm_getInstance_0))
        (setf (aref (JR.lexicalField this 'f_gameInputMappingArray) 0) (GameInputMapping.jnew_2 "Fire" (slot-value _gameKeyFactory 'f_KEY_NUM1)))
        (setf (aref (JR.lexicalField this 'f_gameInputMappingArray) 1) (GameInputMapping.jnew_2 "Up" (slot-value _gameKeyFactory 'f_UP)))
        (setf (aref (JR.lexicalField this 'f_gameInputMappingArray) 2) (GameInputMapping.jnew_2 "Left" (slot-value _gameKeyFactory 'f_LEFT)))
        (setf (aref (JR.lexicalField this 'f_gameInputMappingArray) 3) (GameInputMapping.jnew_2 "Right" (slot-value _gameKeyFactory 'f_RIGHT)))
        (setf (aref (JR.lexicalField this 'f_gameInputMappingArray) 4) (GameInputMapping.jnew_2 "Down" (slot-value _gameKeyFactory 'f_DOWN)))
        (setf (aref (JR.lexicalField this 'f_gameInputMappingArray) 5) (GameInputMapping.jnew_2 "Zoom Out" (slot-value _gameKeyFactory 'f_KEY_NUM3)))
        (setf (aref (JR.lexicalField this 'f_gameInputMappingArray) 6) (GameInputMapping.jnew_2 "Zoom In" (slot-value _gameKeyFactory 'f_KEY_NUM0)))))
  this)

    
(unless (fboundp 'jm_get_0) (defgeneric jm_get_0 (this)))
(defmethod jm_get_0 ((this GDGameGameInputMappingFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_gameInputMappingArray)))))


(JR.classPackage "GDGameGameInputMappingFactory" "org.allbinary.game.gd.input")

