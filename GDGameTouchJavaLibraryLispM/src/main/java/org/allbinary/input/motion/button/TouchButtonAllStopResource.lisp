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
;;;; package org.allbinary.input.motion.button

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TouchButtonAllStopResource (JObject)
  ())

(defvar TouchButtonAllStopResource.jcell_RESOURCE :jnone)
(defun TouchButtonAllStopResource.jstatic_RESOURCE ()
  (when (eq TouchButtonAllStopResource.jcell_RESOURCE :jnone) (setf TouchButtonAllStopResource.jcell_RESOURCE "/touch_button_all_stop_64_by_64.png"))
  TouchButtonAllStopResource.jcell_RESOURCE)
(defun (setf TouchButtonAllStopResource.jstatic_RESOURCE) (value) (setf TouchButtonAllStopResource.jcell_RESOURCE value))

(defun TouchButtonAllStopResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonAllStopResource)))
    (TouchButtonAllStopResource.jinit_0 this)
    this))

(defun TouchButtonAllStopResource.jinit_0 (this)
  this)


(JR.classPackage "TouchButtonAllStopResource" "org.allbinary.input.motion.button")

