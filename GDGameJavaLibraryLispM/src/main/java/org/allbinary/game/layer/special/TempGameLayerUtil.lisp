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
;;;; package org.allbinary.game.layer.special

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TempGameLayerUtil (JObject)
  ((f_gameLayerArray :initform nil)))

(defvar TempGameLayerUtil.jcell_instance :jnone)
(defun TempGameLayerUtil.jstatic_instance ()
  (when (eq TempGameLayerUtil.jcell_instance :jnone) (setf TempGameLayerUtil.jcell_instance (TempGameLayerUtil.jnew_0)))
  TempGameLayerUtil.jcell_instance)
(defun (setf TempGameLayerUtil.jstatic_instance) (value) (setf TempGameLayerUtil.jcell_instance value))

(defun TempGameLayerUtil.jnew_0 ()
  (let ((this (make-instance 'TempGameLayerUtil)))
    (TempGameLayerUtil.jinit_0 this)
    this))

(defun TempGameLayerUtil.jinit_0 (this)
    (setf (slot-value this 'f_gameLayerArray) (JR.newArray nil 5))
  this)

    
(defun TempGameLayerUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TempGameLayerUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this TempGameLayerUtil))
  (declare (ignorable this))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index 5) do
                (block jcontinue
            (setf (aref (JR.lexicalField this 'f_gameLayerArray) _index) nil))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_clear2_0) (defgeneric jm_clear2_0 (this)))
(defmethod jm_clear2_0 ((this TempGameLayerUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 this))))


(JR.classPackage "TempGameLayerUtil" "org.allbinary.game.layer.special")

