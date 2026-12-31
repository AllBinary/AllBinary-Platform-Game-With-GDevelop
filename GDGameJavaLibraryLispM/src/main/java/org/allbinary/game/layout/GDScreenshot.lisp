;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Capture the game's published frame through the current rendering backend. 
(defclass GDScreenshot (JObject)
  ())

(defvar GDScreenshot.jcell_backend :jnone)
(defun GDScreenshot.jstatic_backend ()
  (when (eq GDScreenshot.jcell_backend :jnone) (setf GDScreenshot.jcell_backend (GDScreenshot.jnew_0)))
  GDScreenshot.jcell_backend)
(defun (setf GDScreenshot.jstatic_backend) (value) (setf GDScreenshot.jcell_backend value))

(defun GDScreenshot.jnew_0 ()
  (let ((this (make-instance 'GDScreenshot)))
    (GDScreenshot.jinit_0 this)
    this))

(defun GDScreenshot.jinit_0 (this)
  this)

    
(defun GDScreenshot.jm_install_1 (_service)
  (declare (ignorable _service))
  (let ()
    (block jreturn
        (setf (GDScreenshot.jstatic_backend) _service))))

    
(defun GDScreenshot.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDScreenshot.jstatic_backend)))))

    
(unless (fboundp 'jm_desktopPath_0) (defgeneric jm_desktopPath_0 (this)))
(defmethod jm_desktopPath_0 ((this GDScreenshot))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getPath_0 (File.jnew_2 (System.jm_getProperty_1 "user.home") "Desktop"))))))

    
(unless (fboundp 'jm_save_1) (defgeneric jm_save_1 (this p1)))
(defmethod jm_save_1 ((this GDScreenshot) _filename)
  (declare (ignorable this _filename))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "UnsupportedOperationException" "No screenshot backend installed")))))


(JR.classPackage "GDScreenshot" "org.allbinary.game.layout")

