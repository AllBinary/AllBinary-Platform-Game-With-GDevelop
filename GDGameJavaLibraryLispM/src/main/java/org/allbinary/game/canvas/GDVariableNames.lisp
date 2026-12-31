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
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDVariableNames (JObject)
  ())

(defun GDVariableNames.jnew_0 ()
  (let ((this (make-instance 'GDVariableNames)))
    (GDVariableNames.jinit_0 this)
    this))

(defun GDVariableNames.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getVariableByName_1) (defgeneric jm_getVariableByName_1 (this p1)))
(defmethod jm_getVariableByName_1 ((this GDVariableNames) _name)
  (declare (ignorable this _name))
  (error (JR.newException "AbstractMethodError" "getVariableByName")))

    
(unless (fboundp 'jm_setVariableByName_2) (defgeneric jm_setVariableByName_2 (this p1 p2)))
(defmethod jm_setVariableByName_2 ((this GDVariableNames) _name _value)
  (declare (ignorable this _name _value))
  (error (JR.newException "AbstractMethodError" "setVariableByName")))


(JR.classPackage "GDVariableNames" "org.allbinary.game.canvas")

