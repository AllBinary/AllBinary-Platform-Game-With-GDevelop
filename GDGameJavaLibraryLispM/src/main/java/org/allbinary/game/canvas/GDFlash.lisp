;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; One running flash per behavior and object, advanced in layer time. 
(defclass GDFlash (JObject)
  ((f_kind :initform nil)
   (f_halfPeriod :initform 0.0d0)
   (f_elapsed :initform 0)
   (f_duration :initform 0)
   (f_running :initform nil)
   (f_original :initform nil)
   (f_opacity :initform 0.0f0)
   (f_target :initform 0.0d0)
   (f_color :initform nil)
   (f_tint :initform nil)
   (f_effect :initform nil)))

    
(defun GDFlash.jnew_2 (_kind _period)
  (declare (ignorable _kind _period))
  (let ((this (make-instance 'GDFlash)))
    (GDFlash.jinit_2 this _kind _period)
    this))

(defun GDFlash.jinit_2 (this _kind _period)
  (declare (ignorable this _kind _period))
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_effect) "")
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_kind) _kind)
        (setf (JR.lexicalField this 'f_halfPeriod) _period)))
  this)

    
(unless (fboundp 'jm_running_0) (defgeneric jm_running_0 (this)))
(defmethod jm_running_0 ((this GDFlash))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_running)))))

    
(unless (fboundp 'jm_period_0) (defgeneric jm_period_0 (this)))
(defmethod jm_period_0 ((this GDFlash))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_halfPeriod)))))

    
(unless (fboundp 'jm_period_1) (defgeneric jm_period_1 (this p1)))
(defmethod jm_period_1 ((this GDFlash) _seconds)
  (declare (ignorable this _seconds))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_halfPeriod) (max 0.001d0 _seconds)))))

    
(unless (fboundp 'jm_start_6) (defgeneric jm_start_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_start_6 ((this GDFlash) _layer _state _seconds _tint _target _effect)
  (declare (ignorable this _layer _state _seconds _tint _target _effect))
  (let ()
    (block jreturn
        (if (and (JR.lexicalField this 'f_running) (not (equal (JR.lexicalField this 'f_effect) _effect)))
            (progn
            (jm_stop_2 this _layer _state)))
        (if (not (JR.lexicalField this 'f_running))
            (progn
            (setf (JR.lexicalField this 'f_color) (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor))
            (setf (JR.lexicalField this 'f_opacity) (slot-value (slot-value _layer 'f_gdObject) 'f_opacity))
            (setf (JR.lexicalField this 'f_original) (if (equal (JR.lexicalField this 'f_kind) "FlashEffect") (Boolean.jm_parseBoolean_1 (jm_getOrDefault_2 (jm_effects_1 _state _layer) _effect "false")) (jm_isVisible_0 _layer)))
            (setf (JR.lexicalField this 'f_running) t)
            (setf (JR.lexicalField this 'f_elapsed) 0)))
        (setf (JR.lexicalField this 'f_tint) _tint)
        (setf (JR.lexicalField this 'f_effect) _effect)
        (setf (JR.lexicalField this 'f_target) (max 0 (min 255 _target)))
        (setf (JR.lexicalField this 'f_duration) (if (> _seconds 0.0d0) (JR.i64 (+ (JR.lexicalField this 'f_elapsed) (max 1 (JR.round (* _seconds 1000.0d0))))) 0))
        (jm_step_3 this _layer _state 0))))

    
(unless (fboundp 'jm_stop_2) (defgeneric jm_stop_2 (this p1 p2)))
(defmethod jm_stop_2 ((this GDFlash) _layer _state)
  (declare (ignorable this _layer _state))
  (let ()
    (block jreturn
        (if (JR.lexicalField this 'f_running)
            (progn
            (setf (JR.lexicalField this 'f_running) nil)
            (jm_apply_4 this _layer _state nil 0))))))

    
(unless (fboundp 'jm_step_3) (defgeneric jm_step_3 (this p1 p2 p3)))
(defmethod jm_step_3 ((this GDFlash) _layer _state _delta)
  (declare (ignorable this _layer _state _delta))
  (let (_phase _t _ease)
  (declare (ignorable _phase _t _ease))
    (block jreturn
        (if (not (JR.lexicalField this 'f_running))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_elapsed) (JR.i64 (+ (JR.lexicalField this 'f_elapsed) _delta)))
        (if (and (> (JR.lexicalField this 'f_duration) 0) (>= (JR.lexicalField this 'f_elapsed) (JR.lexicalField this 'f_duration)))
            (progn
            (jm_stop_2 this _layer _state)
            (return-from jreturn)))
        (setf _phase (rem (JR.ldiv (JR.lexicalField this 'f_elapsed) (max 1.0d0 (* 1000.0d0 (JR.lexicalField this 'f_halfPeriod)))) 2))
        (setf _t (if (<= _phase 1.0d0) _phase (- 2.0d0 _phase)))
        (setf _ease (if (< _t 0.5d0) (* (* (* 4.0d0 _t) _t) _t) (- 1.0d0 (* (* (* 4.0d0 (- 1.0d0 _t)) (- 1.0d0 _t)) (- 1.0d0 _t)))))
        (jm_apply_4 this _layer _state (< _phase 1.0d0) _ease))))

    
(unless (fboundp 'jm_apply_4) (defgeneric jm_apply_4 (this p1 p2 p3 p4)))
(defmethod jm_apply_4 ((this GDFlash) _layer _state _on _ease)
  (declare (ignorable this _layer _state _on _ease))
  (let ()
    (block jreturn
        (let ((jswitch (JR.lexicalField this 'f_kind)))
            (cond
                ((or (equal jswitch "Flash"))
                (jm_setVisible_1 _layer (not (eq _on (JR.lexicalField this 'f_original))))
                nil)
                ((or (equal jswitch "FlashColor"))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor) (if _on (JR.lexicalField this 'f_tint) (JR.lexicalField this 'f_color)))
                (jm_setBasicColor_1 _layer (slot-value (slot-value _layer 'f_gdObject) 'f_basicColor))
                nil)
                ((or (equal jswitch "FlashOpacity"))
                (setf (slot-value (slot-value _layer 'f_gdObject) 'f_opacity) (coerce (+ (coerce (JR.lexicalField this 'f_opacity) 'double-float) (* (- (JR.lexicalField this 'f_target) (coerce (JR.lexicalField this 'f_opacity) 'double-float)) _ease)) 'single-float))
                (jm_updateGDObject_1 _layer 0)
                nil)
                ((or (equal jswitch "FlashEffect"))
                (jm_put_2 (jm_effects_1 _state _layer) (JR.lexicalField this 'f_effect) (JR.boolean (not (eq _on (JR.lexicalField this 'f_original)))))
                nil))))))


(JR.classPackage "GDFlash" "org.allbinary.game.canvas")

