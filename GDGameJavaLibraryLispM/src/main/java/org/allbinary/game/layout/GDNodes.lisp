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

(defclass GDNodes (JObject)
  ((f_runnableList :initform nil)))

(defun GDNodes.jnew_0 ()
  (let ((this (make-instance 'GDNodes)))
    (GDNodes.jinit_0 this)
    this))

(defun GDNodes.jinit_0 (this)
    (setf (slot-value this 'f_runnableList) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this GDNodes))
  (declare (ignorable this))
  (let (_gdNode _size2 _index)
  (declare (ignorable _gdNode _size2 _index))
    (block jreturn
        (setf _gdNode nil)
        (setf _size2 (jm_size_0 (JR.lexicalField this 'f_runnableList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size2) do
                (block jcontinue
            (setf _gdNode (jm_get_1 (JR.lexicalField this 'f_runnableList) _index))
            (jm_run_0 (slot-value _gdNode 'f_currentRunnable)))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDNodes))
  (declare (ignorable this))
  (let (_gdNode _size2 _index)
  (declare (ignorable _gdNode _size2 _index))
    (block jreturn
        (setf _gdNode nil)
        (setf _size2 (jm_size_0 (JR.lexicalField this 'f_runnableList)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size2) do
                (block jcontinue
            (setf _gdNode (jm_get_1 (JR.lexicalField this 'f_runnableList) _index))
            (setf (slot-value _gdNode 'f_currentRunnable) (NullRunnable.jm_getInstance_0)))
                (setf _index (JR.i32 (+ _index 1)))))))))


(JR.classPackage "GDNodes" "org.allbinary.game.layout")

