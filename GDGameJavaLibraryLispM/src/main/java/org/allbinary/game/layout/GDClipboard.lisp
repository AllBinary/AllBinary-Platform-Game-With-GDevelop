;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
(defclass GDClipboard (JObject)
  ())

(defvar GDClipboard.jcell_instance :jnone)
(defun GDClipboard.jstatic_instance ()
  (when (eq GDClipboard.jcell_instance :jnone) (setf GDClipboard.jcell_instance (GDClipboard.jnew_0)))
  GDClipboard.jcell_instance)
(defun (setf GDClipboard.jstatic_instance) (value) (setf GDClipboard.jcell_instance value))

(defun GDClipboard.jnew_0 ()
  (let ((this (make-instance 'GDClipboard)))
    (GDClipboard.jinit_0 this)
    this))

(defun GDClipboard.jinit_0 (this)
  this)

    
(defun GDClipboard.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDClipboard.jstatic_instance)))))

    
(defun GDClipboard.jm_install_1 (_clipboard)
  (declare (ignorable _clipboard))
  (let ()
    (block jreturn
        (setf (GDClipboard.jstatic_instance) _clipboard))))

    
(unless (fboundp 'jm_watchPaste_0) (defgeneric jm_watchPaste_0 (this)))
(defmethod jm_watchPaste_0 ((this GDClipboard))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))


(JR.classPackage "GDClipboard" "org.allbinary.game.layout")

