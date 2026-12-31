;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layout

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Per-instance aiming and post-event movement from the Turret behavior. 
(defclass GDTurret (JObject)
  ((f_name :initform nil)
   (f_minimum :initform 0.0d0)
   (f_maximum :initform 0.0d0)
   (f_speedMax :initform 0.0d0)
   (f_acceleration :initform 0.0d0)
   (f_deceleration :initform 0.0d0)
   (f_rotate :initform nil)
   (f_origin :initform 0.0d0)
   (f_angle :initform 0.0d0)
   (f_speed :initform 0.0d0)
   (f_clockwise :initform nil)
   (f_counterClockwise :initform nil)
   (f_moved :initform nil)))

    
(defun GDTurret.jnew_7 (_name _minimum _maximum _speedMax _acceleration _deceleration _rotate)
  (declare (ignorable _name _minimum _maximum _speedMax _acceleration _deceleration _rotate))
  (let ((this (make-instance 'GDTurret)))
    (GDTurret.jinit_7 this _name _minimum _maximum _speedMax _acceleration _deceleration _rotate)
    this))

(defun GDTurret.jinit_7 (this _name _minimum _maximum _speedMax _acceleration _deceleration _rotate)
  (declare (ignorable this _name _minimum _maximum _speedMax _acceleration _deceleration _rotate))
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_name) _name)
        (setf (JR.lexicalField this 'f_minimum) _minimum)
        (setf (JR.lexicalField this 'f_maximum) _maximum)
        (setf (JR.lexicalField this 'f_speedMax) _speedMax)
        (setf (JR.lexicalField this 'f_acceleration) _acceleration)
        (setf (JR.lexicalField this 'f_deceleration) _deceleration)
        (setf (JR.lexicalField this 'f_rotate) _rotate)
        (setf (JR.lexicalField this 'f_angle) (jm_limit_1 this (/ (+ _minimum _maximum) 2.0d0)))
        (setf (JR.lexicalField this 'f_origin) (- (/ (+ _minimum _maximum) 2.0d0) 180.0d0))))
  this)

    
(defun GDTurret.jm_degrees_1 (_value)
  (declare (ignorable _value))
  (let ()
    (block jreturn
        (return-from jreturn (- _value (* 360.0d0 (ffloor (/ _value 360.0d0))))))))

    
(unless (fboundp 'jm_limit_1) (defgeneric jm_limit_1 (this p1)))
(defmethod jm_limit_1 ((this GDTurret) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (if (= (JR.lexicalField this 'f_minimum) (JR.lexicalField this 'f_maximum))
            (progn
            (return-from jreturn (GDTurret.jm_degrees_1 _value))))
        (if (< (JR.lexicalField this 'f_minimum) (JR.lexicalField this 'f_maximum))
            (progn
            (return-from jreturn (max (JR.lexicalField this 'f_minimum) (min (JR.lexicalField this 'f_maximum) _value)))))
        (return-from jreturn _value))))

    
(unless (fboundp 'jm_target_3) (defgeneric jm_target_3 (this p1 p2 p3)))
(defmethod jm_target_3 ((this GDTurret) _anyType _x _y)
  (declare (ignorable this _anyType _x _y))
  (let (_direction)
  (declare (ignorable _direction))
    (block jreturn
        (setf _direction (JR.toDegrees (atan (- _y (coerce (jm_Y_0 _anyType) 'double-float)) (- _x (coerce (jm_X_0 _anyType) 'double-float)))))
        (return-from jreturn (+ (JR.lexicalField this 'f_origin) (GDTurret.jm_degrees_1 (- _direction (JR.lexicalField this 'f_origin))))))))

    
(unless (fboundp 'jm_angle_0) (defgeneric jm_angle_0 (this)))
(defmethod jm_angle_0 ((this GDTurret))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_angle)))))

    
(unless (fboundp 'jm_moving_0) (defgeneric jm_moving_0 (this)))
(defmethod jm_moving_0 ((this GDTurret))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_moved)))))

    
(unless (fboundp 'jm_moveClockwise_0) (defgeneric jm_moveClockwise_0 (this)))
(defmethod jm_moveClockwise_0 ((this GDTurret))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_clockwise) t))))

    
(unless (fboundp 'jm_moveCounterClockwise_0) (defgeneric jm_moveCounterClockwise_0 (this)))
(defmethod jm_moveCounterClockwise_0 ((this GDTurret))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_counterClockwise) t))))

    
(unless (fboundp 'jm_moveToward_4) (defgeneric jm_moveToward_4 (this p1 p2 p3 p4)))
(defmethod jm_moveToward_4 ((this GDTurret) _anyType _x _y _margin)
  (declare (ignorable this _anyType _x _y _margin))
  (let (_target)
  (declare (ignorable _target))
    (block jreturn
        (setf _target (jm_target_3 this _anyType _x _y))
        (if (< (JR.lexicalField this 'f_minimum) (JR.lexicalField this 'f_maximum))
            (progn
            (if (> (JR.lexicalField this 'f_angle) (+ _target _margin))
                (progn
                (jm_moveCounterClockwise_0 this)))
            (if (< (JR.lexicalField this 'f_angle) (- _target _margin))
                (progn
                (jm_moveClockwise_0 this))))
            (if (= (JR.lexicalField this 'f_minimum) (JR.lexicalField this 'f_maximum))
            (progn
            (if (< (GDTurret.jm_degrees_1 (- (+ 180.0d0 _target) (JR.lexicalField this 'f_angle))) (- 180.0d0 _margin))
                (progn
                (jm_moveCounterClockwise_0 this)))
            (if (< (GDTurret.jm_degrees_1 (- (+ 180.0d0 (JR.lexicalField this 'f_angle)) _target)) (- 180.0d0 _margin))
                (progn
                (jm_moveClockwise_0 this)))))))))

    
(unless (fboundp 'jm_aimToward_3) (defgeneric jm_aimToward_3 (this p1 p2 p3)))
(defmethod jm_aimToward_3 ((this GDTurret) _layer _x _y)
  (declare (ignorable this _layer _x _y))
  (let ()
    (block jreturn
        (jm_aim_2 this _layer (jm_target_3 this (slot-value _layer 'f_gdObject) _x _y)))))

    
(unless (fboundp 'jm_aim_2) (defgeneric jm_aim_2 (this p1 p2)))
(defmethod jm_aim_2 ((this GDTurret) _layer _value)
  (declare (ignorable this _layer _value))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_angle) (jm_limit_1 this _value))
        (if (JR.lexicalField this 'f_rotate)
            (progn
            (jm_setAngle_2 (slot-value _layer 'f_gdObject) (JR.i16 (JR.d2i (JR.lexicalField this 'f_angle))) _layer))))))

    
(unless (fboundp 'jm_step_2) (defgeneric jm_step_2 (this p1 p2)))
(defmethod jm_step_2 ((this GDTurret) _layer _elapsedMillis)
  (declare (ignorable this _layer _elapsedMillis))
  (let (_seconds)
  (declare (ignorable _seconds))
    (block jreturn
        (setf _seconds (/ (coerce _elapsedMillis 'double-float) 1000.0d0))
        (if (eq (JR.lexicalField this 'f_clockwise) (JR.lexicalField this 'f_counterClockwise))
            (progn
            (if (> (JR.lexicalField this 'f_speed) 0.0d0)
                (progn
                (setf (JR.lexicalField this 'f_speed) (max 0 (- (JR.lexicalField this 'f_speed) (* (JR.lexicalField this 'f_deceleration) _seconds)))))
                (if (< (JR.lexicalField this 'f_speed) 0.0d0)
                (progn
                (setf (JR.lexicalField this 'f_speed) (min 0 (+ (JR.lexicalField this 'f_speed) (* (JR.lexicalField this 'f_deceleration) _seconds))))))))
            (progn
            (setf (JR.lexicalField this 'f_speed) (+ (JR.lexicalField this 'f_speed) (* (if (JR.lexicalField this 'f_clockwise) (JR.lexicalField this 'f_acceleration) (- (JR.lexicalField this 'f_acceleration))) _seconds)))
            (setf (JR.lexicalField this 'f_speed) (max (- (JR.lexicalField this 'f_speedMax)) (min (JR.lexicalField this 'f_speedMax) (JR.lexicalField this 'f_speed))))))
        (jm_aim_2 this _layer (+ (JR.lexicalField this 'f_angle) (* (JR.lexicalField this 'f_speed) _seconds)))
        (setf (JR.lexicalField this 'f_moved) (/= (JR.lexicalField this 'f_speed) 0.0d0))
        (setf (JR.lexicalField this 'f_clockwise) nil)
        (setf (JR.lexicalField this 'f_counterClockwise) nil))))


(JR.classPackage "GDTurret" "org.allbinary.game.layout")

