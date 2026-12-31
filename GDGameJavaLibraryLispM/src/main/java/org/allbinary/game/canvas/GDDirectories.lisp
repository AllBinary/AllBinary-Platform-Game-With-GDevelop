;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Host capability for the synchronous, single-directory GDevelop action. 
(defclass GDDirectories (JObject)
  ())

(defvar GDDirectories.jcell_OK :jnone)
(defun GDDirectories.jstatic_OK ()
  (when (eq GDDirectories.jcell_OK :jnone) (setf GDDirectories.jcell_OK "ok"))
  GDDirectories.jcell_OK)
(defun (setf GDDirectories.jstatic_OK) (value) (setf GDDirectories.jcell_OK value))

(defvar GDDirectories.jcell_ERROR :jnone)
(defun GDDirectories.jstatic_ERROR ()
  (when (eq GDDirectories.jcell_ERROR :jnone) (setf GDDirectories.jcell_ERROR "error"))
  GDDirectories.jcell_ERROR)
(defun (setf GDDirectories.jstatic_ERROR) (value) (setf GDDirectories.jcell_ERROR value))

(defvar GDDirectories.jcell_service :jnone)
(defun GDDirectories.jstatic_service ()
  (when (eq GDDirectories.jcell_service :jnone) (setf GDDirectories.jcell_service (GDDirectories.jnew_0)))
  GDDirectories.jcell_service)
(defun (setf GDDirectories.jstatic_service) (value) (setf GDDirectories.jcell_service value))

(defun GDDirectories.jnew_0 ()
  (let ((this (make-instance 'GDDirectories)))
    (GDDirectories.jinit_0 this)
    this))

(defun GDDirectories.jinit_0 (this)
  this)

    
(defun GDDirectories.jm_install_1 (_service)
  (declare (ignorable _service))
  (let ()
    (block jreturn
        (setf (GDDirectories.jstatic_service) _service))))

    
(defun GDDirectories.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDDirectories.jstatic_service)))))

    
(unless (fboundp 'jm_desktopPath_0) (defgeneric jm_desktopPath_0 (this)))
(defmethod jm_desktopPath_0 ((this GDDirectories))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (FileSystem.jm_DesktopPath_0)))))

    
(unless (fboundp 'jm_documentsPath_0) (defgeneric jm_documentsPath_0 (this)))
(defmethod jm_documentsPath_0 ((this GDDirectories))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn ""))))

    
(unless (fboundp 'jm_makeDirectory_1) (defgeneric jm_makeDirectory_1 (this p1)))
(defmethod jm_makeDirectory_1 ((this GDDirectories) _path)
  (declare (ignorable this _path))
  (let ()
    (block jreturn
        (return-from jreturn nil))))


(JR.classPackage "GDDirectories" "org.allbinary.game.canvas")

