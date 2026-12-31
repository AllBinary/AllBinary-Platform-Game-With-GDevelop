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
;;;; package org.microemu.app

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass NativeBareMain (JObject)
  ())

(defun NativeBareMain.jnew_0 ()
  (let ((this (make-instance 'NativeBareMain)))
    (NativeBareMain.jinit_0 this)
    this))

(defun NativeBareMain.jinit_0 (this)
  this)

    
(defun NativeBareMain.jm_main_1 (_args)
  (declare (ignorable _args))
  (let ()
    (block jreturn
        (BareMain.jm_main2_7 _args "GDGameDesktopMIDlet" "/gd_icon.ico" 1280 720 nil nil))))


(JR.classPackage "NativeBareMain" "org.microemu.app")

