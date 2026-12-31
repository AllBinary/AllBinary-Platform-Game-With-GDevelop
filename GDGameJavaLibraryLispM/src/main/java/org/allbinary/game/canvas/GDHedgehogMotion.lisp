;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Fixed-step ground and air motion on a Tiled polygon profile. 
(defclass GDHedgehogMotion (JObject)
  ((f_bodies :initform nil)))

(defclass GDHedgehogMotion_Body (JObject)
  ((f_x :initform 0.0d0)
   (f_y :initform 0.0d0)
   (f_vx :initform 0.0d0)
   (f_vy :initform 0.0d0)
   (f_grounded :initform nil)
   (f_placed :initform nil)
   (f_left :initform nil)
   (f_right :initform nil)
   (f_jump :initform nil)
   (f_previousJump :initform nil)))

        
(defun GDHedgehogMotion_Body.jnew_1 (_layer)
  (declare (ignorable _layer))
  (let ((this (make-instance 'GDHedgehogMotion_Body)))
    (JR.rememberOuter this)
    (GDHedgehogMotion_Body.jinit_1 this _layer)
    this))

(defun GDHedgehogMotion_Body.jinit_1 (this _layer)
  (declare (ignorable this _layer))
        
        
        
        
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_x) (coerce (jm_getXP_0 _layer) 'double-float))
            (setf (JR.lexicalField this 'f_y) (coerce (jm_getYP_0 _layer) 'double-float))))
  this)


(defclass GDHedgehogMotion_Profile (JObject)
  ((f_edges :initform nil)))

        
(defun GDHedgehogMotion_Profile.jnew_1 (_encoded)
  (declare (ignorable _encoded))
  (let ((this (make-instance 'GDHedgehogMotion_Profile)))
    (JR.rememberOuter this)
    (GDHedgehogMotion_Profile.jinit_1 this _encoded)
    this))

(defun GDHedgehogMotion_Profile.jinit_1 (this _encoded)
  (declare (ignorable this _encoded))
        (setf (slot-value this 'f_edges) (ArrayList.jnew_0))
  (let (_index _edge _end _i)
  (declare (ignorable _index _edge _end _i))
    (block jreturn
            (setf _index 0)
            (block jbreak (loop while (< _index (length _encoded)) do
                    (block jcontinue
                (setf _edge (JR.tagArray "I" (JR.newArray 0 4)))
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (length _edge)) do
                        (block jcontinue
                    (setf _end (JR.indexOf _encoded (char-code #\,) _index))
                    (setf (aref _edge _i) (Integer.jm_parseInt_1 (JR.substring _encoded _index _end)))
                    (setf _index (JR.i32 (+ _end 1))))
                        (setf _i (JR.i32 (+ _i 1))))))
                (jm_add_1 (JR.lexicalField this 'f_edges) _edge))))))
  this)

        
(unless (fboundp 'jm_support_4) (defgeneric jm_support_4 (this p1 p2 p3 p4)))
(defmethod jm_support_4 ((this GDHedgehogMotion_Profile) _x _bottom _above _below)
  (declare (ignorable this _x _bottom _above _below))
  (let (_nearest _edge _y _i)
  (declare (ignorable _nearest _edge _y _i))
    (block jreturn
            (setf _nearest (Double.jstatic_POSITIVE_INFINITY))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_edges))) do
                    (block jcontinue
                (setf _edge (jm_get_1 (JR.lexicalField this 'f_edges) _i))
                (if (or (< _x (coerce (aref _edge 0) 'double-float)) (>= _x (coerce (aref _edge 2) 'double-float)))
                    (progn
                    (return-from jcontinue)))
                (setf _y (+ (coerce (aref _edge 1) 'double-float) (/ (* (- _x (coerce (aref _edge 0) 'double-float)) (coerce (JR.i32 (- (aref _edge 3) (aref _edge 1))) 'double-float)) (coerce (JR.i32 (- (aref _edge 2) (aref _edge 0))) 'double-float))))
                (if (and (<= (- _bottom _above) _y) (<= _y (+ _bottom _below)))
                    (progn
                    (setf _nearest (min _nearest _y)))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (return-from jreturn _nearest))))


(defun GDHedgehogMotion.jnew_0 ()
  (let ((this (make-instance 'GDHedgehogMotion)))
    (GDHedgehogMotion.jinit_0 this)
    this))

(defun GDHedgehogMotion.jinit_0 (this)
    (setf (slot-value this 'f_bodies) (IdentityHashMap.jnew_0))
  this)

    
(unless (fboundp 'jm_body_1) (defgeneric jm_body_1 (this p1)))
(defmethod jm_body_1 ((this GDHedgehogMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_bodies) _layer (let ((*JR.enclosingInstance* this)) (GDHedgehogMotion_Body.jnew_1 _layer)))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_bodies) _layer)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDHedgehogMotion))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_bodies)))))

    
(unless (fboundp 'jm_control_2) (defgeneric jm_control_2 (this p1 p2)))
(defmethod jm_control_2 ((this GDHedgehogMotion) _layer _control)
  (declare (ignorable this _layer _control))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (if (equal "Left" _control)
            (progn
            (setf (slot-value _body 'f_left) t))
            (if (equal "Right" _control)
            (progn
            (setf (slot-value _body 'f_right) t))
            (if (equal "Jump" _control)
            (progn
            (setf (slot-value _body 'f_jump) t))))))))

    
(defun GDHedgehogMotion.jm_approach_3 (_value _target _change)
  (declare (ignorable _value _target _change))
  (let ()
    (block jreturn
        (return-from jreturn (if (< _value _target) (min _target (+ _value _change)) (max _target (- _value _change)))))))

    
(unless (fboundp 'jm_step_17) (defgeneric jm_step_17 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17)))
(defmethod jm_step_17 ((this GDHedgehogMotion) _layer _state _profile _milliseconds _name _controls _gravity _jump _maxSpeed _fallLimit _acceleration _airAcceleration _friction _braking _jumpReducer _originToFoot _sensor)
  (declare (ignorable this _layer _state _profile _milliseconds _name _controls _gravity _jump _maxSpeed _fallLimit _acceleration _airAcceleration _friction _braking _jumpReducer _originToFoot _sensor))
  (let (_body _anyType _foot _direction _steps _dt _bottom _rate _dx _dy _snap _surface _i _prefix)
  (declare (ignorable _body _anyType _foot _direction _steps _dt _bottom _rate _dx _dy _snap _surface _i _prefix))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (setf _anyType (slot-value _layer 'f_gdObject))
        (setf _foot (coerce (slot-value _anyType 'f_height) 'double-float))
        (if _controls
            (progn
            (setf (slot-value _body 'f_left) (logior (slot-value _body 'f_left) (jm_held_1 _state "Left")))
            (setf (slot-value _body 'f_right) (logior (slot-value _body 'f_right) (jm_held_1 _state "Right")))
            (setf (slot-value _body 'f_jump) (logior (slot-value _body 'f_jump) (jm_held_1 _state "Space")))))
        (if (or (not (eq (JR.round (slot-value _body 'f_x)) (jm_getXP_0 _layer))) (not (eq (JR.round (slot-value _body 'f_y)) (jm_getYP_0 _layer))))
            (progn
            (setf (slot-value _body 'f_x) (jm_getXP_0 _layer))
            (setf (slot-value _body 'f_y) (jm_getYP_0 _layer))
            (setf (slot-value _body 'f_grounded) nil)))
        (if (not (slot-value _body 'f_placed))
            (progn
            (setf (slot-value _body 'f_y) (JR.i32 (- (slot-value _body 'f_y) (- _foot _originToFoot))))
            (setf (slot-value _body 'f_placed) t)))
        (setf _direction (JR.i32 (- (if (slot-value _body 'f_right) 1 0) (if (slot-value _body 'f_left) 1 0))))
        (if (and (and (not (slot-value _body 'f_jump)) (slot-value _body 'f_previousJump)) (< (slot-value _body 'f_vy) (* (- _jump) _jumpReducer)))
            (progn
            (setf (slot-value _body 'f_vy) (* (- _jump) _jumpReducer))))
        (setf _steps (max 1 (JR.i32 (fceiling (/ (min 100 _milliseconds) 8.0d0)))))
        (setf _dt (JR.idiv (* (min 100 _milliseconds) 0.001d0) _steps))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _steps) do
                (block jcontinue
            (setf _bottom (+ (slot-value _body 'f_y) _foot))
            (setf _rate (if (slot-value _body 'f_grounded) (if (= _direction 0) _friction (if (< (JR.i32 (* (slot-value _body 'f_vx) _direction)) 0) _braking _acceleration)) _airAcceleration))
            (if (or (/= _direction 0) (slot-value _body 'f_grounded))
                (progn
                (setf (slot-value _body 'f_vx) (GDHedgehogMotion.jm_approach_3 (slot-value _body 'f_vx) (* (coerce _direction 'double-float) _maxSpeed) (* _rate _dt)))))
            (if (and (and (slot-value _body 'f_grounded) (slot-value _body 'f_jump)) (not (slot-value _body 'f_previousJump)))
                (progn
                (setf (slot-value _body 'f_vy) (- _jump))
                (setf (slot-value _body 'f_grounded) nil)))
            (setf _dx (* (slot-value _body 'f_vx) _dt))
            (setf (slot-value _body 'f_x) (JR.i32 (+ (slot-value _body 'f_x) _dx)))
            (setf (slot-value _body 'f_vy) (min _fallLimit (+ (slot-value _body 'f_vy) (* _gravity _dt))))
            (setf _dy (* (slot-value _body 'f_vy) _dt))
            (setf _snap (if (slot-value _body 'f_grounded) (max 3 (JR.i32 (+ (abs _dx) 1))) 1))
            (setf _surface (jm_support_4 _profile (+ (slot-value _body 'f_x) _sensor) _bottom _snap (max _snap _dy)))
            (if (and (>= (slot-value _body 'f_vy) 0) (Double.jm_isFinite_1 _surface))
                (progn
                (setf (slot-value _body 'f_y) (- _surface _foot))
                (setf (slot-value _body 'f_vy) 0)
                (setf (slot-value _body 'f_grounded) t))
                (progn
                (setf (slot-value _body 'f_grounded) nil)
                (setf (slot-value _body 'f_y) (JR.i32 (+ (slot-value _body 'f_y) _dy))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_setX_1 _anyType (JR.i32 (JR.round (slot-value _body 'f_x))))
        (jm_setY_1 _anyType (JR.i32 (JR.round (slot-value _body 'f_y))))
        (jm_updatePosition_0 _layer)
        (setf _prefix (JR.concat (JR.concat "__behavior." _name) "."))
        (jm_set_3 (slot-value _state 'f_variables) _anyType (JR.concat _prefix "GroundSpeed") (slot-value _body 'f_vx))
        (jm_set_3 (slot-value _state 'f_variables) _anyType (JR.concat _prefix "SpeedX") (slot-value _body 'f_vx))
        (jm_set_3 (slot-value _state 'f_variables) _anyType (JR.concat _prefix "SpeedY") (slot-value _body 'f_vy))
        (jm_set_3 (slot-value _state 'f_variables) _anyType (JR.concat _prefix "IsOnFloor") (slot-value _body 'f_grounded))
        (jm_set_3 (slot-value _state 'f_variables) _anyType (JR.concat _prefix "IsJumping") (and (not (slot-value _body 'f_grounded)) (< (slot-value _body 'f_vy) 0)))
        (jm_set_3 (slot-value _state 'f_variables) _anyType (JR.concat _prefix "IsLeftKeyPressed") (slot-value _body 'f_left))
        (jm_set_3 (slot-value _state 'f_variables) _anyType (JR.concat _prefix "IsRightKeyPressed") (slot-value _body 'f_right))
        (setf (slot-value _body 'f_previousJump) (slot-value _body 'f_jump))
        (setf (slot-value _body 'f_left) nil)
        (setf (slot-value _body 'f_right) nil)
        (setf (slot-value _body 'f_jump) nil))))


(JR.classPackage "GDHedgehogMotion" "org.allbinary.game.canvas")

