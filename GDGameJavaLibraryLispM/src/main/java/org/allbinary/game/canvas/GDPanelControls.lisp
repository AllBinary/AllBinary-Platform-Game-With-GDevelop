;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Translate panel slider limits and steps to the native 0..100 thumb position. 
(defclass GDPanelControls (JObject)
  ((f_values :initform nil)
   (f_pending :initform nil)))

(defclass GDPanelControls_Range (JObject)
  ((f_min :initform 0.0d0)
   (f_max :initform 0.0d0)
   (f_step :initform 0.0d0)
   (f_value :initform 0.0d0)
   (f_percent :initform 0)))

        
(defun GDPanelControls_Range.jnew_3 (_min _max _step)
  (declare (ignorable _min _max _step))
  (let ((this (make-instance 'GDPanelControls_Range)))
    (JR.rememberOuter this)
    (GDPanelControls_Range.jinit_3 this _min _max _step)
    this))

(defun GDPanelControls_Range.jinit_3 (this _min _max _step)
  (declare (ignorable this _min _max _step))
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_min) _min)
            (setf (JR.lexicalField this 'f_max) _max)
            (setf (JR.lexicalField this 'f_step) _step)))
  this)

        
(unless (fboundp 'jm_assign_2) (defgeneric jm_assign_2 (this p1 p2)))
(defmethod jm_assign_2 ((this GDPanelControls_Range) _layer _input)
  (declare (ignorable this _layer _input))
  (let (_normalized)
  (declare (ignorable _normalized))
    (block jreturn
            (setf _normalized (if (> (JR.lexicalField this 'f_step) 0.0d0) (+ (JR.lexicalField this 'f_min) (* (JR.round (/ (- _input (JR.lexicalField this 'f_min)) (JR.lexicalField this 'f_step))) (JR.lexicalField this 'f_step))) _input))
            (setf (JR.lexicalField this 'f_value) (max (JR.lexicalField this 'f_min) (min (JR.lexicalField this 'f_max) _normalized)))
            (setf (JR.lexicalField this 'f_percent) (if (> (JR.lexicalField this 'f_max) (JR.lexicalField this 'f_min)) (JR.i32 (JR.round (/ (* (- (JR.lexicalField this 'f_value) (JR.lexicalField this 'f_min)) 100.0d0) (- (JR.lexicalField this 'f_max) (JR.lexicalField this 'f_min))))) 0))
            (jm_setValue_1 _layer (JR.lexicalField this 'f_percent)))))


(defun GDPanelControls.jnew_0 ()
  (let ((this (make-instance 'GDPanelControls)))
    (GDPanelControls.jinit_0 this)
    this))

(defun GDPanelControls.jinit_0 (this)
    (setf (slot-value this 'f_values) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_pending) (WeakHashMap.jnew_0))
  this)

    
(unless (fboundp 'jm_update_6) (defgeneric jm_update_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_update_6 ((this GDPanelControls) _state _sliders _min _max _step _initial)
  (declare (ignorable this _state _sliders _min _max _step _initial))
  (let (_slider _range _x _width _i)
  (declare (ignorable _slider _range _x _width _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _sliders)) do
                (block jcontinue
            (setf _slider (jm_get_1 _sliders _i))
            (if (not (jm_containsKey_1 (JR.lexicalField this 'f_values) _slider))
                (progn
                (setf _range (let ((*JR.enclosingInstance* this)) (GDPanelControls_Range.jnew_3 _min _max _step)))
                (jm_put_2 (JR.lexicalField this 'f_values) _slider _range)
                (jm_assign_2 _range _slider (if (jm_containsKey_1 (JR.lexicalField this 'f_pending) _slider) (jm_remove_1 (JR.lexicalField this 'f_pending) _slider) _initial))))
            (setf _range (jm_get_1 (JR.lexicalField this 'f_values) _slider))
            (if (not (jm_enabled_2 _state _slider "PanelSpriteSlider"))
                (progn
                (if (/= (jm_Value_0 _slider) (slot-value _range 'f_percent))
                    (progn
                    (jm_setValue_1 _slider (slot-value _range 'f_percent))))
                (return-from jcontinue)))
            (if (jm_pressing_1 _state _slider)
                (progn
                (setf _x (jm_pressingX_1 _state _slider))
                (setf _width (max 1 (JR.i32 (- (jm_getX2_0 _slider) (jm_getXP_0 _slider)))))
                (jm_assign_2 _range _slider (+ _min (/ (* (- _max _min) (coerce (JR.i32 (- _x (jm_getXP_0 _slider))) 'double-float)) (coerce _width 'double-float)))))
                (if (/= (jm_Value_0 _slider) (slot-value _range 'f_percent))
                (progn
                (jm_assign_2 _range _slider (+ _min (/ (* (- _max _min) (coerce (jm_Value_0 _slider) 'double-float)) 100.0d0)))))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_set_2) (defgeneric jm_set_2 (this p1 p2)))
(defmethod jm_set_2 ((this GDPanelControls) _layer _value)
  (declare (ignorable this _layer _value))
  (let ()
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_values) _layer)
            (progn
            (jm_assign_2 (jm_get_1 (JR.lexicalField this 'f_values) _layer) _layer _value))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_pending) _layer _value))))))

    
(unless (fboundp 'jm_get_1) (defgeneric jm_get_1 (this p1)))
(defmethod jm_get_1 ((this GDPanelControls) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_containsKey_1 (JR.lexicalField this 'f_values) _layer) (slot-value (jm_get_1 (JR.lexicalField this 'f_values) _layer) 'f_value) (jm_Value_0 _layer))))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDPanelControls))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_values))
        (jm_clear_0 (JR.lexicalField this 'f_pending)))))


(JR.classPackage "GDPanelControls" "org.allbinary.game.canvas")

