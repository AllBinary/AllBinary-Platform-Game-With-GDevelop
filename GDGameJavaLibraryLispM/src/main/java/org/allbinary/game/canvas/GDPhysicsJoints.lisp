;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Build a constraint from the two independent world-space anchors supplied by Physics2. 
(defclass GDPhysicsJoints (JObject)
  ())

    
(defun GDPhysicsJoints.jnew_0 ()
  (let ((this (make-instance 'GDPhysicsJoints)))
    (GDPhysicsJoints.jinit_0 this)
    this))

(defun GDPhysicsJoints.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(defun GDPhysicsJoints.jm_enabled_1 (_value)
  (declare (ignorable _value))
  (let ()
    (block jreturn
        (return-from jreturn (or (or (JR.equalsIgnoreCase "yes" _value) (equal "1" _value)) (Boolean.jm_parseBoolean_1 _value))))))

    
(defun GDPhysicsJoints.jm_angle_1 (_degrees)
  (declare (ignorable _degrees))
  (let ()
    (block jreturn
        (return-from jreturn (coerce (JR.toRadians _degrees) 'single-float)))))

    
(defun GDPhysicsJoints.jm_axis_2 (_owner _degrees)
  (declare (ignorable _owner _degrees))
  (let (_angle)
  (declare (ignorable _angle))
    (block jreturn
        (setf _angle (- (JR.toRadians _degrees) (coerce (jm_getAngle_0 _owner) 'double-float)))
        (return-from jreturn (Vec2.jm_of_2 (coerce (cos _angle) 'single-float) (coerce (sin _angle) 'single-float))))))

    
(defun GDPhysicsJoints.jm_position_3 (_action _index _scale)
  (declare (ignorable _action _index _scale))
  (let ()
    (block jreturn
        (return-from jreturn (Vec2.jm_of_2 (/ (coerce (jm_n_1 _action _index) 'single-float) _scale) (/ (coerce (jm_n_1 _action (JR.i32 (+ _index 1))) 'single-float) _scale))))))

    
(defun GDPhysicsJoints.jm_create_5 (_type _a _b _data _scale)
  (declare (ignorable _type _a _b _data _scale))
  (let (_first _second _localA _localB _result _friction _rope _weld _wheel _pulley _ratio _slider _pivot _distance)
  (declare (ignorable _first _second _localA _localB _result _friction _rope _weld _wheel _pulley _ratio _slider _pivot _distance))
    (block jreturn
        (setf _first (GDPhysicsJoints.jm_position_3 _data 2 _scale))
        (setf _second (GDPhysicsJoints.jm_position_3 _data 5 _scale))
        (setf _localA (jm_getLocalPoint_1 _a _first))
        (setf _localB (jm_getLocalPoint_1 _b _second))
        (setf _result nil)
        (if (equal "Physics2::AddDistanceJoint" _type)
            (progn
            (setf _distance (DistanceJointDef.jnew_0))
            (jm_initialize_4 _distance _a _b _first _second)
            (if (> (jm_n_1 _data 7) 0.0d0)
                (progn
                (setf (slot-value _distance 'f_length) (JR.i32 (/ (coerce (jm_n_1 _data 7) 'single-float) _scale)))))
            (setf (slot-value _distance 'f_frequencyHz) (coerce (max 0 (jm_n_1 _data 8)) 'single-float))
            (setf (slot-value _distance 'f_dampingRatio) (if (= (jm_length_0 (jm_p_1 _data 9)) 0) 1 (coerce (max 0 (jm_n_1 _data 9)) 'single-float)))
            (setf _result _distance))
            (if (equal "Physics2::AddRevoluteJointBetweenTwoBodies" _type)
            (progn
            (setf _pivot (RevoluteJointDef.jnew_0))
            (jm_set_1 (slot-value _pivot 'f_localAnchorA) _localA)
            (jm_set_1 (slot-value _pivot 'f_localAnchorB) _localB)
            (setf (slot-value _pivot 'f_enableLimit) (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data 7)))
            (setf (slot-value _pivot 'f_referenceAngle) (GDPhysicsJoints.jm_angle_1 (jm_n_1 _data 8)))
            (setf (slot-value _pivot 'f_lowerAngle) (GDPhysicsJoints.jm_angle_1 (jm_n_1 _data 9)))
            (setf (slot-value _pivot 'f_upperAngle) (GDPhysicsJoints.jm_angle_1 (jm_n_1 _data 10)))
            (setf (slot-value _pivot 'f_enableMotor) (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data 11)))
            (setf (slot-value _pivot 'f_motorSpeed) (GDPhysicsJoints.jm_angle_1 (jm_n_1 _data 12)))
            (setf (slot-value _pivot 'f_maxMotorTorque) (coerce (max 0 (jm_n_1 _data 13)) 'single-float))
            (setf _result _pivot))
            (if (equal "Physics2::AddPrismaticJoint" _type)
            (progn
            (setf _slider (PrismaticJointDef.jnew_0))
            (jm_set_1 (slot-value _slider 'f_localAnchorA) _localA)
            (jm_set_1 (slot-value _slider 'f_localAnchorB) _localB)
            (jm_set_1 (slot-value _slider 'f_localAxisA) (GDPhysicsJoints.jm_axis_2 _a (jm_n_1 _data 7)))
            (setf (slot-value _slider 'f_referenceAngle) (GDPhysicsJoints.jm_angle_1 (jm_n_1 _data 8)))
            (setf (slot-value _slider 'f_enableLimit) (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data 9)))
            (setf (slot-value _slider 'f_lowerTranslation) (/ (coerce (jm_n_1 _data 10) 'single-float) _scale))
            (setf (slot-value _slider 'f_upperTranslation) (/ (coerce (jm_n_1 _data 11) 'single-float) _scale))
            (setf (slot-value _slider 'f_enableMotor) (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data 12)))
            (setf (slot-value _slider 'f_motorSpeed) (/ (coerce (jm_n_1 _data 13) 'single-float) _scale))
            (setf (slot-value _slider 'f_maxMotorForce) (coerce (max 0 (jm_n_1 _data 14)) 'single-float))
            (setf _result _slider))
            (if (equal "Physics2::AddPulleyJoint" _type)
            (progn
            (setf _pulley (PulleyJointDef.jnew_0))
            (setf _ratio (coerce (jm_n_1 _data 13) 'single-float))
            (jm_initialize_7 _pulley _a _b (GDPhysicsJoints.jm_position_3 _data 7 _scale) (GDPhysicsJoints.jm_position_3 _data 9 _scale) _first _second (if (> _ratio 0.0f0) _ratio 1))
            (if (> (jm_n_1 _data 11) 0.0d0)
                (progn
                (setf (slot-value _pulley 'f_lengthA) (/ (coerce (jm_n_1 _data 11) 'single-float) _scale))))
            (if (> (jm_n_1 _data 12) 0.0d0)
                (progn
                (setf (slot-value _pulley 'f_lengthB) (/ (coerce (jm_n_1 _data 12) 'single-float) _scale))))
            (setf _result _pulley))
            (if (equal "Physics2::AddWheelJoint" _type)
            (progn
            (setf _wheel (WheelJointDef.jnew_0))
            (jm_set_1 (slot-value _wheel 'f_localAnchorA) _localA)
            (jm_set_1 (slot-value _wheel 'f_localAnchorB) _localB)
            (jm_set_1 (slot-value _wheel 'f_localAxisA) (GDPhysicsJoints.jm_axis_2 _a (jm_n_1 _data 7)))
            (setf (slot-value _wheel 'f_frequencyHz) (if (> (jm_n_1 _data 8) 0.0d0) (coerce (jm_n_1 _data 8) 'single-float) 1))
            (setf (slot-value _wheel 'f_dampingRatio) (coerce (max 0 (jm_n_1 _data 9)) 'single-float))
            (setf (slot-value _wheel 'f_enableMotor) (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data 10)))
            (setf (slot-value _wheel 'f_motorSpeed) (GDPhysicsJoints.jm_angle_1 (jm_n_1 _data 11)))
            (setf (slot-value _wheel 'f_maxMotorTorque) (coerce (max 0 (jm_n_1 _data 12)) 'single-float))
            (setf _result _wheel))
            (if (equal "Physics2::AddWeldJoint" _type)
            (progn
            (setf _weld (WeldJointDef.jnew_0))
            (jm_set_1 (slot-value _weld 'f_localAnchorA) _localA)
            (jm_set_1 (slot-value _weld 'f_localAnchorB) _localB)
            (setf (slot-value _weld 'f_referenceAngle) (GDPhysicsJoints.jm_angle_1 (jm_n_1 _data 7)))
            (setf (slot-value _weld 'f_frequencyHz) (if (> (jm_n_1 _data 8) 0.0d0) (coerce (jm_n_1 _data 8) 'single-float) 1))
            (setf (slot-value _weld 'f_dampingRatio) (coerce (max 0 (jm_n_1 _data 9)) 'single-float))
            (setf _result _weld))
            (if (equal "Physics2::AddRopeJoint" _type)
            (progn
            (setf _rope (RopeJointDef.jnew_0))
            (jm_set_1 (slot-value _rope 'f_localAnchorA) _localA)
            (jm_set_1 (slot-value _rope 'f_localAnchorB) _localB)
            (setf (slot-value _rope 'f_maxLength) (if (> (jm_n_1 _data 7) 0.0d0) (/ (coerce (jm_n_1 _data 7) 'single-float) _scale) (jm_length_0 (jm_sub_1 _second _first))))
            (setf _result _rope))
            (if (equal "Physics2::AddFrictionJoint" _type)
            (progn
            (setf _friction (FrictionJointDef.jnew_0))
            (jm_set_1 (slot-value _friction 'f_localAnchorA) _localA)
            (jm_set_1 (slot-value _friction 'f_localAnchorB) _localB)
            (setf (slot-value _friction 'f_maxForce) (coerce (max 0 (jm_n_1 _data 7)) 'single-float))
            (setf (slot-value _friction 'f_maxTorque) (coerce (max 0 (jm_n_1 _data 8)) 'single-float))
            (setf _result _friction))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" _type)))))))))))
        (setf (slot-value _result 'f_bodyA) _a)
        (setf (slot-value _result 'f_bodyB) _b)
        (setf (slot-value _result 'f_collideConnected) (GDPhysicsJoints.jm_enabled_1 (jm_p_1 _data (JR.i32 (- (jm_parameterCount_0 _data) 2)))))
        (return-from jreturn _result))))


(JR.classPackage "GDPhysicsJoints" "org.allbinary.game.canvas")

