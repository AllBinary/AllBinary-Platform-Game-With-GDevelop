;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
(defclass GDPlatformMotion (JObject)
  ((f_bodies :initform nil)
   (f_bounds :initform nil)
   (f_surfaces :initform nil)
   (f_ladders :initform nil)))

(defclass GDPlatformMotion_Body (JObject)
  ((f_controls :initform nil)
   (f_vx :initform 0.0d0)
   (f_vy :initform 0.0d0)
   (f_remainderX :initform 0.0d0)
   (f_remainderY :initform 0.0d0)
   (f_grounded :initform nil)
   (f_footOrigin :initform nil)
   (f_graceMillis :initform 0)
   (f_remainingMillis :initform 0)
   (f_initialStep :initform nil)
   (f_paused :initform nil)
   (f_canJump :initform nil)
   (f_jump :initform nil)
   (f_jumpHeld :initform nil)
   (f_touchJumpHeld :initform nil)
   (f_jumpSpeed :initform 0.0d0)
   (f_customJumpSpeed :initform nil)
   (f_evaluator :initform nil)
   (f_customSustain :initform nil)
   (f_gravity :initform 0.0d0)
   (f_maxFall :initform 0.0d0)
   (f_customGravity :initform nil)
   (f_customMaxFall :initform nil)
   (f_flightTime :initform 0.0d0)
   (f_flightSpeed :initform 0.0d0)
   (f_flightSustain :initform 0.0d0)
   (f_sustainLeft :initform 0.0d0)
   (f_sustainDuration :initform 0.0d0)
   (f_diving :initform nil)
   (f_requestDive :initform nil)
   (f_dashHeld :initform nil)
   (f_dashing :initform nil)
   (f_dashReady :initform nil)
   (f_facing :initform 0)
   (f_dashTime :initform 0.0d0)
   (f_dashInitial :initform 0.0d0)
   (f_dashAcceleration :initform 0.0d0)
   (f_dashMax :initform 0.0d0)
   (f_dashGravity :initform 0.0d0)
   (f_minDuration :initform 0.0d0)
   (f_maxDuration :initform 0.0d0)
   (f_diveSpeed :initform 0.0d0)
   (f_diveGravity :initform 0.0d0)
   (f_diveLimit :initform 0.0d0)
   (f_move :initform 0)
   (f_speedLimit :initform 0.0d0)
   (f_maxSpeed :initform 0.0d0)
   (f_ignoreControls :initform nil)
   (f_jumpThrough :initform nil)
   (f_climbing :initform nil)
   (f_grabLadder :initform nil)
   (f_climb :initform 0)))

