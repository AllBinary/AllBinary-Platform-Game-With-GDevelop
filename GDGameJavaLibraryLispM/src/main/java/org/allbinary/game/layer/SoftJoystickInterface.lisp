;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass SoftJoystickInterface (JObject)
  ())

(defun SoftJoystickInterface.jnew_0 ()
  (let ((this (make-instance 'SoftJoystickInterface)))
    (SoftJoystickInterface.jinit_0 this)
    this))

(defun SoftJoystickInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setId_1) (defgeneric jm_setId_1 (this p1)))
(defmethod jm_setId_1 ((this SoftJoystickInterface) _id)
  (declare (ignorable this _id))
  (error (JR.newException "AbstractMethodError" "setId")))

    
(unless (fboundp 'jm_getId_0) (defgeneric jm_getId_0 (this)))
(defmethod jm_getId_0 ((this SoftJoystickInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getId")))

    
(unless (fboundp 'jm_setPoint_1) (defgeneric jm_setPoint_1 (this p1)))
(defmethod jm_setPoint_1 ((this SoftJoystickInterface) _point)
  (declare (ignorable this _point))
  (error (JR.newException "AbstractMethodError" "setPoint")))

    
(unless (fboundp 'jm_getPoint_0) (defgeneric jm_getPoint_0 (this)))
(defmethod jm_getPoint_0 ((this SoftJoystickInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getPoint")))

    
(unless (fboundp 'jm_setStickForceX_1) (defgeneric jm_setStickForceX_1 (this p1)))
(defmethod jm_setStickForceX_1 ((this SoftJoystickInterface) _stickForceX)
  (declare (ignorable this _stickForceX))
  (error (JR.newException "AbstractMethodError" "setStickForceX")))

    
(unless (fboundp 'jm_setStickForceY_1) (defgeneric jm_setStickForceY_1 (this p1)))
(defmethod jm_setStickForceY_1 ((this SoftJoystickInterface) _stickForceY)
  (declare (ignorable this _stickForceY))
  (error (JR.newException "AbstractMethodError" "setStickForceY")))

    
(unless (fboundp 'jm_StickForceX_0) (defgeneric jm_StickForceX_0 (this)))
(defmethod jm_StickForceX_0 ((this SoftJoystickInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "StickForceX")))

    
(unless (fboundp 'jm_StickForceY_0) (defgeneric jm_StickForceY_0 (this)))
(defmethod jm_StickForceY_0 ((this SoftJoystickInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "StickForceY")))


(JR.classPackage "SoftJoystickInterface" "org.allbinary.game.layer")

