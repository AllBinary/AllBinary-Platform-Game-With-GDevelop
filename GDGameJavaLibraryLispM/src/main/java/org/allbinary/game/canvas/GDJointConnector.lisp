;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Converts the JointConnector extension's marker sprites into Physics2 constraints. 
(defclass GDJointConnector (JObject)
  ((f_joint :initform 0)
   (f_distance :initform 0.0d0)
   (f_frequency :initform 0.0d0)
   (f_damping :initform 0.0d0)
   (f_breakingForce :initform 0.0d0)
   (f_motor :initform nil)
   (f_speed :initform 0.0d0)
   (f_torque :initform 0.0d0)
   (f_limits :initform nil)
   (f_lower :initform 0.0d0)
   (f_upper :initform 0.0d0)))

(defvar GDJointConnector.jcell_ID :jnone)
(defun GDJointConnector.jstatic_ID ()
  (when (eq GDJointConnector.jcell_ID :jnone) (setf GDJointConnector.jcell_ID "JointID"))
  GDJointConnector.jcell_ID)
(defun (setf GDJointConnector.jstatic_ID) (value) (setf GDJointConnector.jcell_ID value))

(defvar GDJointConnector.jcell_WELD_FREQUENCY :jnone)
(defun GDJointConnector.jstatic_WELD_FREQUENCY ()
  (when (eq GDJointConnector.jcell_WELD_FREQUENCY :jnone) (setf GDJointConnector.jcell_WELD_FREQUENCY 30.0d0))
  GDJointConnector.jcell_WELD_FREQUENCY)
(defun (setf GDJointConnector.jstatic_WELD_FREQUENCY) (value) (setf GDJointConnector.jcell_WELD_FREQUENCY value))

(defvar GDJointConnector.jcell_WELD_DAMPING :jnone)
(defun GDJointConnector.jstatic_WELD_DAMPING ()
  (when (eq GDJointConnector.jcell_WELD_DAMPING :jnone) (setf GDJointConnector.jcell_WELD_DAMPING 1.0d0))
  GDJointConnector.jcell_WELD_DAMPING)
(defun (setf GDJointConnector.jstatic_WELD_DAMPING) (value) (setf GDJointConnector.jcell_WELD_DAMPING value))