(defun GDPlatformMotion_Body.jnew_0 ()
  (let ((this (make-instance 'GDPlatformMotion_Body)))
    (JR.rememberOuter this)
    (GDPlatformMotion_Body.jinit_0 this)
    this))

(defun GDPlatformMotion_Body.jinit_0 (this)
        (setf (slot-value this 'f_controls) (JR.newArray nil 0))
        
        
        
        
        
        
        (setf (slot-value this 'f_graceMillis) (JR.i64 (JR.i32 (- 1))))
        
        (setf (slot-value this 'f_initialStep) t)
        
        (setf (slot-value this 'f_canJump) t)
        
        
        
        
        
        
        
        (setf (slot-value this 'f_gravity) 1000.0d0)
        (setf (slot-value this 'f_maxFall) 700.0d0)
        
        
        
        
        
        
        
        
        
        
        
        (setf (slot-value this 'f_dashReady) t)
        (setf (slot-value this 'f_facing) 1)
        
        
        
        
        
        
        
        
        
        
        
        (setf (slot-value this 'f_speedLimit) (coerce (JR.i32 (- 1)) 'double-float))
        
        
        
        
        
        
  this)


(defvar GDPlatformMotion.jcell_WHOLE_OBJECT :jnone)
(defun GDPlatformMotion.jstatic_WHOLE_OBJECT ()
  (when (eq GDPlatformMotion.jcell_WHOLE_OBJECT :jnone) (setf GDPlatformMotion.jcell_WHOLE_OBJECT (JR.tagArray "I" (JR.newArray 0 0))))
  GDPlatformMotion.jcell_WHOLE_OBJECT)
(defun (setf GDPlatformMotion.jstatic_WHOLE_OBJECT) (value) (setf GDPlatformMotion.jcell_WHOLE_OBJECT value))

(defun GDPlatformMotion.jnew_0 ()
  (let ((this (make-instance 'GDPlatformMotion)))
    (GDPlatformMotion.jinit_0 this)
    this))

(defun GDPlatformMotion.jinit_0 (this)
    (setf (slot-value this 'f_bodies) (WeakHashMap.jnew_0))
    (setf (slot-value this 'f_bounds) (IdentityHashMap.jnew_0))
    (setf (slot-value this 'f_surfaces) (ArrayList.jnew_0))
    (setf (slot-value this 'f_ladders) (ArrayList.jnew_0))
  this)

    
(unless (fboundp 'jm_body_1) (defgeneric jm_body_1 (this p1)))
(defmethod jm_body_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_bodies) _layer (let ((*JR.enclosingInstance* this)) (GDPlatformMotion_Body.jnew_0)))))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_bodies) _layer)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDPlatformMotion))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_surfaces))
        (jm_clear_0 (JR.lexicalField this 'f_ladders))
        (jm_clear_0 (JR.lexicalField this 'f_bodies))
        (jm_clear_0 (JR.lexicalField this 'f_bounds)))))

    
(unless (fboundp 'jm_beginFrame_0) (defgeneric jm_beginFrame_0 (this)))
(defmethod jm_beginFrame_0 ((this GDPlatformMotion))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_surfaces))
        (jm_clear_0 (JR.lexicalField this 'f_ladders)))))

    
(unless (fboundp 'jm_addLadders_1) (defgeneric jm_addLadders_1 (this p1)))
(defmethod jm_addLadders_1 ((this GDPlatformMotion) _platforms)
  (declare (ignorable this _platforms))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_ladders) _platforms))))

    
(unless (fboundp 'jm_addLadders_2) (defgeneric jm_addLadders_2 (this p1 p2)))
(defmethod jm_addLadders_2 ((this GDPlatformMotion) _platforms _rectangles)
  (declare (ignorable this _platforms _rectangles))
  (let ()
    (block jreturn
        (jm_addLadders_1 this _platforms)
        (jm_put_2 (JR.lexicalField this 'f_bounds) _platforms _rectangles))))

    
(unless (fboundp 'jm_addJumpThroughTiles_2) (defgeneric jm_addJumpThroughTiles_2 (this p1 p2)))
(defmethod jm_addJumpThroughTiles_2 ((this GDPlatformMotion) _platforms _rectangles)
  (declare (ignorable this _platforms _rectangles))
  (let (_i)
  (declare (ignorable _i))
    (block jreturn
        (jm_addSurfaces_2 this _platforms _rectangles)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _platforms)) do
                (block jcontinue
            (jm_jumpThrough_2 this (jm_get_1 _platforms _i) t))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_onLadder_1) (defgeneric jm_onLadder_1 (this p1)))
(defmethod jm_onLadder_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_body_1 this _layer) 'f_climbing)))))

    
(unless (fboundp 'jm_nearLadder_1) (defgeneric jm_nearLadder_1 (this p1)))
(defmethod jm_nearLadder_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let (_mid _ladder _rectangles _left _top _r _i _list)
  (declare (ignorable _mid _ladder _rectangles _left _top _r _i _list))
    (block jreturn
        (setf _mid (JR.i32 (+ (jm_getXP_0 _layer) (JR.idiv (slot-value (slot-value _layer 'f_gdObject) 'f_width) 2))))
        (let* ((jitems (JR.lexicalField this 'f_ladders)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_list (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 _list)) do
                    (block jcontinue
                (setf _ladder (jm_get_1 _list _i))
                (if (jm_isDestroyed_0 _ladder)
                    (progn
                    (return-from jcontinue)))
                (if (jm_containsKey_1 (JR.lexicalField this 'f_bounds) _list)
                    (progn
                    (setf _rectangles (jm_get_1 (JR.lexicalField this 'f_bounds) _list))
                    (progn
                        (setf _r 0)
                        (block jbreak (loop while (< _r (length _rectangles)) do
                            (block jcontinue
                        (setf _left (JR.i32 (+ (jm_getXP_0 _ladder) (aref _rectangles _r))))
                        (setf _top (JR.i32 (+ (jm_getYP_0 _ladder) (aref _rectangles (JR.i32 (+ _r 1))))))
                        (if (and (and (and (>= _mid _left) (< _mid (JR.i32 (+ _left (aref _rectangles (JR.i32 (+ _r 2))))))) (> (jm_getY2_0 _layer) _top)) (< (jm_getYP_0 _layer) (JR.i32 (+ _top (aref _rectangles (JR.i32 (+ _r 3)))))))
                            (progn
                            (return-from jreturn t))))
                            (setf _r (JR.i32 (+ _r 4))))))
                    (return-from jcontinue)))
                (if (and (and (and (>= _mid (jm_getXP_0 _ladder)) (< _mid (jm_getX2_0 _ladder))) (> (jm_getY2_0 _layer) (jm_getYP_0 _ladder))) (< (jm_getYP_0 _layer) (jm_getY2_0 _ladder)))
                    (progn
                    (return-from jreturn t))))
                    (setf _i (JR.i32 (+ _i 1)))))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_addSurfaces_1) (defgeneric jm_addSurfaces_1 (this p1)))
(defmethod jm_addSurfaces_1 ((this GDPlatformMotion) _platforms)
  (declare (ignorable this _platforms))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_surfaces) _platforms))))

    
(unless (fboundp 'jm_contains_3) (defgeneric jm_contains_3 (this p1 p2 p3)))
(defmethod jm_contains_3 ((this GDPlatformMotion) _target _x _y)
  (declare (ignorable this _target _x _y))
  (let (_rectangles _left _top _r _list)
  (declare (ignorable _rectangles _left _top _r _list))
    (block jreturn
        (let* ((jitems (jm_keySet_0 (JR.lexicalField this 'f_bounds))) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_list (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (jm_contains_1 _list _target))
                (progn
                (return-from jcontinue)))
            (setf _rectangles (jm_get_1 (JR.lexicalField this 'f_bounds) _list))
            (progn
                (setf _r 0)
                (block jbreak (loop while (< _r (length _rectangles)) do
                    (block jcontinue
                (setf _left (JR.i32 (+ (jm_getXP_0 _target) (aref _rectangles _r))))
                (setf _top (JR.i32 (+ (jm_getYP_0 _target) (aref _rectangles (JR.i32 (+ _r 1))))))
                (if (and (and (and (>= _x _left) (< _x (JR.i32 (+ _left (aref _rectangles (JR.i32 (+ _r 2))))))) (>= _y _top)) (< _y (JR.i32 (+ _top (aref _rectangles (JR.i32 (+ _r 3)))))))
                    (progn
                    (return-from jreturn t))))
                    (setf _r (JR.i32 (+ _r 4))))))
            (return-from jreturn nil))))))
        (return-from jreturn (and (and (and (>= _x (jm_getXP_0 _target)) (< _x (jm_getX2_0 _target))) (>= _y (jm_getYP_0 _target))) (< _y (jm_getY2_0 _target)))))))

    
(unless (fboundp 'jm_addSurfaces_2) (defgeneric jm_addSurfaces_2 (this p1 p2)))
(defmethod jm_addSurfaces_2 ((this GDPlatformMotion) _platforms _rectangles)
  (declare (ignorable this _platforms _rectangles))
  (let ()
    (block jreturn
        (jm_addSurfaces_1 this _platforms)
        (jm_put_2 (JR.lexicalField this 'f_bounds) _platforms _rectangles))))

    
(unless (fboundp 'jm_falling_1) (defgeneric jm_falling_1 (this p1)))
(defmethod jm_falling_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (> (slot-value (jm_body_1 this _layer) 'f_vy) 0)))))

    
(unless (fboundp 'jm_grounded_1) (defgeneric jm_grounded_1 (this p1)))
(defmethod jm_grounded_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_body_1 this _layer) 'f_grounded)))))

    
(unless (fboundp 'jm_markFootOrigin_1) (defgeneric jm_markFootOrigin_1 (this p1)))
(defmethod jm_markFootOrigin_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (setf (slot-value (jm_body_1 this _layer) 'f_footOrigin) t))))

    
(unless (fboundp 'jm_canJump_1) (defgeneric jm_canJump_1 (this p1)))
(defmethod jm_canJump_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (return-from jreturn (and (not (slot-value _body 'f_paused)) (or (slot-value _body 'f_canJump) (> (slot-value _body 'f_remainingMillis) 0)))))))

    
(unless (fboundp 'jm_allowJump_1) (defgeneric jm_allowJump_1 (this p1)))
(defmethod jm_allowJump_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (setf (slot-value (jm_body_1 this _layer) 'f_canJump) t))))

    
(unless (fboundp 'jm_jumpSpeed_1) (defgeneric jm_jumpSpeed_1 (this p1)))
(defmethod jm_jumpSpeed_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_body_1 this _layer) 'f_jumpSpeed)))))

    
(unless (fboundp 'jm_configureEvaluator_6) (defgeneric jm_configureEvaluator_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_configureEvaluator_6 ((this GDPlatformMotion) _characters _gravity _maxFall _maxSpeed _sustain _height)
  (declare (ignorable this _characters _gravity _maxFall _maxSpeed _sustain _height))
  (let (_layer _body _index)
  (declare (ignorable _layer _body _index))
    (block jreturn
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 _characters)) do
                (block jcontinue
            (setf _layer (jm_get_1 _characters _index))
            (setf _body (jm_body_1 this _layer))
            (if (slot-value _body 'f_evaluator)
                (progn
                (return-from jcontinue)))
            (setf (slot-value _body 'f_evaluator) t)
            (setf (slot-value _body 'f_gravity) _gravity)
            (setf (slot-value _body 'f_maxFall) _maxFall)
            (setf (slot-value _body 'f_maxSpeed) _maxSpeed)
            (jm_setJumpSustain_2 this _layer _sustain)
            (jm_jumpHeight_2 this _layer _height))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_gravity_1) (defgeneric jm_gravity_1 (this p1)))
(defmethod jm_gravity_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_body_1 this _layer) 'f_gravity)))))

    
(unless (fboundp 'jm_maxFall_1) (defgeneric jm_maxFall_1 (this p1)))
(defmethod jm_maxFall_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_body_1 this _layer) 'f_maxFall)))))

    
(unless (fboundp 'jm_sustain_1) (defgeneric jm_sustain_1 (this p1)))
(defmethod jm_sustain_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_body_1 this _layer) 'f_sustainDuration)))))

    
(unless (fboundp 'jm_gravity_2) (defgeneric jm_gravity_2 (this p1 p2)))
(defmethod jm_gravity_2 ((this GDPlatformMotion) _layer _value)
  (declare (ignorable this _layer _value))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (setf (slot-value _body 'f_gravity) (max 0 _value))
        (setf (slot-value _body 'f_customGravity) t))))

    
(unless (fboundp 'jm_maxFall_2) (defgeneric jm_maxFall_2 (this p1 p2)))
(defmethod jm_maxFall_2 ((this GDPlatformMotion) _layer _value)
  (declare (ignorable this _layer _value))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (setf (slot-value _body 'f_maxFall) (max 0 _value))
        (setf (slot-value _body 'f_customMaxFall) t))))

    
(unless (fboundp 'jm_sustain_2) (defgeneric jm_sustain_2 (this p1 p2)))
(defmethod jm_sustain_2 ((this GDPlatformMotion) _layer _value)
  (declare (ignorable this _layer _value))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (setf (slot-value _body 'f_sustainDuration) (max 0 _value))
        (setf (slot-value _body 'f_customSustain) t))))

    
(unless (fboundp 'jm_jumpHeight_2) (defgeneric jm_jumpHeight_2 (this p1 p2)))
(defmethod jm_jumpHeight_2 ((this GDPlatformMotion) _layer _height)
  (declare (ignorable this _layer _height))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (jm_jumpSpeed_2 this _layer (GDPlatformerTrajectory.jm_speedForHeight_4 _height (slot-value _body 'f_sustainDuration) (slot-value _body 'f_gravity) (slot-value _body 'f_maxFall))))))

    
(unless (fboundp 'jm_drawJump_2) (defgeneric jm_drawJump_2 (this p1 p2)))
(defmethod jm_drawJump_2 ((this GDPlatformMotion) _layer _painter)
  (declare (ignorable this _layer _painter))
  (let (_body _frequency _samples _x _held _released _speed _time _index)
  (declare (ignorable _body _frequency _samples _x _held _released _speed _time _index))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (setf _frequency 30)
        (setf _samples (JR.i32 (* 3 _frequency)))
        (setf _x (JR.tagArray "I" (JR.newArray 0 _samples)))
        (setf _held (JR.tagArray "I" (JR.newArray 0 _samples)))
        (setf _released (JR.tagArray "I" (JR.newArray 0 _samples)))
        (setf _speed (jm_maximumSpeed_1 this _layer))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _samples) do
                (block jcontinue
            (setf _time (/ (coerce _index 'double-float) (coerce _frequency 'double-float)))
            (setf (aref _x _index) (JR.i32 (JR.round (* _speed _time))))
            (setf (aref _held _index) (JR.i32 (JR.round (GDPlatformerTrajectory.jm_jumpY_5 _time (slot-value _body 'f_sustainDuration) (slot-value _body 'f_jumpSpeed) (slot-value _body 'f_gravity) (slot-value _body 'f_maxFall)))))
            (setf (aref _released _index) (JR.i32 (JR.round (GDPlatformerTrajectory.jm_jumpY_5 _time 0 (slot-value _body 'f_jumpSpeed) (slot-value _body 'f_gravity) (slot-value _body 'f_maxFall))))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_drawBand_3 _painter _x _held _released))))

    
(unless (fboundp 'jm_evaluateJump_4) (defgeneric jm_evaluateJump_4 (this p1 p2 p3 p4)))
(defmethod jm_evaluateJump_4 ((this GDPlatformMotion) _layer _property _value _sustain)
  (declare (ignorable this _layer _property _value _sustain))
  (let (_body _speed _peak)
  (declare (ignorable _body _speed _peak))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (setf _speed (slot-value _body 'f_jumpSpeed))
        (if (equal _property "JumpY")
            (progn
            (return-from jreturn (GDPlatformerTrajectory.jm_jumpY_5 _value _sustain _speed (slot-value _body 'f_gravity) (slot-value _body 'f_maxFall)))))
        (if (or (equal _property "JumpPeakTime") (equal _property "JumpPeakY"))
            (progn
            (setf _peak (GDPlatformerTrajectory.jm_peakTime_4 _sustain _speed (slot-value _body 'f_gravity) (slot-value _body 'f_maxFall)))
            (return-from jreturn (if (equal _property "JumpPeakTime") _peak (GDPlatformerTrajectory.jm_jumpY_5 _peak _sustain _speed (slot-value _body 'f_gravity) (slot-value _body 'f_maxFall))))))
        (return-from jreturn (GDPlatformerTrajectory.jm_crossingTime_6 _value (equal _property "JumpDownTime") _sustain _speed (slot-value _body 'f_gravity) (slot-value _body 'f_maxFall))))))

    
(unless (fboundp 'jm_jumpSpeed_2) (defgeneric jm_jumpSpeed_2 (this p1 p2)))
(defmethod jm_jumpSpeed_2 ((this GDPlatformMotion) _layer _value)
  (declare (ignorable this _layer _value))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (setf (slot-value _body 'f_jumpSpeed) (max 0 _value))
        (setf (slot-value _body 'f_customJumpSpeed) t))))

    
(unless (fboundp 'jm_coyoteTime_2) (defgeneric jm_coyoteTime_2 (this p1 p2)))
(defmethod jm_coyoteTime_2 ((this GDPlatformMotion) _layer _seconds)
  (declare (ignorable this _layer _seconds))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (if (slot-value _body 'f_initialStep)
            (progn
            (setf (slot-value _body 'f_canJump) nil)))
        (setf (slot-value _body 'f_graceMillis) (max 0 (JR.round (* _seconds 1000.0d0)))))))

    
(unless (fboundp 'jm_canCoyoteJump_1) (defgeneric jm_canCoyoteJump_1 (this p1)))
(defmethod jm_canCoyoteJump_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (> (slot-value (jm_body_1 this _layer) 'f_remainingMillis) 0)))))

    
(unless (fboundp 'jm_jumping_1) (defgeneric jm_jumping_1 (this p1)))
(defmethod jm_jumping_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (and (not (jm_onLadder_1 this _layer)) (< (slot-value (jm_body_1 this _layer) 'f_vy) 0))))))

    
(unless (fboundp 'jm_hasBodies_0) (defgeneric jm_hasBodies_0 (this)))
(defmethod jm_hasBodies_0 ((this GDPlatformMotion))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (not (jm_isEmpty_0 (JR.lexicalField this 'f_bodies)))))))

    
(unless (fboundp 'jm_usesLayerBounds_1) (defgeneric jm_usesLayerBounds_1 (this p1)))
(defmethod jm_usesLayerBounds_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (and (jm_containsKey_1 (JR.lexicalField this 'f_bodies) _layer) (> (slot-value (jm_body_1 this _layer) 'f_maxSpeed) 0))))))

    
(unless (fboundp 'jm_horizontalSpeed_1) (defgeneric jm_horizontalSpeed_1 (this p1)))
(defmethod jm_horizontalSpeed_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_body_1 this _layer) 'f_vx)))))

    
(unless (fboundp 'jm_moving_1) (defgeneric jm_moving_1 (this p1)))
(defmethod jm_moving_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (return-from jreturn (or (or (not (eq (slot-value _body 'f_vx) 0)) (not (eq (slot-value _body 'f_vy) 0))) (not (eq (slot-value _body 'f_move) 0)))))))

    
(unless (fboundp 'jm_movingEvenALittle_1) (defgeneric jm_movingEvenALittle_1 (this p1)))
(defmethod jm_movingEvenALittle_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (return-from jreturn (or (not (eq (slot-value _body 'f_vx) 0)) (not (eq (slot-value _body 'f_vy) 0)))))))

    
(unless (fboundp 'jm_setMaximumSpeed_2) (defgeneric jm_setMaximumSpeed_2 (this p1 p2)))
(defmethod jm_setMaximumSpeed_2 ((this GDPlatformMotion) _layer _value)
  (declare (ignorable this _layer _value))
  (let ()
    (block jreturn
        (setf (slot-value (jm_body_1 this _layer) 'f_speedLimit) (max 0 _value)))))

    
(unless (fboundp 'jm_maximumSpeed_1) (defgeneric jm_maximumSpeed_1 (this p1)))
(defmethod jm_maximumSpeed_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (return-from jreturn (if (>= (slot-value _body 'f_speedLimit) 0) (slot-value _body 'f_speedLimit) (slot-value _body 'f_maxSpeed))))))

    
(unless (fboundp 'jm_ignoreControls_2) (defgeneric jm_ignoreControls_2 (this p1 p2)))
(defmethod jm_ignoreControls_2 ((this GDPlatformMotion) _layer _ignore)
  (declare (ignorable this _layer _ignore))
  (let ()
    (block jreturn
        (setf (slot-value (jm_body_1 this _layer) 'f_ignoreControls) _ignore))))

    
(unless (fboundp 'jm_jumpThrough_2) (defgeneric jm_jumpThrough_2 (this p1 p2)))
(defmethod jm_jumpThrough_2 ((this GDPlatformMotion) _layer _jumpThrough)
  (declare (ignorable this _layer _jumpThrough))
  (let ()
    (block jreturn
        (setf (slot-value (jm_body_1 this _layer) 'f_jumpThrough) _jumpThrough))))

    
(unless (fboundp 'jm_active_2) (defgeneric jm_active_2 (this p1 p2)))
(defmethod jm_active_2 ((this GDPlatformMotion) _layer _active)
  (declare (ignorable this _layer _active))
  (let ()
    (block jreturn
        (setf (slot-value (jm_body_1 this _layer) 'f_paused) (not _active)))))

    
(unless (fboundp 'jm_configureDive_4) (defgeneric jm_configureDive_4 (this p1 p2 p3 p4)))
(defmethod jm_configureDive_4 ((this GDPlatformMotion) _layer _speed _gravity _limit)
  (declare (ignorable this _layer _speed _gravity _limit))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (setf (slot-value _body 'f_diveSpeed) _speed)
        (setf (slot-value _body 'f_diveGravity) _gravity)
        (setf (slot-value _body 'f_diveLimit) _limit))))

    
(unless (fboundp 'jm_configureDash_7) (defgeneric jm_configureDash_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_configureDash_7 ((this GDPlatformMotion) _layer _initial _acceleration _maximum _gravity _minimumTime _maximumTime)
  (declare (ignorable this _layer _initial _acceleration _maximum _gravity _minimumTime _maximumTime))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (setf (slot-value _body 'f_dashInitial) _initial)
        (setf (slot-value _body 'f_dashAcceleration) _acceleration)
        (setf (slot-value _body 'f_dashMax) _maximum)
        (setf (slot-value _body 'f_dashGravity) _gravity)
        (setf (slot-value _body 'f_minDuration) _minimumTime)
        (setf (slot-value _body 'f_maxDuration) _maximumTime))))

    
(unless (fboundp 'jm_dash_1) (defgeneric jm_dash_1 (this p1)))
(defmethod jm_dash_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (setf (slot-value (jm_body_1 this _layer) 'f_dashHeld) t))))

    
(unless (fboundp 'jm_dive_1) (defgeneric jm_dive_1 (this p1)))
(defmethod jm_dive_1 ((this GDPlatformMotion) _layer)
  (declare (ignorable this _layer))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (if (and (and (and (not (slot-value _body 'f_paused)) (not (slot-value _body 'f_grounded))) (not (slot-value _body 'f_diving))) (not (eq (slot-value _body 'f_vy) 0)))
            (progn
            (setf (slot-value _body 'f_requestDive) t))))))

    
(unless (fboundp 'jm_setJumpSustain_2) (defgeneric jm_setJumpSustain_2 (this p1 p2)))
(defmethod jm_setJumpSustain_2 ((this GDPlatformMotion) _layer _seconds)
  (declare (ignorable this _layer _seconds))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (if (not (slot-value _body 'f_customSustain))
            (progn
            (setf (slot-value _body 'f_sustainDuration) (max 0 _seconds)))))))

    
(unless (fboundp 'jm_mapControls_6) (defgeneric jm_mapControls_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_mapControls_6 ((this GDPlatformMotion) _layer _up _left _down _right _jump)
  (declare (ignorable this _layer _up _left _down _right _jump))
  (let ()
    (block jreturn
        (setf (slot-value (jm_body_1 this _layer) 'f_controls) (vector _up _left _down _right _jump)))))

    
(unless (fboundp 'jm_remappedControls_3) (defgeneric jm_remappedControls_3 (this p1 p2 p3)))
(defmethod jm_remappedControls_3 ((this GDPlatformMotion) _layer _state _defaults)
  (declare (ignorable this _layer _state _defaults))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (if (= (length (slot-value _body 'f_controls)) 0)
            (progn
            (if _defaults
                (progn
                (jm_defaultControls_2 this _layer _state)))
            (return-from jreturn)))
        (if (or (slot-value _body 'f_ignoreControls) (slot-value _body 'f_paused))
            (progn
            (return-from jreturn)))
        (if (jm_held_1 _state (aref (slot-value _body 'f_controls) 0))
            (progn
            (jm_control_2 this _layer "Up")))
        (if (jm_held_1 _state (aref (slot-value _body 'f_controls) 1))
            (progn
            (jm_control_2 this _layer "Left")))
        (if (jm_held_1 _state (aref (slot-value _body 'f_controls) 2))
            (progn
            (jm_control_2 this _layer "Down")))
        (if (jm_held_1 _state (aref (slot-value _body 'f_controls) 3))
            (progn
            (jm_control_2 this _layer "Right")))
        (setf (slot-value _body 'f_jumpHeld) (jm_held_1 _state (aref (slot-value _body 'f_controls) 4)))
        (if (jm_justPressed_1 _state (aref (slot-value _body 'f_controls) 4))
            (progn
            (jm_control_2 this _layer "Jump"))))))

    
(unless (fboundp 'jm_defaultControls_2) (defgeneric jm_defaultControls_2 (this p1 p2)))
(defmethod jm_defaultControls_2 ((this GDPlatformMotion) _layer _state)
  (declare (ignorable this _layer _state))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (if (or (slot-value _body 'f_ignoreControls) (slot-value _body 'f_paused))
            (progn
            (return-from jreturn)))
        (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_ladders)))
            (progn
            (if (jm_held_1 _state "Up")
                (progn
                (jm_control_2 this _layer "Up")))
            (if (jm_held_1 _state "Down")
                (progn
                (jm_control_2 this _layer "Down")))))
        (if (jm_held_1 _state "Left")
            (progn
            (jm_control_2 this _layer "Left")))
        (if (jm_held_1 _state "Right")
            (progn
            (jm_control_2 this _layer "Right")))
        (setf (slot-value _body 'f_jumpHeld) (or (or (jm_held_1 _state "Space") (jm_held_1 _state "Up")) (jm_held_1 _state "LShift")))
        (if (or (or (jm_justPressed_1 _state "Space") (jm_justPressed_1 _state "Up")) (jm_justPressed_1 _state "LShift"))
            (progn
            (jm_control_2 this _layer "Jump"))))))

    
(unless (fboundp 'jm_touchControls_5) (defgeneric jm_touchControls_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_touchControls_5 ((this GDPlatformMotion) _layer _state _mapper _sticks _buttons)
  (declare (ignorable this _layer _state _mapper _sticks _buttons))
  (let (_body _stick _direction _angle _i _pressed)
  (declare (ignorable _body _stick _direction _angle _i _pressed))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (if (or (slot-value _body 'f_paused) (not (jm_enabled_2 _state _layer _mapper)))
            (progn
            (setf (slot-value _body 'f_touchJumpHeld) nil)
            (return-from jreturn)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 _sticks)) do
                (block jcontinue
            (setf _stick (jm_get_1 _sticks _i))
            (if (<= (jm_joystick_2 _state _stick nil) 0.2d0)
                (progn
                (return-from jcontinue)))
            (setf _direction (jm_joystick_2 _state _stick t))
            (setf _angle (abs _direction))
            (if (< _angle 67.5d0)
                (progn
                (jm_control_2 this _layer "Right")))
            (if (> _angle 112.5d0)
                (progn
                (jm_control_2 this _layer "Left")))
            (if (and (and (not (jm_isEmpty_0 (JR.lexicalField this 'f_ladders))) (> _angle 22.5d0)) (< _angle 157.5d0))
                (progn
                (jm_control_2 this _layer (if (< _direction 0.0d0) "Up" "Down"))))
            (return-from jbreak))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf _pressed (jm_pressingAny_1 _state _buttons))
        (if (and _pressed (not (slot-value _body 'f_touchJumpHeld)))
            (progn
            (jm_control_2 this _layer "Jump")))
        (setf (slot-value _body 'f_touchJumpHeld) _pressed)
        (setf (slot-value _body 'f_jumpHeld) (logior (slot-value _body 'f_jumpHeld) _pressed)))))

    
(unless (fboundp 'jm_control_2) (defgeneric jm_control_2 (this p1 p2)))
(defmethod jm_control_2 ((this GDPlatformMotion) _layer _command)
  (declare (ignorable this _layer _command))
  (let (_body)
  (declare (ignorable _body))
    (block jreturn
        (setf _body (jm_body_1 this _layer))
        (if (JR.equalsIgnoreCase "Jump" _command)
            (progn
            (setf (slot-value _body 'f_jump) t)
            (setf (slot-value _body 'f_jumpHeld) t)))
        (if (JR.equalsIgnoreCase "Ladder" _command)
            (progn
            (setf (slot-value _body 'f_grabLadder) t)))
        (if (JR.equalsIgnoreCase "Up" _command)
            (progn
            (setf (slot-value _body 'f_climb) (JR.i32 (- 1)))))
        (if (JR.equalsIgnoreCase "Down" _command)
            (progn
            (setf (slot-value _body 'f_climb) 1)))
        (if (JR.equalsIgnoreCase "Right" _command)
            (progn
            (setf (slot-value _body 'f_move) (JR.i32 (+ (slot-value _body 'f_move) 1)))))
        (if (JR.equalsIgnoreCase "Left" _command)
            (progn
            (setf (slot-value _body 'f_move) (JR.i32 (- (slot-value _body 'f_move) 1))))))))

    
(unless (fboundp 'jm_step_8) (defgeneric jm_step_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_step_8 ((this GDPlatformMotion) _layer _elapsed _gravity _maxFall _jump _maxSpeed _acceleration _deceleration)
  (declare (ignorable this _layer _elapsed _gravity _maxFall _jump _maxSpeed _acceleration _deceleration))
  (let (_body _limit _seconds _ladder _takingOff _sustained _before _after _dx _dy _x _y _height _wasGrounded _fixed _platform _field _grid _rectangles _whole _left _right _top _bottom _footAtTop _startsOnFloor _r _i _platforms)
  (declare (ignorable _body _limit _seconds _ladder _takingOff _sustained _before _after _dx _dy _x _y _height _wasGrounded _fixed _platform _field _grid _rectangles _whole _left _right _top _bottom _footAtTop _startsOnFloor _r _i _platforms))
    (block jreturn
        (if (or (<= _elapsed 0) (jm_isDestroyed_0 _layer))
            (progn
            (return-from jreturn)))
        (setf _body (jm_body_1 this _layer))
        (if (not (slot-value _body 'f_customJumpSpeed))
            (progn
            (setf (slot-value _body 'f_jumpSpeed) _jump)))
        (if (not (slot-value _body 'f_customGravity))
            (progn
            (setf (slot-value _body 'f_gravity) _gravity)))
        (if (not (slot-value _body 'f_customMaxFall))
            (progn
            (setf (slot-value _body 'f_maxFall) _maxFall)))
        (if (slot-value _body 'f_paused)
            (progn
            (return-from jreturn)))
        (setf (slot-value _body 'f_maxSpeed) _maxSpeed)
        (setf _limit (jm_maximumSpeed_1 this _layer))
        (setf _seconds (/ (min _elapsed 100) 1000.0d0))
        (if (> (slot-value _body 'f_remainingMillis) 0)
            (progn
            (setf (slot-value _body 'f_remainingMillis) (max 0 (JR.i64 (- (slot-value _body 'f_remainingMillis) _elapsed))))))
        (setf _ladder (and (and (not (jm_isEmpty_0 (JR.lexicalField this 'f_ladders))) (or (or (slot-value _body 'f_climbing) (slot-value _body 'f_grabLadder)) (not (eq (slot-value _body 'f_climb) 0)))) (jm_nearLadder_1 this _layer)))
        (setf (slot-value _body 'f_climbing) (and _ladder (or (not (slot-value _body 'f_jump)) (not (eq (slot-value _body 'f_climb) 0)))))
        (setf (slot-value _body 'f_grabLadder) nil)
        (if (slot-value _body 'f_climbing)
            (progn
            (setf (slot-value _body 'f_jump) nil)
            (setf (slot-value _body 'f_canJump) t)
            (setf (slot-value _body 'f_sustainLeft) 0)))
        (setf _takingOff (and (or (slot-value _body 'f_canJump) (> (slot-value _body 'f_remainingMillis) 0)) (slot-value _body 'f_jump)))
        (if _takingOff
            (progn
            (setf (slot-value _body 'f_remainingMillis) 0)
            (setf (slot-value _body 'f_vy) (JR.i32 (- (slot-value _body 'f_jumpSpeed))))
            (if (slot-value _body 'f_evaluator)
                (progn
                (setf (slot-value _body 'f_flightTime) 0)
                (setf (slot-value _body 'f_flightSpeed) (slot-value _body 'f_jumpSpeed))
                (setf (slot-value _body 'f_flightSustain) (slot-value _body 'f_sustainDuration))))
            (setf (slot-value _body 'f_sustainLeft) (slot-value _body 'f_sustainDuration))
            (setf (slot-value _body 'f_canJump) nil)))
        (setf (slot-value _body 'f_jump) nil)
        (if (and (not (slot-value _body 'f_dashing)) (not (eq (slot-value _body 'f_move) 0)))
            (progn
            (setf (slot-value _body 'f_facing) (if (< (slot-value _body 'f_move) 0) (JR.i32 (- 1)) 1))))
        (if (and (and (slot-value _body 'f_dashHeld) (slot-value _body 'f_dashReady)) (> (slot-value _body 'f_maxDuration) 0))
            (progn
            (setf (slot-value _body 'f_dashReady) nil)
            (setf (slot-value _body 'f_dashing) t)
            (setf (slot-value _body 'f_dashTime) 0)
            (setf (slot-value _body 'f_vx) (JR.i32 (* (slot-value _body 'f_facing) (slot-value _body 'f_dashInitial))))
            (setf (slot-value _body 'f_vy) 0)
            (setf (slot-value _body 'f_remainderY) 0)))
        (if (and (slot-value _body 'f_dashing) (or (or (slot-value _body 'f_requestDive) (>= (slot-value _body 'f_dashTime) (slot-value _body 'f_maxDuration))) (and (not (slot-value _body 'f_dashHeld)) (>= (slot-value _body 'f_dashTime) (slot-value _body 'f_minDuration)))))
            (progn
            (setf (slot-value _body 'f_dashing) nil)))
        (if (and (and (not (slot-value _body 'f_dashHeld)) (slot-value _body 'f_grounded)) (not (slot-value _body 'f_dashing)))
            (progn
            (setf (slot-value _body 'f_dashReady) t)))
        (setf (slot-value _body 'f_dashHeld) nil)
        (if (slot-value _body 'f_dashing)
            (progn
            (setf (slot-value _body 'f_dashTime) (JR.i32 (+ (slot-value _body 'f_dashTime) _seconds)))
            (setf (slot-value _body 'f_vx) (JR.i32 (* (slot-value _body 'f_facing) (min (slot-value _body 'f_dashMax) (JR.i32 (+ (abs (slot-value _body 'f_vx)) (* (slot-value _body 'f_dashAcceleration) _seconds))))))))
            (if (not (eq (slot-value _body 'f_move) 0))
            (progn
            (setf (slot-value _body 'f_vx) (max (- _limit) (min _limit (JR.i32 (+ (slot-value _body 'f_vx) (* (* (signum (slot-value _body 'f_move)) _acceleration) _seconds)))))))
            (progn
            (setf (slot-value _body 'f_vx) (JR.i32 (* (signum (slot-value _body 'f_vx)) (max 0 (- (abs (slot-value _body 'f_vx)) (* _deceleration _seconds)))))))))
        (setf (slot-value _body 'f_move) 0)
        (if (and (slot-value _body 'f_requestDive) (> (slot-value _body 'f_diveLimit) 0))
            (progn
            (setf (slot-value _body 'f_diving) t)
            (setf (slot-value _body 'f_remainingMillis) 0)
            (setf (slot-value _body 'f_canJump) nil)
            (setf (slot-value _body 'f_vy) (slot-value _body 'f_diveSpeed))
            (setf (slot-value _body 'f_remainderY) 0)))
        (setf (slot-value _body 'f_requestDive) nil)
        (if (and (not (slot-value _body 'f_jumpHeld)) (slot-value _body 'f_evaluator))
            (progn
            (setf (slot-value _body 'f_flightSustain) (min (slot-value _body 'f_flightTime) (slot-value _body 'f_flightSustain)))))
        (if (or (or (or (not (slot-value _body 'f_jumpHeld)) (>= (slot-value _body 'f_vy) 0)) (slot-value _body 'f_dashing)) (slot-value _body 'f_diving))
            (progn
            (setf (slot-value _body 'f_sustainLeft) 0)))
        (setf (slot-value _body 'f_jumpHeld) nil)
        (setf _sustained (min _seconds (slot-value _body 'f_sustainLeft)))
        (setf (slot-value _body 'f_sustainLeft) (JR.i32 (- (slot-value _body 'f_sustainLeft) _sustained)))
        (setf (slot-value _body 'f_remainderX) (JR.i32 (+ (slot-value _body 'f_remainderX) (* (slot-value _body 'f_vx) _seconds))))
        (if (and (and (and (and (slot-value _body 'f_evaluator) (> (slot-value _body 'f_flightSpeed) 0)) (not (slot-value _body 'f_diving))) (not (slot-value _body 'f_dashing))) (not (slot-value _body 'f_climbing)))
            (progn
            (setf _before (GDPlatformerTrajectory.jm_jumpY_5 (slot-value _body 'f_flightTime) (slot-value _body 'f_flightSustain) (slot-value _body 'f_flightSpeed) (slot-value _body 'f_gravity) (slot-value _body 'f_maxFall)))
            (setf (slot-value _body 'f_flightTime) (JR.i32 (+ (slot-value _body 'f_flightTime) _seconds)))
            (setf _after (GDPlatformerTrajectory.jm_jumpY_5 (slot-value _body 'f_flightTime) (slot-value _body 'f_flightSustain) (slot-value _body 'f_flightSpeed) (slot-value _body 'f_gravity) (slot-value _body 'f_maxFall)))
            (setf (slot-value _body 'f_vy) (/ (- _after _before) _seconds))
            (setf (slot-value _body 'f_remainderY) (JR.i32 (+ (slot-value _body 'f_remainderY) (- _after _before)))))
            (progn
            (setf (slot-value _body 'f_flightSpeed) 0)
            (setf (slot-value _body 'f_vy) (if (slot-value _body 'f_diving) (min (slot-value _body 'f_diveLimit) (JR.i32 (+ (slot-value _body 'f_vy) (* (slot-value _body 'f_diveGravity) _seconds)))) (min (slot-value _body 'f_maxFall) (JR.i32 (+ (slot-value _body 'f_vy) (* (if (slot-value _body 'f_dashing) (slot-value _body 'f_dashGravity) (slot-value _body 'f_gravity)) (- _seconds _sustained)))))))
            (if (slot-value _body 'f_climbing)
                (progn
                (setf (slot-value _body 'f_vy) (* (slot-value _body 'f_climb) _limit))))
            (setf (slot-value _body 'f_remainderY) (JR.i32 (+ (slot-value _body 'f_remainderY) (* (slot-value _body 'f_vy) _seconds))))))
        (setf (slot-value _body 'f_climb) 0)
        (setf _dx (JR.i32 (slot-value _body 'f_remainderX)))
        (setf _dy (JR.i32 (slot-value _body 'f_remainderY)))
        (setf (slot-value _body 'f_remainderX) (JR.i32 (- (slot-value _body 'f_remainderX) _dx)))
        (setf (slot-value _body 'f_remainderY) (JR.i32 (- (slot-value _body 'f_remainderY) _dy)))
        (setf _x (JR.i32 (+ (jm_getXP_0 _layer) _dx)))
        (setf _y (JR.i32 (+ (jm_getYP_0 _layer) _dy)))
        (setf _height (JR.i32 (- (jm_getY2_0 _layer) (jm_getYP_0 _layer))))
        (setf _wasGrounded (slot-value _body 'f_grounded))
        (setf (slot-value _body 'f_grounded) nil)
        (let* ((jitems (JR.lexicalField this 'f_surfaces)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_platforms (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _fixed (jm_getOrDefault_2 (JR.lexicalField this 'f_bounds) _platforms (GDPlatformMotion.jstatic_WHOLE_OBJECT)))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 _platforms)) do
                    (block jcontinue
                (setf _platform (jm_get_1 _platforms _i))
                (if (or (eq _platform _layer) (jm_isDestroyed_0 _platform))
                    (progn
                    (return-from jcontinue)))
                (setf _field (not (eq (slot-value _platform 'f_field) (GDMarchingField.jstatic_EMPTY))))
                (setf _grid (not (eq (slot-value _platform 'f_grid) (GDMutableGrid.jstatic_EMPTY))))
                (setf _rectangles (if _field (jm_hitboxes_0 (slot-value _platform 'f_field)) (if _grid (slot-value (slot-value _platform 'f_grid) 'f_bounds) _fixed)))
                (setf _whole (= (length _rectangles) 0))
                (if (and (or _field _grid) _whole)
                    (progn
                    (return-from jcontinue)))
                (progn
                    (setf _r 0)
                    (block jbreak (loop while (< _r (max 4 (length _rectangles))) do
                        (block jcontinue
                    (setf _left (JR.i32 (+ (if _field 0 (jm_getXP_0 _platform)) (if _whole 0 (aref _rectangles _r)))))
                    (setf _right (if _whole (jm_getX2_0 _platform) (JR.i32 (+ _left (aref _rectangles (JR.i32 (+ _r 2)))))))
                    (if (or (>= _x _right) (<= (JR.i32 (+ (jm_getX2_0 _layer) _dx)) _left))
                        (progn
                        (return-from jcontinue)))
                    (setf _top (JR.i32 (+ (if _field 0 (jm_getYP_0 _platform)) (if _whole 0 (aref _rectangles (JR.i32 (+ _r 1)))))))
                    (setf _bottom (if _whole (jm_getY2_0 _platform) (JR.i32 (+ _top (aref _rectangles (JR.i32 (+ _r 3)))))))
                    (setf _footAtTop (and (and (slot-value _body 'f_initialStep) (slot-value _body 'f_footOrigin)) (= (jm_getYP_0 _layer) _top)))
                    (setf _startsOnFloor (and (and (and (or (slot-value _body 'f_initialStep) _grid) (not (slot-value (jm_body_1 this _platform) 'f_jumpThrough))) (or _footAtTop (<= (JR.i32 (+ (jm_getYP_0 _layer) (JR.idiv _height 2))) _top))) (> (jm_getY2_0 _layer) _top)))
                    (if (and (and (>= (slot-value _body 'f_vy) 0) (or (<= (jm_getY2_0 _layer) _top) _startsOnFloor)) (>= (JR.i32 (+ _y _height)) _top))
                        (progn
                        (setf _y (JR.i32 (- _top _height)))
                        (setf (slot-value _body 'f_flightSpeed) 0)
                        (setf (slot-value _body 'f_grounded) t)
                        (setf (slot-value _body 'f_diving) nil)
                        (setf (slot-value _body 'f_canJump) t)
                        (setf (slot-value _body 'f_vy) 0)
                        (setf (slot-value _body 'f_remainderY) 0))
                        (if (and (and (and (not (slot-value (jm_body_1 this _platform) 'f_jumpThrough)) (< (slot-value _body 'f_vy) 0)) (>= (jm_getYP_0 _layer) _bottom)) (<= _y _bottom))
                        (progn
                        (setf _y _bottom)
                        (setf (slot-value _body 'f_flightSpeed) 0)
                        (setf (slot-value _body 'f_vy) 0)
                        (setf (slot-value _body 'f_remainderY) 0)))))
                        (setf _r (JR.i32 (+ _r 4)))))))
                    (setf _i (JR.i32 (+ _i 1)))))))))))
        (if (slot-value _body 'f_grounded)
            (progn
            (setf (slot-value _body 'f_remainingMillis) 0))
            (if (and (and _wasGrounded (not _takingOff)) (>= (slot-value _body 'f_graceMillis) 0))
            (progn
            (setf (slot-value _body 'f_canJump) nil)
            (setf (slot-value _body 'f_remainingMillis) (slot-value _body 'f_graceMillis)))))
        (setf (slot-value _body 'f_initialStep) nil)
        (jm_setPosition_3 _layer _x _y (jm_getZP_0 _layer))
        (jm_updateGDObject_1 _layer _elapsed))))


(JR.classPackage "GDPlatformMotion" "org.allbinary.game.canvas")

