;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
(defclass GDPreview (JObject)
  ())

(defvar GDPreview.jcell_service :jnone)
(defun GDPreview.jstatic_service ()
  (when (eq GDPreview.jcell_service :jnone) (setf GDPreview.jcell_service (GDPreview.jnew_0)))
  GDPreview.jcell_service)
(defun (setf GDPreview.jstatic_service) (value) (setf GDPreview.jcell_service value))

(defun GDPreview.jnew_0 ()
  (let ((this (make-instance 'GDPreview)))
    (GDPreview.jinit_0 this)
    this))

(defun GDPreview.jinit_0 (this)
  this)

    
(defun GDPreview.jm_install_1 (_service)
  (declare (ignorable _service))
  (let ()
    (block jreturn
        (setf (GDPreview.jstatic_service) _service))))

    
(defun GDPreview.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDPreview.jstatic_service)))))

    
(unless (fboundp 'jm_load_1) (defgeneric jm_load_1 (this p1)))
(defmethod jm_load_1 ((this GDPreview) _path)
  (declare (ignorable this _path))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_show_0) (defgeneric jm_show_0 (this)))
(defmethod jm_show_0 ((this GDPreview))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_show_2) (defgeneric jm_show_2 (this p1 p2)))
(defmethod jm_show_2 ((this GDPreview) _path _text)
  (declare (ignorable this _path _text))
  (let ()
    (block jreturn nil)))


(JR.classPackage "GDPreview" "org.allbinary.game.canvas")

