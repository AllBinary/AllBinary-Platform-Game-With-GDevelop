;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDPointer (JObject)
  ((f_visible :initform nil)
   (f_latestButton :initform 0)
   (f_rightPresses :initform 0)))

(defvar GDPointer.jcell_instance :jnone)
(defun GDPointer.jstatic_instance ()
  (when (eq GDPointer.jcell_instance :jnone) (setf GDPointer.jcell_instance (GDPointer.jnew_0)))
  GDPointer.jcell_instance)
(defun (setf GDPointer.jstatic_instance) (value) (setf GDPointer.jcell_instance value))

(defun GDPointer.jnew_0 ()
  (let ((this (make-instance 'GDPointer)))
    (GDPointer.jinit_0 this)
    this))

(defun GDPointer.jinit_0 (this)
    (setf (slot-value this 'f_visible) t)
    (setf (slot-value this 'f_latestButton) 1)
    
  this)

    
(unless (fboundp 'jm_watchButtons_0) (defgeneric jm_watchButtons_0 (this)))
(defmethod jm_watchButtons_0 ((this GDPointer))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_recordButton_1) (defgeneric jm_recordButton_1 (this p1)))
(defmethod jm_recordButton_1 ((this GDPointer) _button)
  (declare (ignorable this _button))
  (let ()
    (block jreturn
        (if (= _button 3)
            (progn
            (setf (JR.lexicalField this 'f_rightPresses) (JR.i32 (+ (JR.lexicalField this 'f_rightPresses) 1)))))
        (setf (JR.lexicalField this 'f_latestButton) _button))))

    
(unless (fboundp 'jm_rightPresses_0) (defgeneric jm_rightPresses_0 (this)))
(defmethod jm_rightPresses_0 ((this GDPointer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_rightPresses)))))

    
(unless (fboundp 'jm_latestButton_0) (defgeneric jm_latestButton_0 (this)))
(defmethod jm_latestButton_0 ((this GDPointer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_latestButton)))))

    
(defun GDPointer.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDPointer.jstatic_instance)))))

    
(defun GDPointer.jm_install_1 (_pointer)
  (declare (ignorable _pointer))
  (let ()
    (block jreturn
        (setf (GDPointer.jstatic_instance) _pointer))))

    
(unless (fboundp 'jm_setVisible_1) (defgeneric jm_setVisible_1 (this p1)))
(defmethod jm_setVisible_1 ((this GDPointer) _show)
  (declare (ignorable this _show))
  (let ()
    (block jreturn
        (if (not (eq (JR.lexicalField this 'f_visible) _show))
            (progn
            (setf (JR.lexicalField this 'f_visible) _show)
            (jm_updateCursor_1 this _show))))))

    
(unless (fboundp 'jm_updateCursor_1) (defgeneric jm_updateCursor_1 (this p1)))
(defmethod jm_updateCursor_1 ((this GDPointer) _show)
  (declare (ignorable this _show))
  (let ()
    (block jreturn nil)))


(JR.classPackage "GDPointer" "org.allbinary.game.layout")