(defun GDJointConnector.jnew_0 ()
  (let ((this (make-instance 'GDJointConnector)))
    (GDJointConnector.jinit_0 this)
    this))

(defun GDJointConnector.jinit_0 (this)
    
    
    
    
    
    
    
    
    
    
    
  this)

    
(unless (fboundp 'jm_configure_10) (defgeneric jm_configure_10 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10)))
(defmethod jm_configure_10 ((this GDJointConnector) _distance _frequency _damping _breakingForce _motor _speed _torque _limits _lower _upper)
  (declare (ignorable this _distance _frequency _damping _breakingForce _motor _speed _torque _limits _lower _upper))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_distance) _distance)
        (setf (JR.lexicalField this 'f_frequency) _frequency)
        (setf (JR.lexicalField this 'f_damping) _damping)
        (setf (JR.lexicalField this 'f_breakingForce) _breakingForce)
        (setf (JR.lexicalField this 'f_motor) _motor)
        (setf (JR.lexicalField this 'f_speed) _speed)
        (setf (JR.lexicalField this 'f_torque) _torque)
        (setf (JR.lexicalField this 'f_limits) _limits)
        (setf (JR.lexicalField this 'f_lower) _lower)
        (setf (JR.lexicalField this 'f_upper) _upper))))

    
(defun GDJointConnector.jm_contains_2 (_area _point)
  (declare (ignorable _area _point))
  (let (_angle _cos _sin _dx _dy)
  (declare (ignorable _angle _cos _sin _dx _dy))
    (block jreturn
        (setf _angle (JR.toRadians (jm_Angle_0 _area)))
        (setf _cos (cos _angle))
        (setf _sin (sin _angle))
        (setf _dx (coerce (JR.i32 (- (jm_CenterX_0 _point) (jm_CenterX_0 _area))) 'double-float))
        (setf _dy (coerce (JR.i32 (- (jm_CenterY_0 _point) (jm_CenterY_0 _area))) 'double-float))
        (return-from jreturn (and (<= (abs (+ (* _dx _cos) (* _dy _sin))) (* (coerce (slot-value _area 'f_width) 'double-float) 0.5d0)) (<= (abs (- (* _dy _cos) (* _dx _sin))) (* (coerce (slot-value _area 'f_height) 'double-float) 0.5d0)))))))

    
(defun GDJointConnector.jm_number_1 (_value)
  (declare (ignorable _value))
  (let ()
    (block jreturn
        (return-from jreturn (JR.float _value)))))

    
(unless (fboundp 'jm_create_6) (defgeneric jm_create_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_create_6 ((this GDJointConnector) _data _operation _marker _first _second _commonAnchor)
  (declare (ignorable this _data _operation _marker _first _second _commonAnchor))
  (let (_a _b _x1 _y1 _x2 _y2 _angle _args _type _action)
  (declare (ignorable _a _b _x1 _y1 _x2 _y2 _angle _args _type _action))
    (block jreturn
        (setf _a (if _commonAnchor (slot-value _marker 'f_gdObject) (slot-value _first 'f_gdObject)))
        (setf _b (if _commonAnchor (slot-value _marker 'f_gdObject) (slot-value _second 'f_gdObject)))
        (setf _x1 (JR.str (jm_CenterX_0 _a)))
        (setf _y1 (JR.str (jm_CenterY_0 _a)))
        (setf _x2 (JR.str (jm_CenterX_0 _b)))
        (setf _y2 (JR.str (jm_CenterY_0 _b)))
        (setf _angle (JR.str (JR.i32 (- (jm_Angle_0 (slot-value _second 'f_gdObject)) (jm_Angle_0 (slot-value _first 'f_gdObject))))))
        (setf _args nil)
        (setf _type nil)
        (let ((jswitch _operation))
            (cond
                ((or (equal jswitch "CreateRevoluteJoints"))
                (setf _type "Physics2::AddRevoluteJointBetweenTwoBodies")
                (setf _args (vector "" "" _x1 _y1 "" _x2 _y2 (JR.boolean (JR.lexicalField this 'f_limits)) _angle (GDJointConnector.jm_number_1 (JR.lexicalField this 'f_lower)) (GDJointConnector.jm_number_1 (JR.lexicalField this 'f_upper)) (JR.boolean (JR.lexicalField this 'f_motor)) (GDJointConnector.jm_number_1 (JR.lexicalField this 'f_speed)) (GDJointConnector.jm_number_1 (JR.lexicalField this 'f_torque)) "no" ""))
                nil)
                ((or (equal jswitch "CreateWeldJoints"))
                (setf _type "Physics2::AddWeldJoint")
                (setf _args (vector "" "" _x1 _y1 "" _x2 _y2 _angle (GDJointConnector.jm_number_1 (GDJointConnector.jstatic_WELD_FREQUENCY)) (GDJointConnector.jm_number_1 (GDJointConnector.jstatic_WELD_DAMPING)) "no" ""))
                nil)
                ((or (equal jswitch "CreateDistanceJoints"))
                (setf _type "Physics2::AddDistanceJoint")
                (setf _args (vector "" "" _x1 _y1 "" _x2 _y2 (GDJointConnector.jm_number_1 (JR.lexicalField this 'f_distance)) (GDJointConnector.jm_number_1 (JR.lexicalField this 'f_frequency)) (GDJointConnector.jm_number_1 (JR.lexicalField this 'f_damping)) "no" ""))
                nil)
                ((or (equal jswitch "CreateRopeJoints"))
                (setf _type "Physics2::AddRopeJoint")
                (setf _args (vector "" "" _x1 _y1 "" _x2 _y2 (GDJointConnector.jm_number_1 (JR.lexicalField this 'f_distance)) "no" ""))
                nil)
                (t
                (return-from jreturn 0))))
        (setf _action (GDInstruction.jnew_6 (slot-value _data 'f_scene) (slot-value _data 'f_game) (JR.newArray nil 0) _type nil _args))
        (return-from jreturn (jm_connect_4 (jm_physics_0 (slot-value _data 'f_state)) _type _first _second _action)))))

    
(unless (fboundp 'jm_connect_4) (defgeneric jm_connect_4 (this p1 p2 p3 p4)))
(defmethod jm_connect_4 ((this GDJointConnector) _data _operation _marker _bodies)
  (declare (ignorable this _data _operation _marker _bodies))
  (let (_common _first _candidate)
  (declare (ignorable _common _first _candidate))
    (block jreturn
        (if (or (/= (JR.lexicalField this 'f_joint) 0) (jm_isDestroyed_0 _marker))
            (progn
            (return-from jreturn)))
        (setf _common (or (equal _operation "CreateWeldJoints") (equal _operation "CreateRevoluteJoints")))
        (setf _first _marker)
        (let* ((jitems _bodies) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_candidate (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (or (or (eq _candidate _first) (eq _candidate _marker)) (jm_isDestroyed_0 _candidate))
                (progn
                (return-from jcontinue)))
            (if (not (if _common (GDJointConnector.jm_contains_2 (slot-value _candidate 'f_gdObject) (slot-value _marker 'f_gdObject)) (GDJointConnector.jm_contains_2 (slot-value _marker 'f_gdObject) (slot-value _candidate 'f_gdObject))))
                (progn
                (return-from jcontinue)))
            (if (eq _first _marker)
                (progn
                (setf _first _candidate)
                (GDInstruction.jm_link_2 _first _marker))
                (progn
                (setf (JR.lexicalField this 'f_joint) (jm_create_6 this _data _operation _marker _first _candidate _common))
                (if (/= (JR.lexicalField this 'f_joint) 0)
                    (progn
                    (GDInstruction.jm_link_2 _candidate _marker)
                    (jm_set_3 (slot-value _data 'f_variables) (slot-value _marker 'f_gdObject) (GDJointConnector.jstatic_ID) (JR.lexicalField this 'f_joint))))
                (return-from jbreak)))))))))))

    
(unless (fboundp 'jm_update_2) (defgeneric jm_update_2 (this p1 p2)))
(defmethod jm_update_2 ((this GDJointConnector) _data _operation)
  (declare (ignorable this _data _operation))
  (let ()
    (block jreturn
        (let ((jswitch _operation))
            (cond
                ((or (equal jswitch "SetBreakingForce"))
                (setf (JR.lexicalField this 'f_breakingForce) (jm_n_1 _data 2))
                nil)
                ((or (equal jswitch "SetEnableMotor") (equal jswitch "SetMotorEnabled"))
                (setf (JR.lexicalField this 'f_motor) (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data 2)))
                nil)
                ((or (equal jswitch "SetMotorStrength"))
                (setf (JR.lexicalField this 'f_torque) (jm_n_1 _data 2))
                nil)
                ((or (equal jswitch "SetMotorSpeed"))
                (setf (JR.lexicalField this 'f_speed) (jm_n_1 _data 2))
                nil)
                ((or (equal jswitch "SetEnableAngleLimits"))
                (setf (JR.lexicalField this 'f_limits) (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data 2)))
                nil)
                ((or (equal jswitch "SetClockwiseAngleLimit"))
                (setf (JR.lexicalField this 'f_upper) (jm_n_1 _data 2))
                nil)
                ((or (equal jswitch "SetCounterClockwiseAngleLimit"))
                (setf (JR.lexicalField this 'f_lower) (jm_n_1 _data 2))
                nil)
                ((or (equal jswitch "SetFrequency"))
                (setf (JR.lexicalField this 'f_frequency) (jm_n_1 _data 2))
                nil)
                ((or (equal jswitch "SetDampingRatio"))
                (setf (JR.lexicalField this 'f_damping) (jm_n_1 _data 2))
                nil)
                ((or (equal jswitch "SetMaxDistance"))
                (setf (JR.lexicalField this 'f_distance) (jm_n_1 _data 2))
                nil)
                ((or (equal jswitch "BreakJointIfNeeded"))
                (if (and (> (JR.lexicalField this 'f_joint) 0) (>= (jm_reactionForce_1 (jm_physics_0 (slot-value _data 'f_state)) (JR.lexicalField this 'f_joint)) (JR.lexicalField this 'f_breakingForce)))
                    (progn
                    (jm_remove_1 (jm_physics_0 (slot-value _data 'f_state)) (JR.lexicalField this 'f_joint))
                    (setf (JR.lexicalField this 'f_joint) (JR.i32 (- 1)))))
                nil)
                (t
                (return-from jreturn nil))))
        (return-from jreturn t))))

    
(defun GDJointConnector.jm_execute_4 (_data _type _picked _index)
  (declare (ignorable _data _type _picked _index))
  (let (_operation _bodies _marker)
  (declare (ignorable _operation _bodies _marker))
    (block jreturn
        (setf _operation (JR.substring _type (JR.i32 (+ (JR.lastIndexOf _type "::") 2))))
        (if (JR.startsWith _operation "Create")
            (progn
            (setf _bodies (ArrayList.jnew_0))
            (jm_collect_2 _data (jm_p_1 _data 1) _bodies)
            (jm_collect_2 _data (jm_p_1 _data 3) (slot-value _data 'f_selection))
            (let* ((jitems (slot-value _data 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_marker (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_connect_4 (jm_jointConnector_1 (slot-value _data 'f_state) _marker) _data _operation _marker _bodies))))))
            (return-from jreturn t)))
        (jm_collect_2 _data (jm_p_1 _data 0) (slot-value _data 'f_selection))
        (if (>= _index 0)
            (progn
            (return-from jreturn (and (< _index (jm_size_0 (slot-value _data 'f_selection))) (jm_update_2 (jm_jointConnector_1 (slot-value _data 'f_state) (jm_get_1 (slot-value _data 'f_selection) _index)) _data _operation)))))
        (let* ((jitems _picked) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_marker (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (not (null _marker)) (jm_contains_1 (slot-value _data 'f_selection) _marker))
                (progn
                (return-from jreturn (jm_update_2 (jm_jointConnector_1 (slot-value _data 'f_state) _marker) _data _operation)))))))))
        (let* ((jitems (slot-value _data 'f_selection)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_marker (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (jm_update_2 (jm_jointConnector_1 (slot-value _data 'f_state) _marker) _data _operation))
                (progn
                (return-from jreturn nil))))))))
        (return-from jreturn t))))


(JR.classPackage "GDJointConnector" "org.allbinary.game.canvas")

