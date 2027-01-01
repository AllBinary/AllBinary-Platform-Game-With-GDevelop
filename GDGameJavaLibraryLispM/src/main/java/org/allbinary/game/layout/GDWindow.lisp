;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Host capability to ask before the window of the program closes. A host without it closes at once. 
(defclass GDWindow (JObject)
  ())

(defvar GDWindow.jcell_instance :jnone)
(defun GDWindow.jstatic_instance ()
  (when (eq GDWindow.jcell_instance :jnone) (setf GDWindow.jcell_instance (GDWindow.jnew_0)))
  GDWindow.jcell_instance)
(defun (setf GDWindow.jstatic_instance) (value) (setf GDWindow.jcell_instance value))

(defun GDWindow.jnew_0 ()
  (let ((this (make-instance 'GDWindow)))
    (GDWindow.jinit_0 this)
    this))

(defun GDWindow.jinit_0 (this)
  this)

    
(defun GDWindow.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDWindow.jstatic_instance)))))

    
(defun GDWindow.jm_install_1 (_window)
  (declare (ignorable _window))
  (let ()
    (block jreturn
        (setf (GDWindow.jstatic_instance) _window))))

    
(unless (fboundp 'jm_watchClose_0) (defgeneric jm_watchClose_0 (this)))
(defmethod jm_watchClose_0 ((this GDWindow))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_close_0) (defgeneric jm_close_0 (this)))
(defmethod jm_close_0 ((this GDWindow))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))


(JR.classPackage "GDWindow" "org.allbinary.game.layout")

