;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
(defclass GDTextInputFocus (JObject)
  ())

(defvar GDTextInputFocus.jcell_KEY_NONE :jnone)
(defun GDTextInputFocus.jstatic_KEY_NONE ()
  (when (eq GDTextInputFocus.jcell_KEY_NONE :jnone) (setf GDTextInputFocus.jcell_KEY_NONE 0))
  GDTextInputFocus.jcell_KEY_NONE)
(defun (setf GDTextInputFocus.jstatic_KEY_NONE) (value) (setf GDTextInputFocus.jcell_KEY_NONE value))

(defvar GDTextInputFocus.jcell_KEY_BACKSPACE :jnone)
(defun GDTextInputFocus.jstatic_KEY_BACKSPACE ()
  (when (eq GDTextInputFocus.jcell_KEY_BACKSPACE :jnone) (setf GDTextInputFocus.jcell_KEY_BACKSPACE 1))
  GDTextInputFocus.jcell_KEY_BACKSPACE)
(defun (setf GDTextInputFocus.jstatic_KEY_BACKSPACE) (value) (setf GDTextInputFocus.jcell_KEY_BACKSPACE value))

(defvar GDTextInputFocus.jcell_KEY_DELETE :jnone)
(defun GDTextInputFocus.jstatic_KEY_DELETE ()
  (when (eq GDTextInputFocus.jcell_KEY_DELETE :jnone) (setf GDTextInputFocus.jcell_KEY_DELETE 2))
  GDTextInputFocus.jcell_KEY_DELETE)
(defun (setf GDTextInputFocus.jstatic_KEY_DELETE) (value) (setf GDTextInputFocus.jcell_KEY_DELETE value))

(defvar GDTextInputFocus.jcell_KEY_LEFT :jnone)
(defun GDTextInputFocus.jstatic_KEY_LEFT ()
  (when (eq GDTextInputFocus.jcell_KEY_LEFT :jnone) (setf GDTextInputFocus.jcell_KEY_LEFT 3))
  GDTextInputFocus.jcell_KEY_LEFT)
(defun (setf GDTextInputFocus.jstatic_KEY_LEFT) (value) (setf GDTextInputFocus.jcell_KEY_LEFT value))

(defvar GDTextInputFocus.jcell_KEY_RIGHT :jnone)
(defun GDTextInputFocus.jstatic_KEY_RIGHT ()
  (when (eq GDTextInputFocus.jcell_KEY_RIGHT :jnone) (setf GDTextInputFocus.jcell_KEY_RIGHT 4))
  GDTextInputFocus.jcell_KEY_RIGHT)
(defun (setf GDTextInputFocus.jstatic_KEY_RIGHT) (value) (setf GDTextInputFocus.jcell_KEY_RIGHT value))

(defvar GDTextInputFocus.jcell_KEY_HOME :jnone)
(defun GDTextInputFocus.jstatic_KEY_HOME ()
  (when (eq GDTextInputFocus.jcell_KEY_HOME :jnone) (setf GDTextInputFocus.jcell_KEY_HOME 5))
  GDTextInputFocus.jcell_KEY_HOME)
(defun (setf GDTextInputFocus.jstatic_KEY_HOME) (value) (setf GDTextInputFocus.jcell_KEY_HOME value))

(defvar GDTextInputFocus.jcell_KEY_END :jnone)
(defun GDTextInputFocus.jstatic_KEY_END ()
  (when (eq GDTextInputFocus.jcell_KEY_END :jnone) (setf GDTextInputFocus.jcell_KEY_END 6))
  GDTextInputFocus.jcell_KEY_END)
(defun (setf GDTextInputFocus.jstatic_KEY_END) (value) (setf GDTextInputFocus.jcell_KEY_END value))

(defvar GDTextInputFocus.jcell_KEY_ENTER :jnone)
(defun GDTextInputFocus.jstatic_KEY_ENTER ()
  (when (eq GDTextInputFocus.jcell_KEY_ENTER :jnone) (setf GDTextInputFocus.jcell_KEY_ENTER 7))
  GDTextInputFocus.jcell_KEY_ENTER)
(defun (setf GDTextInputFocus.jstatic_KEY_ENTER) (value) (setf GDTextInputFocus.jcell_KEY_ENTER value))

(defvar GDTextInputFocus.jcell_KEY_ESCAPE :jnone)
(defun GDTextInputFocus.jstatic_KEY_ESCAPE ()
  (when (eq GDTextInputFocus.jcell_KEY_ESCAPE :jnone) (setf GDTextInputFocus.jcell_KEY_ESCAPE 8))
  GDTextInputFocus.jcell_KEY_ESCAPE)
(defun (setf GDTextInputFocus.jstatic_KEY_ESCAPE) (value) (setf GDTextInputFocus.jcell_KEY_ESCAPE value))

(defvar GDTextInputFocus.jcell_service :jnone)
(defun GDTextInputFocus.jstatic_service ()
  (when (eq GDTextInputFocus.jcell_service :jnone) (setf GDTextInputFocus.jcell_service (GDTextInputFocus.jnew_0)))
  GDTextInputFocus.jcell_service)
(defun (setf GDTextInputFocus.jstatic_service) (value) (setf GDTextInputFocus.jcell_service value))

(defun GDTextInputFocus.jnew_0 ()
  (let ((this (make-instance 'GDTextInputFocus)))
    (GDTextInputFocus.jinit_0 this)
    this))

(defun GDTextInputFocus.jinit_0 (this)
  this)

    
(defun GDTextInputFocus.jm_install_1 (_service)
  (declare (ignorable _service))
  (let ()
    (block jreturn
        (setf (GDTextInputFocus.jstatic_service) _service))))

    
(defun GDTextInputFocus.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDTextInputFocus.jstatic_service)))))

    
(unless (fboundp 'jm_focus_1) (defgeneric jm_focus_1 (this p1)))
(defmethod jm_focus_1 ((this GDTextInputFocus) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (jm_setFocus_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _layer)) t))))

    
(unless (fboundp 'jm_click_2) (defgeneric jm_click_2 (this p1 p2)))
(defmethod jm_click_2 ((this GDTextInputFocus) _layer _inside)
  (declare (ignorable this _layer _inside))
  (let ()
    (block jreturn
        (jm_setFocus_1 (jm_getAnimationBehavior_0 (jm_getDimensionalBehavior_0 _layer)) _inside))))

    
(unless (fboundp 'jm_submissions_1) (defgeneric jm_submissions_1 (this p1)))
(defmethod jm_submissions_1 ((this GDTextInputFocus) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_press_2) (defgeneric jm_press_2 (this p1 p2)))
(defmethod jm_press_2 ((this GDTextInputFocus) _layer _x)
  (declare (ignorable this _layer _x))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_key_4) (defgeneric jm_key_4 (this p1 p2 p3 p4)))
(defmethod jm_key_4 ((this GDTextInputFocus) _key _character _isShift _isControl)
  (declare (ignorable this _key _character _isShift _isControl))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_copy_1) (defgeneric jm_copy_1 (this p1)))
(defmethod jm_copy_1 ((this GDTextInputFocus) _isCut)
  (declare (ignorable this _isCut))
  (let ()
    (block jreturn
        (return-from jreturn ""))))

    
(unless (fboundp 'jm_paste_1) (defgeneric jm_paste_1 (this p1)))
(defmethod jm_paste_1 ((this GDTextInputFocus) _text)
  (declare (ignorable this _text))
  (let ()
    (block jreturn
        (return-from jreturn nil))))


(JR.classPackage "GDTextInputFocus" "org.allbinary.game.canvas")

