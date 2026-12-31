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

(defclass GDNodeUtil (JObject)
  ((f_NULL_GDNODE :initform nil)
   (f_gdNodesList :initform nil)))

(defvar GDNodeUtil.jcell_instance :jnone)
(defun GDNodeUtil.jstatic_instance ()
  (when (eq GDNodeUtil.jcell_instance :jnone) (setf GDNodeUtil.jcell_instance (GDNodeUtil.jnew_0)))
  GDNodeUtil.jcell_instance)
(defun (setf GDNodeUtil.jstatic_instance) (value) (setf GDNodeUtil.jcell_instance value))

(defun GDNodeUtil.jnew_0 ()
  (let ((this (make-instance 'GDNodeUtil)))
    (GDNodeUtil.jinit_0 this)
    this))

(defun GDNodeUtil.jinit_0 (this)
    (setf (slot-value this 'f_NULL_GDNODE) (GDNode.jnew_1 (Integer.jstatic_MIN_VALUE)))
    (setf (slot-value this 'f_gdNodesList) (BasicArrayListD.jnew_0))
  this)

    
(defun GDNodeUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDNodeUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getOrCreateInstance_1) (defgeneric jm_getOrCreateInstance_1 (this p1)))
(defmethod jm_getOrCreateInstance_1 ((this GDNodeUtil) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (block jbreak (loop while (> _index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_gdNodesList)) 1))) do
                (block jcontinue
            (jm_add_1 (JR.lexicalField this 'f_gdNodesList) (GDNodes.jnew_0)))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_gdNodesList) _index)))))


(JR.classPackage "GDNodeUtil" "org.allbinary.game.layout")

