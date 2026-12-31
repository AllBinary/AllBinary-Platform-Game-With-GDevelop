;;;; 
;;;; GDevelop to AllBinary Core 
;;;; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
;;;; reserved. This project is released under the MIT License.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.gdevelop.extensions.builtin.sprite

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDParticleSystemParticleEmitterObject (GDObject)
  ())

    
(defun GDParticleSystemParticleEmitterObject.jnew_2 (_type _jsonObject)
  (declare (ignorable _type _jsonObject))
  (let ((this (make-instance 'GDParticleSystemParticleEmitterObject)))
    (GDParticleSystemParticleEmitterObject.jinit_2 this _type _jsonObject)
    this))

(defun GDParticleSystemParticleEmitterObject.jinit_2 (this _type _jsonObject)
  (declare (ignorable this _type _jsonObject))
  (let (_projectStrings)
  (declare (ignorable _projectStrings))
    (block jreturn
        (progn (JR.superInit "GDObject" 2 this _type _jsonObject) nil)
        (setf _projectStrings (GDProjectStrings.jm_getInstance_0))))
  this)
(JR.inheritStatics "GDParticleSystemParticleEmitterObject" "GDObject")


(JR.classPackage "GDParticleSystemParticleEmitterObject" "org.allbinary.gdevelop.extensions.builtin.sprite")

