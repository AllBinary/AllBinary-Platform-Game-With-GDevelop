;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Permanent polar forces applied from event-defined projectile behaviors, in scene pixels/second. 
(defclass GDEventForces (JObject)
  ((f_motions :initform nil)))

(defclass GDEventForces_Motion (JObject)
  ((f_vx :initform 0.0d0)
   (f_vy :initform 0.0d0)
   (f_xFraction :initform 0.0d0)
   (f_yFraction :initform 0.0d0)
   (f_angleFraction :initform 0.0d0)
   (f_impulseFrame :initform 0)
   (f_frameX :initform 0.0d0)
   (f_frameY :initform 0.0d0)))

(defun GDEventForces_Motion.jnew_0 ()
  (let ((this (make-instance 'GDEventForces_Motion)))
    (JR.rememberOuter this)
    (GDEventForces_Motion.jinit_0 this)
    this))

(defun GDEventForces_Motion.jinit_0 (this)
        
        
        
        
        
        (setf (slot-value this 'f_impulseFrame) (JR.i64 (JR.i32 (- 1))))
        
        
  this)


(defun GDEventForces.jnew_0 ()
  (let ((this (make-instance 'GDEventForces)))
    (GDEventForces.jinit_0 this)
    this))

(defun GDEventForces.jinit_0 (this)
    (setf (slot-value this 'f_motions) (WeakHashMap.jnew_0))
  this)

    
(unless (fboundp 'jm_setVelocity_3) (defgeneric jm_setVelocity_3 (this p1 p2 p3)))
(defmethod jm_setVelocity_3 ((this GDEventForces) _layer _x _y)
  (declare (ignorable this _layer _x _y))
  (let (_motion)
  (declare (ignorable _motion))
    (block jreturn
        (setf _motion (let ((*JR.enclosingInstance* this)) (GDEventForces_Motion.jnew_0)))
        (setf (slot-value _motion 'f_vx) _x)
        (setf (slot-value _motion 'f_vy) _y)
        (jm_put_2 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject) _motion))))

    
(unless (fboundp 'jm_add_3) (defgeneric jm_add_3 (this p1 p2 p3)))
(defmethod jm_add_3 ((this GDEventForces) _layer _degrees _speed)
  (declare (ignorable this _layer _degrees _speed))
  (let (_motion)
  (declare (ignorable _motion))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject) (let ((*JR.enclosingInstance* this)) (GDEventForces_Motion.jnew_0)))))
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
        (setf (slot-value _motion 'f_vx) (JR.i32 (+ (slot-value _motion 'f_vx) (* (cos (JR.toRadians _degrees)) _speed))))
        (setf (slot-value _motion 'f_vy) (JR.i32 (+ (slot-value _motion 'f_vy) (* (sin (JR.toRadians _degrees)) _speed)))))))

    
(unless (fboundp 'jm_speed_1) (defgeneric jm_speed_1 (this p1)))
(defmethod jm_speed_1 ((this GDEventForces) _layer)
  (declare (ignorable this _layer))
  (let (_motion)
  (declare (ignorable _motion))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
            (progn
            (return-from jreturn 0.0d0)))
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
        (return-from jreturn (JR.hypot (slot-value _motion 'f_vx) (slot-value _motion 'f_vy))))))

    
(unless (fboundp 'jm_angle_1) (defgeneric jm_angle_1 (this p1)))
(defmethod jm_angle_1 ((this GDEventForces) _layer)
  (declare (ignorable this _layer))
  (let (_motion)
  (declare (ignorable _motion))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
            (progn
            (return-from jreturn (coerce (jm_ForceAngle_0 (slot-value _layer 'f_gdObject)) 'double-float))))
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
        (return-from jreturn (rem (+ 360.0d0 (JR.toDegrees (atan (slot-value _motion 'f_vy) (slot-value _motion 'f_vx)))) 360.0d0)))))

    
(unless (fboundp 'jm_reflectNormal_3) (defgeneric jm_reflectNormal_3 (this p1 p2 p3)))
(defmethod jm_reflectNormal_3 ((this GDEventForces) _layer _nx _ny)
  (declare (ignorable this _layer _nx _ny))
  (let (_motion _dot)
  (declare (ignorable _motion _dot))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
            (progn
            (return-from jreturn)))
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
        (setf _dot (JR.i32 (+ (* (slot-value _motion 'f_vx) _nx) (* (slot-value _motion 'f_vy) _ny))))
        (if (>= _dot 0.0d0)
            (progn
            (return-from jreturn)))
        (setf (slot-value _motion 'f_vx) (JR.i32 (- (slot-value _motion 'f_vx) (* (* 2.0d0 _dot) _nx))))
        (setf (slot-value _motion 'f_vy) (JR.i32 (- (slot-value _motion 'f_vy) (* (* 2.0d0 _dot) _ny))))
        (setf (slot-value _motion 'f_xFraction) 0)
        (setf (slot-value _motion 'f_yFraction) 0))))

    
(unless (fboundp 'jm_reflect_3) (defgeneric jm_reflect_3 (this p1 p2 p3)))
(defmethod jm_reflect_3 ((this GDEventForces) _layer _horizontal _sign)
  (declare (ignorable this _layer _horizontal _sign))
  (let (_motion)
  (declare (ignorable _motion))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
            (progn
            (return-from jreturn)))
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
        (if _horizontal
            (progn
            (setf (slot-value _motion 'f_vx) (JR.i32 (* _sign (abs (slot-value _motion 'f_vx)))))
            (setf (slot-value _motion 'f_xFraction) 0))
            (progn
            (setf (slot-value _motion 'f_vy) (JR.i32 (* _sign (abs (slot-value _motion 'f_vy)))))
            (setf (slot-value _motion 'f_yFraction) 0))))))

    
(unless (fboundp 'jm_stop_1) (defgeneric jm_stop_1 (this p1)))
(defmethod jm_stop_1 ((this GDEventForces) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject))
        (jm_StopForce_0 _layer))))

    
(unless (fboundp 'jm_impulse_4) (defgeneric jm_impulse_4 (this p1 p2 p3 p4)))
(defmethod jm_impulse_4 ((this GDEventForces) _layer _degrees _speed _elapsed)
  (declare (ignorable this _layer _degrees _speed _elapsed))
  (let (_motion _distance)
  (declare (ignorable _motion _distance))
    (block jreturn
        (if (or (<= _elapsed 0) (jm_isDestroyed_0 _layer))
            (progn
            (return-from jreturn)))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject) (let ((*JR.enclosingInstance* this)) (GDEventForces_Motion.jnew_0)))))
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
        (setf _distance (/ (* _speed (coerce _elapsed 'double-float)) 1000.0d0))
        (jm_advance_5 this _layer _motion (* (cos (JR.toRadians _degrees)) _distance) (* (sin (JR.toRadians _degrees)) _distance) _elapsed))))

    
(unless (fboundp 'jm_component_3) (defgeneric jm_component_3 (this p1 p2 p3)))
(defmethod jm_component_3 ((this GDEventForces) _layer _horizontal _frame)
  (declare (ignorable this _layer _horizontal _frame))
  (let (_motion _base)
  (declare (ignorable _motion _base))
    (block jreturn
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
        (if (null _motion)
            (progn
            (return-from jreturn 0.0d0)))
        (setf _base (if _horizontal (slot-value _motion 'f_vx) (slot-value _motion 'f_vy)))
        (if (not (eq (slot-value _motion 'f_impulseFrame) _frame))
            (progn
            (return-from jreturn _base)))
        (return-from jreturn (+ _base (if _horizontal (slot-value _motion 'f_frameX) (slot-value _motion 'f_frameY)))))))

    
(unless (fboundp 'jm_impulseXY_4) (defgeneric jm_impulseXY_4 (this p1 p2 p3 p4)))
(defmethod jm_impulseXY_4 ((this GDEventForces) _layer _vx _vy _elapsed)
  (declare (ignorable this _layer _vx _vy _elapsed))
  (let ()
    (block jreturn
        (jm_moveBy_4 this _layer (/ (* _vx (coerce _elapsed 'double-float)) 1000.0d0) (/ (* _vy (coerce _elapsed 'double-float)) 1000.0d0) _elapsed))))

    
(unless (fboundp 'jm_impulseXY_5) (defgeneric jm_impulseXY_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_impulseXY_5 ((this GDEventForces) _layer _vx _vy _elapsed _frame)
  (declare (ignorable this _layer _vx _vy _elapsed _frame))
  (let (_motion)
  (declare (ignorable _motion))
    (block jreturn
        (jm_impulseXY_4 this _layer _vx _vy _elapsed)
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
        (if (not (eq (slot-value _motion 'f_impulseFrame) _frame))
            (progn
            (setf (slot-value _motion 'f_frameX) 0)
            (setf (slot-value _motion 'f_frameY) 0)
            (setf (slot-value _motion 'f_impulseFrame) _frame)))
        (setf (slot-value _motion 'f_frameX) (JR.i32 (+ (slot-value _motion 'f_frameX) _vx)))
        (setf (slot-value _motion 'f_frameY) (JR.i32 (+ (slot-value _motion 'f_frameY) _vy))))))

    
(unless (fboundp 'jm_moveBy_4) (defgeneric jm_moveBy_4 (this p1 p2 p3 p4)))
(defmethod jm_moveBy_4 ((this GDEventForces) _layer _dx _dy _elapsed)
  (declare (ignorable this _layer _dx _dy _elapsed))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject) (let ((*JR.enclosingInstance* this)) (GDEventForces_Motion.jnew_0)))))
        (jm_advance_5 this _layer (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)) _dx _dy _elapsed))))

    
(unless (fboundp 'jm_rotate_2) (defgeneric jm_rotate_2 (this p1 p2)))
(defmethod jm_rotate_2 ((this GDEventForces) _layer _degrees)
  (declare (ignorable this _layer _degrees))
  (let (_motion _turn)
  (declare (ignorable _motion _turn))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject) (let ((*JR.enclosingInstance* this)) (GDEventForces_Motion.jnew_0)))))
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
        (setf (slot-value _motion 'f_angleFraction) (JR.i32 (+ (slot-value _motion 'f_angleFraction) _degrees)))
        (setf _turn (JR.i32 (JR.round (slot-value _motion 'f_angleFraction))))
        (setf (slot-value _motion 'f_angleFraction) (JR.i32 (- (slot-value _motion 'f_angleFraction) _turn)))
        (if (/= _turn 0)
            (progn
            (jm_setAngle_2 (slot-value _layer 'f_gdObject) (JR.i16 (JR.i32 (+ (JR.i32 (jm_Angle_0 (slot-value _layer 'f_gdObject))) _turn))) _layer))))))

    
(unless (fboundp 'jm_advance_5) (defgeneric jm_advance_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_advance_5 ((this GDEventForces) _layer _motion _x _y _elapsed)
  (declare (ignorable this _layer _motion _x _y _elapsed))
  (let (_dx _dy)
  (declare (ignorable _dx _dy))
    (block jreturn
        (setf (slot-value _motion 'f_xFraction) (JR.i32 (+ (slot-value _motion 'f_xFraction) _x)))
        (setf (slot-value _motion 'f_yFraction) (JR.i32 (+ (slot-value _motion 'f_yFraction) _y)))
        (setf _dx (JR.i32 (JR.round (slot-value _motion 'f_xFraction))))
        (setf _dy (JR.i32 (JR.round (slot-value _motion 'f_yFraction))))
        (setf (slot-value _motion 'f_xFraction) (JR.i32 (- (slot-value _motion 'f_xFraction) _dx)))
        (setf (slot-value _motion 'f_yFraction) (JR.i32 (- (slot-value _motion 'f_yFraction) _dy)))
        (jm_setPosition_3 _layer (JR.i32 (+ (jm_getXP_0 _layer) _dx)) (JR.i32 (+ (jm_getYP_0 _layer) _dy)) (jm_getZP_0 _layer))
        (jm_updateGDObject_1 _layer _elapsed))))

    
(unless (fboundp 'jm_step_2) (defgeneric jm_step_2 (this p1 p2)))
(defmethod jm_step_2 ((this GDEventForces) _layers _elapsed)
  (declare (ignorable this _layers _elapsed))
  (let (_layer _motion _i)
  (declare (ignorable _layer _motion _i))
    (block jreturn
        (if (<= _elapsed 0)
            (progn
            (return-from jreturn)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _layers)) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (or (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject))) (jm_isDestroyed_0 _layer))
                (progn
                (return-from jcontinue)))
            (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) (slot-value _layer 'f_gdObject)))
            (jm_advance_5 this _layer _motion (/ (JR.i64 (* (slot-value _motion 'f_vx) _elapsed)) 1000.0d0) (/ (JR.i64 (* (slot-value _motion 'f_vy) _elapsed)) 1000.0d0) _elapsed))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDEventForces))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_motions)))))


(JR.classPackage "GDEventForces" "org.allbinary.game.canvas")

