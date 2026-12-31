;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
(defclass GDRelativePointer (JObject)
  ((f_active :initform nil)
   (f_contact :initform nil)
   (f_releaseWithContact :initform nil)
   (f_contactId :initform 0)
   (f_x :initform 0)
   (f_y :initform 0)
   (f_sampled :initform nil)
   (f_dx :initform 0.0d0)
   (f_dy :initform 0.0d0)
   (f_touchSpeed :initform 0.0d0)))

(defvar GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED :jnone)
(defun GDRelativePointer.jstatic_DEFAULT_TOUCH_SPEED ()
  (when (eq GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED :jnone) (setf GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED 2.0d0))
  GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED)
(defun (setf GDRelativePointer.jstatic_DEFAULT_TOUCH_SPEED) (value) (setf GDRelativePointer.jcell_DEFAULT_TOUCH_SPEED value))

(defun GDRelativePointer.jnew_0 ()
  (let ((this (make-instance 'GDRelativePointer)))
    (GDRelativePointer.jinit_0 this)
    this))

(defun GDRelativePointer.jinit_0 (this)
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_touchSpeed) (GDRelativePointer.jstatic_DEFAULT_TOUCH_SPEED))
  this)

    
(unless (fboundp 'jm_active_0) (defgeneric jm_active_0 (this)))
(defmethod jm_active_0 ((this GDRelativePointer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_active)))))

    
(unless (fboundp 'jm_request_2) (defgeneric jm_request_2 (this p1 p2)))
(defmethod jm_request_2 ((this GDRelativePointer) _mouseX _mouseY)
  (declare (ignorable this _mouseX _mouseY))
  (let ()
    (block jreturn
        (if (JR.lexicalField this 'f_active)
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_active) t)
        (setf (JR.lexicalField this 'f_releaseWithContact) (JR.lexicalField this 'f_contact))
        (if (not (JR.lexicalField this 'f_contact))
            (progn
            (setf (JR.lexicalField this 'f_x) _mouseX)
            (setf (JR.lexicalField this 'f_y) _mouseY)))
        (setf (JR.lexicalField this 'f_sampled) t)
        (setf (JR.lexicalField this 'f_dx) 0.0d0)
        (setf (JR.lexicalField this 'f_dy) 0.0d0))))

    
(unless (fboundp 'jm_exit_0) (defgeneric jm_exit_0 (this)))
(defmethod jm_exit_0 ((this GDRelativePointer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_active) nil)
        (setf (JR.lexicalField this 'f_releaseWithContact) nil)
        (setf (JR.lexicalField this 'f_dx) 0.0d0)
        (setf (JR.lexicalField this 'f_dy) 0.0d0))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDRelativePointer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_exit_0 this)
        (setf (JR.lexicalField this 'f_contact) nil)
        (setf (JR.lexicalField this 'f_sampled) nil)
        (setf (JR.lexicalField this 'f_touchSpeed) (GDRelativePointer.jstatic_DEFAULT_TOUCH_SPEED)))))

    
(unless (fboundp 'jm_pressed_2) (defgeneric jm_pressed_2 (this p1 p2)))
(defmethod jm_pressed_2 ((this GDRelativePointer) _id _point)
  (declare (ignorable this _id _point))
  (let ()
    (block jreturn
        (if (and (JR.lexicalField this 'f_contact) (/= (JR.lexicalField this 'f_contactId) _id))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_contact) t)
        (setf (JR.lexicalField this 'f_contactId) _id)
        (setf (JR.lexicalField this 'f_x) (jm_getX_0 _point))
        (setf (JR.lexicalField this 'f_y) (jm_getY_0 _point))
        (setf (JR.lexicalField this 'f_sampled) t))))

    
(unless (fboundp 'jm_moved_3) (defgeneric jm_moved_3 (this p1 p2 p3)))
(defmethod jm_moved_3 ((this GDRelativePointer) _id _point _ended)
  (declare (ignorable this _id _point _ended))
  (let ()
    (block jreturn
        (if (or (not (JR.lexicalField this 'f_contact)) (/= _id (JR.lexicalField this 'f_contactId)))
            (progn
            (return-from jreturn)))
        (if (JR.lexicalField this 'f_active)
            (progn
            (setf (JR.lexicalField this 'f_dx) (+ (JR.lexicalField this 'f_dx) (* (coerce (JR.i32 (- (jm_getX_0 _point) (JR.lexicalField this 'f_x))) 'double-float) (JR.lexicalField this 'f_touchSpeed))))
            (setf (JR.lexicalField this 'f_dy) (+ (JR.lexicalField this 'f_dy) (* (coerce (JR.i32 (- (jm_getY_0 _point) (JR.lexicalField this 'f_y))) 'double-float) (JR.lexicalField this 'f_touchSpeed))))))
        (setf (JR.lexicalField this 'f_x) (jm_getX_0 _point))
        (setf (JR.lexicalField this 'f_y) (jm_getY_0 _point))
        (setf (JR.lexicalField this 'f_sampled) t)
        (if _ended
            (progn
            (setf (JR.lexicalField this 'f_contact) nil)
            (if (JR.lexicalField this 'f_releaseWithContact)
                (progn
                (jm_exit_0 this))))))))

    
(unless (fboundp 'jm_hover_2) (defgeneric jm_hover_2 (this p1 p2)))
(defmethod jm_hover_2 ((this GDRelativePointer) _mouseX _mouseY)
  (declare (ignorable this _mouseX _mouseY))
  (let ()
    (block jreturn
        (if (or (or (not (JR.lexicalField this 'f_active)) (JR.lexicalField this 'f_contact)) (JR.lexicalField this 'f_sampled))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_dx) (+ (JR.lexicalField this 'f_dx) (coerce (JR.i32 (- _mouseX (JR.lexicalField this 'f_x))) 'double-float)))
        (setf (JR.lexicalField this 'f_dy) (+ (JR.lexicalField this 'f_dy) (coerce (JR.i32 (- _mouseY (JR.lexicalField this 'f_y))) 'double-float)))
        (setf (JR.lexicalField this 'f_x) _mouseX)
        (setf (JR.lexicalField this 'f_y) _mouseY)
        (setf (JR.lexicalField this 'f_sampled) t))))

    
(unless (fboundp 'jm_finishFrame_0) (defgeneric jm_finishFrame_0 (this)))
(defmethod jm_finishFrame_0 ((this GDRelativePointer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_sampled) nil)
        (setf (JR.lexicalField this 'f_dx) 0.0d0)
        (setf (JR.lexicalField this 'f_dy) 0.0d0))))


(JR.classPackage "GDRelativePointer" "org.allbinary.game.canvas")

