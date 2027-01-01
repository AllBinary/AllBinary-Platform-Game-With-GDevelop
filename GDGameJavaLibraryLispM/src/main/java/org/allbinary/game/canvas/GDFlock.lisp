;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Integrates one flock per object collection. All steering uses the same pre-step positions. 
(defclass GDFlock (JObject)
  ((f_flock :initform nil)
   (f_stepped :initform nil)
   (f_birds :initform nil)))

(defclass GDFlock_Bird (JObject)
  ((f_x :initform 0.0d0)
   (f_y :initform 0.0d0)
   (f_vx :initform 0.0d0)
   (f_vy :initform 0.0d0)
   (f_ax :initform 0.0d0)
   (f_ay :initform 0.0d0)
   (f_requestX :initform 0.0d0)
   (f_requestY :initform 0.0d0)
   (f_speed :initform 0.0d0)
   (f_acceleration :initform 0.0d0)
   (f_cohesion :initform 0.0d0)
   (f_separation :initform 0.0d0)
   (f_alignment :initform 0.0d0)
   (f_cohesionRadius :initform 0.0d0)
   (f_separationRadius :initform 0.0d0)
   (f_alignmentRadius :initform 0.0d0)
   (f_rotate :initform nil)
   (f_configured :initform nil)
   (f_changed :initform 0)))

