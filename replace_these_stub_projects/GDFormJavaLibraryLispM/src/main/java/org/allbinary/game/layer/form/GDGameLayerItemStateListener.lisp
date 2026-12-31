;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameLayerItemStateListener (JObject)
  ())

(defun GDGameLayerItemStateListener.jnew_0 ()
  (let ((this (make-instance 'GDGameLayerItemStateListener)))
    (GDGameLayerItemStateListener.jinit_0 this)
    this))

(defun GDGameLayerItemStateListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_itemStateChanged_1) (defgeneric jm_itemStateChanged_1 (this p1)))
(defmethod jm_itemStateChanged_1 ((this GDGameLayerItemStateListener) _gameLayerAsItem)
  (declare (ignorable this _gameLayerAsItem))
  (error (JR.newException "AbstractMethodError" "itemStateChanged")))


(JR.classPackage "GDGameLayerItemStateListener" "org.allbinary.game.layer.form")

