;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
(defclass GDProjectEditor (JObject)
  ())

(defvar GDProjectEditor.jcell_service :jnone)
(defun GDProjectEditor.jstatic_service ()
  (when (eq GDProjectEditor.jcell_service :jnone) (setf GDProjectEditor.jcell_service (GDProjectEditor.jnew_0)))
  GDProjectEditor.jcell_service)
(defun (setf GDProjectEditor.jstatic_service) (value) (setf GDProjectEditor.jcell_service value))

(defun GDProjectEditor.jnew_0 ()
  (let ((this (make-instance 'GDProjectEditor)))
    (GDProjectEditor.jinit_0 this)
    this))

(defun GDProjectEditor.jinit_0 (this)
  this)

    
(defun GDProjectEditor.jm_install_1 (_service)
  (declare (ignorable _service))
  (let ()
    (block jreturn
        (setf (GDProjectEditor.jstatic_service) _service))))

    
(defun GDProjectEditor.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDProjectEditor.jstatic_service)))))

    
(unless (fboundp 'jm_run_2) (defgeneric jm_run_2 (this p1 p2)))
(defmethod jm_run_2 ((this GDProjectEditor) _command _argument)
  (declare (ignorable this _command _argument))
  (let ()
    (block jreturn
        (return-from jreturn ""))))

    
(unless (fboundp 'jm_text_3) (defgeneric jm_text_3 (this p1 p2 p3)))
(defmethod jm_text_3 ((this GDProjectEditor) _part _row _key)
  (declare (ignorable this _part _row _key))
  (let ()
    (block jreturn
        (return-from jreturn ""))))

    
(unless (fboundp 'jm_number_3) (defgeneric jm_number_3 (this p1 p2 p3)))
(defmethod jm_number_3 ((this GDProjectEditor) _part _row _key)
  (declare (ignorable this _part _row _key))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_mayClose_0) (defgeneric jm_mayClose_0 (this)))
(defmethod jm_mayClose_0 ((this GDProjectEditor))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_paintPart_6) (defgeneric jm_paintPart_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_paintPart_6 ((this GDProjectEditor) _graphics _part _x _y _width _height)
  (declare (ignorable this _graphics _part _x _y _width _height))
  (let ()
    (block jreturn nil)))


(JR.classPackage "GDProjectEditor" "org.allbinary.game.canvas")