(defun GDFlock_Bird.jnew_0 ()
  (let ((this (make-instance 'GDFlock_Bird)))
    (JR.rememberOuter this)
    (GDFlock_Bird.jinit_0 this)
    this))

(defun GDFlock_Bird.jinit_0 (this)
        
        
        
        
        
        
        
        
        (setf (slot-value this 'f_speed) 360.0d0)
        (setf (slot-value this 'f_acceleration) 360.0d0)
        (setf (slot-value this 'f_cohesion) 1.0d0)
        (setf (slot-value this 'f_separation) 10.0d0)
        (setf (slot-value this 'f_alignment) 1.0d0)
        (setf (slot-value this 'f_cohesionRadius) 64.0d0)
        (setf (slot-value this 'f_separationRadius) 32.0d0)
        (setf (slot-value this 'f_alignmentRadius) 48.0d0)
        (setf (slot-value this 'f_rotate) t)
        
        
  this)

        
(unless (fboundp 'jm_point_3) (defgeneric jm_point_3 (this p1 p2 p3)))
(defmethod jm_point_3 ((this GDFlock_Bird) _dx _dy _weight)
  (declare (ignorable this _dx _dy _weight))
  (let (_length)
  (declare (ignorable _length))
    (block jreturn
            (setf _length (JR.hypot _dx _dy))
            (if (> _length 0.0d0)
                (progn
                (setf (JR.lexicalField this 'f_requestX) (+ (JR.lexicalField this 'f_requestX) (/ (* _weight _dx) _length)))
                (setf (JR.lexicalField this 'f_requestY) (+ (JR.lexicalField this 'f_requestY) (/ (* _weight _dy) _length))))))))

        
(unless (fboundp 'jm_steer_2) (defgeneric jm_steer_2 (this p1 p2)))
(defmethod jm_steer_2 ((this GDFlock_Bird) _neighbors _size)
  (declare (ignorable this _neighbors _size))
  (let (_separateX _separateY _alignX _alignY _gatherX _gatherY _close _parallel _gather _other _dx _dy _distance _i _desired _factor _length)
  (declare (ignorable _separateX _separateY _alignX _alignY _gatherX _gatherY _close _parallel _gather _other _dx _dy _distance _i _desired _factor _length))
    (block jreturn
            (setf _separateX 0.0d0)
            (setf _separateY 0.0d0)
            (setf _alignX 0.0d0)
            (setf _alignY 0.0d0)
            (setf _gatherX 0.0d0)
            (setf _gatherY 0.0d0)
            (setf _close (* (JR.lexicalField this 'f_separationRadius) (JR.lexicalField this 'f_separationRadius)))
            (setf _parallel (* (JR.lexicalField this 'f_alignmentRadius) (JR.lexicalField this 'f_alignmentRadius)))
            (setf _gather (* (JR.lexicalField this 'f_cohesionRadius) (JR.lexicalField this 'f_cohesionRadius)))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i _size) do
                    (block jcontinue
                (setf _other (aref _neighbors _i))
                (if (eq _other this)
                    (progn
                    (return-from jcontinue)))
                (setf _dx (- (slot-value _other 'f_x) (JR.lexicalField this 'f_x)))
                (setf _dy (- (slot-value _other 'f_y) (JR.lexicalField this 'f_y)))
                (setf _distance (+ (* _dx _dx) (* _dy _dy)))
                (if (and (< _distance _close) (> _distance 0.0d0))
                    (progn
                    (setf _separateX (- _separateX (/ _dx _distance)))
                    (setf _separateY (- _separateY (/ _dy _distance)))))
                (if (< _distance _parallel)
                    (progn
                    (setf _alignX (+ _alignX (slot-value _other 'f_vx)))
                    (setf _alignY (+ _alignY (slot-value _other 'f_vy)))))
                (if (< _distance _gather)
                    (progn
                    (setf _gatherX (+ _gatherX _dx))
                    (setf _gatherY (+ _gatherY _dy)))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (jm_point_3 this _separateX _separateY (JR.lexicalField this 'f_separation))
            (jm_point_3 this _alignX _alignY (JR.lexicalField this 'f_alignment))
            (jm_point_3 this _gatherX _gatherY (JR.lexicalField this 'f_cohesion))
            (setf _desired (JR.hypot (JR.lexicalField this 'f_requestX) (JR.lexicalField this 'f_requestY)))
            (setf _factor (if (> _desired 0.0d0) (/ (JR.lexicalField this 'f_speed) _desired) 0))
            (setf (JR.lexicalField this 'f_ax) (- (* (JR.lexicalField this 'f_requestX) _factor) (JR.lexicalField this 'f_vx)))
            (setf (JR.lexicalField this 'f_ay) (- (* (JR.lexicalField this 'f_requestY) _factor) (JR.lexicalField this 'f_vy)))
            (setf _length (JR.hypot (JR.lexicalField this 'f_ax) (JR.lexicalField this 'f_ay)))
            (if (> _length (JR.lexicalField this 'f_acceleration))
                (progn
                (setf (JR.lexicalField this 'f_ax) (* (JR.lexicalField this 'f_ax) (/ (JR.lexicalField this 'f_acceleration) _length)))
                (setf (JR.lexicalField this 'f_ay) (* (JR.lexicalField this 'f_ay) (/ (JR.lexicalField this 'f_acceleration) _length)))))
            (setf (JR.lexicalField this 'f_requestX) 0.0d0)
            (setf (JR.lexicalField this 'f_requestY) 0.0d0))))

        
(unless (fboundp 'jm_move_2) (defgeneric jm_move_2 (this p1 p2)))
(defmethod jm_move_2 ((this GDFlock_Bird) _layer _seconds)
  (declare (ignorable this _layer _seconds))
  (let (_oldX _oldY _length _anyType _heading)
  (declare (ignorable _oldX _oldY _length _anyType _heading))
    (block jreturn
            (setf _oldX (JR.lexicalField this 'f_vx))
            (setf _oldY (JR.lexicalField this 'f_vy))
            (setf (JR.lexicalField this 'f_vx) (+ (JR.lexicalField this 'f_vx) (* (JR.lexicalField this 'f_ax) _seconds)))
            (setf (JR.lexicalField this 'f_vy) (+ (JR.lexicalField this 'f_vy) (* (JR.lexicalField this 'f_ay) _seconds)))
            (setf _length (JR.hypot (JR.lexicalField this 'f_vx) (JR.lexicalField this 'f_vy)))
            (if (> _length (JR.lexicalField this 'f_speed))
                (progn
                (setf (JR.lexicalField this 'f_vx) (* (JR.lexicalField this 'f_vx) (/ (JR.lexicalField this 'f_speed) _length)))
                (setf (JR.lexicalField this 'f_vy) (* (JR.lexicalField this 'f_vy) (/ (JR.lexicalField this 'f_speed) _length)))))
            (setf (JR.lexicalField this 'f_x) (+ (JR.lexicalField this 'f_x) (* (* (+ _oldX (JR.lexicalField this 'f_vx)) _seconds) 0.5d0)))
            (setf (JR.lexicalField this 'f_y) (+ (JR.lexicalField this 'f_y) (* (* (+ _oldY (JR.lexicalField this 'f_vy)) _seconds) 0.5d0)))
            (setf _anyType (slot-value _layer 'f_gdObject))
            (jm_setX_1 _anyType (JR.i32 (JR.round (JR.lexicalField this 'f_x))))
            (jm_setY_1 _anyType (JR.i32 (JR.round (JR.lexicalField this 'f_y))))
            (if (and (JR.lexicalField this 'f_rotate) (> _length 0.0d0))
                (progn
                (setf _heading (JR.i16 (JR.floorMod (JR.i32 (JR.round (JR.toDegrees (atan (JR.lexicalField this 'f_vy) (JR.lexicalField this 'f_vx))))) 360)))
                (if (> (length (slot-value _layer 'f_worldImage)) 0)
                    (progn
                    (jm_setAngle_1 _anyType _heading))
                    (progn
                    (jm_setAngle_2 _anyType _heading _layer)))))
            (jm_updatePosition_0 _layer))))


(defun GDFlock.jnew_0 ()
  (let ((this (make-instance 'GDFlock)))
    (GDFlock.jinit_0 this)
    this))

(defun GDFlock.jinit_0 (this)
    (setf (slot-value this 'f_flock) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_stepped) (IdentityHashMap.jnew_0))
    (setf (slot-value this 'f_birds) (JR.newArray nil 0))
  this)

    
(unless (fboundp 'jm_bird_1) (defgeneric jm_bird_1 (this p1)))
(defmethod jm_bird_1 ((this GDFlock) _layer)
  (declare (ignorable this _layer))
  (let (_bird)
  (declare (ignorable _bird))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_flock) _layer))
            (progn
            (setf _bird (let ((*JR.enclosingInstance* this)) (GDFlock_Bird.jnew_0)))
            (setf (slot-value _bird 'f_x) (jm_getXP_0 _layer))
            (setf (slot-value _bird 'f_y) (jm_getYP_0 _layer))
            (jm_put_2 (JR.lexicalField this 'f_flock) _layer _bird)))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_flock) _layer)))))

    
(unless (fboundp 'jm_set_3) (defgeneric jm_set_3 (this p1 p2 p3)))
(defmethod jm_set_3 ((this GDFlock) _layer _key _value)
  (declare (ignorable this _layer _key _value))
  (let (_bird)
  (declare (ignorable _bird))
    (block jreturn
        (setf _bird (jm_bird_1 this _layer))
        (setf (slot-value _bird 'f_changed) (logior (slot-value _bird 'f_changed) (GDFlock.jm_settingMask_1 _key)))
        (GDFlock.jm_apply_3 _bird _key _value))))

    
(defun GDFlock.jm_settingMask_1 (_key)
  (declare (ignorable _key))
  (let ()
    (block jreturn
        (let ((jswitch _key))
            (cond
                ((or (equal jswitch "MaxSpeed"))
                (return-from jreturn 1))
                ((or (equal jswitch "MaxAcceleration"))
                (return-from jreturn 2))
                ((or (equal jswitch "AlignmentWeight"))
                (return-from jreturn 4))
                ((or (equal jswitch "SeparationWeight"))
                (return-from jreturn 8))
                ((or (equal jswitch "CohesionWeight"))
                (return-from jreturn 16))
                ((or (equal jswitch "AlignmentRadius"))
                (return-from jreturn 32))
                ((or (equal jswitch "SeparationRadius"))
                (return-from jreturn 64))
                ((or (equal jswitch "CohesionRadius"))
                (return-from jreturn 128))
                (t
                (return-from jreturn 0)))))))

    
(unless (fboundp 'jm_needsConfiguration_1) (defgeneric jm_needsConfiguration_1 (this p1)))
(defmethod jm_needsConfiguration_1 ((this GDFlock) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (not (slot-value (jm_bird_1 this _layer) 'f_configured))))))

    
(unless (fboundp 'jm_initial_3) (defgeneric jm_initial_3 (this p1 p2 p3)))
(defmethod jm_initial_3 ((this GDFlock) _layer _key _value)
  (declare (ignorable this _layer _key _value))
  (let (_bird)
  (declare (ignorable _bird))
    (block jreturn
        (setf _bird (jm_bird_1 this _layer))
        (if (eq (logand (slot-value _bird 'f_changed) (GDFlock.jm_settingMask_1 _key)) 0)
            (progn
            (GDFlock.jm_apply_3 _bird _key _value))))))

    
(defun GDFlock.jm_apply_3 (_bird _key _value)
  (declare (ignorable _bird _key _value))
  (let ()
    (block jreturn
        (let ((jswitch _key))
            (cond
                ((or (equal jswitch "MaxSpeed"))
                (setf (slot-value _bird 'f_speed) (max 0 _value))
                nil)
                ((or (equal jswitch "MaxAcceleration"))
                (setf (slot-value _bird 'f_acceleration) (max 0 _value))
                nil)
                ((or (equal jswitch "AlignmentWeight"))
                (setf (slot-value _bird 'f_alignment) _value)
                nil)
                ((or (equal jswitch "SeparationWeight"))
                (setf (slot-value _bird 'f_separation) _value)
                nil)
                ((or (equal jswitch "CohesionWeight"))
                (setf (slot-value _bird 'f_cohesion) _value)
                nil)
                ((or (equal jswitch "AlignmentRadius"))
                (setf (slot-value _bird 'f_alignmentRadius) (max 0 _value))
                nil)
                ((or (equal jswitch "SeparationRadius"))
                (setf (slot-value _bird 'f_separationRadius) (max 0 _value))
                nil)
                ((or (equal jswitch "CohesionRadius"))
                (setf (slot-value _bird 'f_cohesionRadius) (max 0 _value))
                nil))))))

    
(unless (fboundp 'jm_seek_3) (defgeneric jm_seek_3 (this p1 p2 p3)))
(defmethod jm_seek_3 ((this GDFlock) _layer _target _weight)
  (declare (ignorable this _layer _target _weight))
  (let ()
    (block jreturn
        (jm_seek_4 this _layer (jm_CenterX_0 (slot-value _target 'f_gdObject)) (jm_CenterY_0 (slot-value _target 'f_gdObject)) _weight))))

    
(unless (fboundp 'jm_seek_4) (defgeneric jm_seek_4 (this p1 p2 p3 p4)))
(defmethod jm_seek_4 ((this GDFlock) _layer _x _y _weight)
  (declare (ignorable this _layer _x _y _weight))
  (let ()
    (block jreturn
        (jm_point_3 (jm_bird_1 this _layer) (- _x (coerce (jm_CenterX_0 (slot-value _layer 'f_gdObject)) 'double-float)) (- _y (coerce (jm_CenterY_0 (slot-value _layer 'f_gdObject)) 'double-float)) _weight))))

    
(unless (fboundp 'jm_avoid_5) (defgeneric jm_avoid_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_avoid_5 ((this GDFlock) _layer _x _y _radius _weight)
  (declare (ignorable this _layer _x _y _radius _weight))
  (let (_bird _speed _dx _dy _distance)
  (declare (ignorable _bird _speed _dx _dy _distance))
    (block jreturn
        (setf _bird (jm_bird_1 this _layer))
        (setf _speed (JR.hypot (slot-value _bird 'f_vx) (slot-value _bird 'f_vy)))
        (if (or (= _speed 0.0d0) (<= _radius 0.0d0))
            (progn
            (return-from jreturn)))
        (setf _dx (- _x (coerce (jm_CenterX_0 (slot-value _layer 'f_gdObject)) 'double-float)))
        (setf _dy (- _y (coerce (jm_CenterY_0 (slot-value _layer 'f_gdObject)) 'double-float)))
        (setf _distance (/ (JR.i32 (- (* (slot-value _bird 'f_vy) _dx) (* (slot-value _bird 'f_vx) _dy))) _speed))
        (if (and (> _distance 0.0d0) (< _distance _radius))
            (progn
            (jm_point_3 _bird (- _dy) _dx _weight))
            (if (and (< _distance 0.0d0) (> _distance (- _radius)))
            (progn
            (jm_point_3 _bird _dy (- _dx) _weight)))))))

    
(unless (fboundp 'jm_step_4) (defgeneric jm_step_4 (this p1 p2 p3 p4)))
(defmethod jm_step_4 ((this GDFlock) _layers _frame _elapsed _rotate)
  (declare (ignorable this _layers _frame _elapsed _rotate))
  (let (_size _layer _bird _i _seconds)
  (declare (ignorable _size _layer _bird _i _seconds))
    (block jreturn
        (if (and (jm_containsKey_1 (JR.lexicalField this 'f_stepped) _layers) (eq (jm_get_1 (JR.lexicalField this 'f_stepped) _layers) _frame))
            (progn
            (return-from jreturn)))
        (jm_put_2 (JR.lexicalField this 'f_stepped) _layers _frame)
        (setf _size (jm_size_0 _layers))
        (if (< (length (JR.lexicalField this 'f_birds)) _size)
            (progn
            (setf (JR.lexicalField this 'f_birds) (JR.newArray nil _size))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _size) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (setf _bird (jm_bird_1 this _layer))
            (if (/= (jm_getXP_0 _layer) (JR.round (slot-value _bird 'f_x)))
                (progn
                (setf (slot-value _bird 'f_x) (jm_getXP_0 _layer))))
            (if (/= (jm_getYP_0 _layer) (JR.round (slot-value _bird 'f_y)))
                (progn
                (setf (slot-value _bird 'f_y) (jm_getYP_0 _layer))))
            (setf (slot-value _bird 'f_rotate) _rotate)
            (setf (slot-value _bird 'f_configured) t)
            (setf (aref (JR.lexicalField this 'f_birds) _i) _bird))
                (setf _i (JR.i32 (+ _i 1))))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _size) do
                (block jcontinue
            (jm_steer_2 (aref (JR.lexicalField this 'f_birds) _i) (JR.lexicalField this 'f_birds) _size))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf _seconds (* (max 0 _elapsed) 0.001d0))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _size) do
                (block jcontinue
            (jm_move_2 (aref (JR.lexicalField this 'f_birds) _i) (jm_get_1 _layers _i) _seconds))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_remove_1) (defgeneric jm_remove_1 (this p1)))
(defmethod jm_remove_1 ((this GDFlock) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_flock) _layer))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDFlock))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_flock))
        (jm_clear_0 (JR.lexicalField this 'f_stepped))
        (setf (JR.lexicalField this 'f_birds) (JR.newArray nil 0)))))


(JR.classPackage "GDFlock" "org.allbinary.game.canvas")

