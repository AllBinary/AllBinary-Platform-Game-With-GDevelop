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
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDObjectFactory (JObject)
  ())

(defun GDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GDObjectFactory)))
    (GDObjectFactory.jinit_0 this)
    this))

(defun GDObjectFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "GDObjectFactory" "org.allbinary.game.layout")

