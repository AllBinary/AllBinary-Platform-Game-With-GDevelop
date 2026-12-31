;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
(defclass GDPhysicsJointSettings (JObject)
  ())

(defun GDPhysicsJointSettings.jnew_0 ()
  (let ((this (make-instance 'GDPhysicsJointSettings)))
    (GDPhysicsJointSettings.jinit_0 this)
    this))

(defun GDPhysicsJointSettings.jinit_0 (this)
  this)

    
(defun GDPhysicsJointSettings.jm_axisAngle_1 (_axis)
  (declare (ignorable _axis))
  (let ()
    (block jreturn
        (return-from jreturn (JR.toDegrees (atan (slot-value _axis 'f_y) (slot-value _axis 'f_x)))))))

    
(defun GDPhysicsJointSettings.jm_id_2 (_joints _joint)
  (declare (ignorable _joints _joint))
  (let (_key)
  (declare (ignorable _key))
    (block jreturn
        (let* ((jitems (jm_keySet_0 _joints)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_key (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (eq _joint (jm_get_1 _joints _key))
                (progn
                (return-from jreturn _key))))))))
        (return-from jreturn 0))))

    
(defun GDPhysicsJointSettings.jm_read_5 (_joints _joint _property _scale _inverseDt)
  (declare (ignorable _joints _joint _property _scale _inverseDt))
  (let (_current)
  (declare (ignorable _current))
    (block jreturn
        (if (typep _joint 'DistanceJoint)
            (progn
            (setf _current _joint)
            (if (equal "DistanceJointDampingRatio" _property)
                (progn
                (return-from jreturn (coerce (jm_getDampingRatio_0 _current) 'double-float))))
            (if (equal "DistanceJointFrequency" _property)
                (progn
                (return-from jreturn (coerce (jm_getFrequency_0 _current) 'double-float))))
            (if (equal "DistanceJointLength" _property)
                (progn
                (return-from jreturn (coerce (* (jm_getLength_0 _current) _scale) 'double-float))))
            (return-from jreturn 0.0d0)))
        (if (typep _joint 'RevoluteJoint)
            (progn
            (setf _current _joint)
            (if (equal "RevoluteJointReferenceAngle" _property)
                (progn
                (return-from jreturn (JR.toDegrees (jm_getReferenceAngle_0 _current)))))
            (if (equal "RevoluteJointAngle" _property)
                (progn
                (return-from jreturn (JR.toDegrees (jm_getJointAngle_0 _current)))))
            (if (equal "RevoluteJointSpeed" _property)
                (progn
                (return-from jreturn (JR.toDegrees (jm_getJointSpeed_0 _current)))))
            (if (equal "RevoluteJointMinAngle" _property)
                (progn
                (return-from jreturn (JR.toDegrees (jm_getLowerLimit_0 _current)))))
            (if (equal "RevoluteJointMaxAngle" _property)
                (progn
                (return-from jreturn (JR.toDegrees (jm_getUpperLimit_0 _current)))))
            (if (equal "RevoluteJointMaxMotorTorque" _property)
                (progn
                (return-from jreturn (coerce (jm_getMaxMotorTorque_0 _current) 'double-float))))
            (if (equal "RevoluteJointMotorTorque" _property)
                (progn
                (return-from jreturn (coerce (jm_getMotorTorque_1 _current _inverseDt) 'double-float))))
            (if (equal "RevoluteJointMotorSpeed" _property)
                (progn
                (return-from jreturn (JR.toDegrees (jm_getMotorSpeed_0 _current)))))
            (if (equal "RevoluteJointMotorEnabled" _property)
                (progn
                (return-from jreturn (coerce (if (jm_isMotorEnabled_0 _current) 1 0) 'double-float))))
            (if (equal "RevoluteJointLimitsEnabled" _property)
                (progn
                (return-from jreturn (coerce (if (jm_isLimitEnabled_0 _current) 1 0) 'double-float))))
            (return-from jreturn 0.0d0)))
        (if (typep _joint 'PrismaticJoint)
            (progn
            (setf _current _joint)
            (if (equal "PrismaticJointAxisAngle" _property)
                (progn
                (return-from jreturn (GDPhysicsJointSettings.jm_axisAngle_1 (jm_getLocalAxisA_0 _current)))))
            (if (equal "PrismaticJointSpeed" _property)
                (progn
                (return-from jreturn (coerce (* (jm_getJointSpeed_0 _current) _scale) 'double-float))))
            (if (equal "PrismaticJointTranslation" _property)
                (progn
                (return-from jreturn (coerce (* (jm_getJointTranslation_0 _current) _scale) 'double-float))))
            (if (equal "PrismaticJointReferenceAngle" _property)
                (progn
                (return-from jreturn (JR.toDegrees (jm_getReferenceAngle_0 _current)))))
            (if (equal "PrismaticJointMinTranslation" _property)
                (progn
                (return-from jreturn (coerce (* (jm_getLowerLimit_0 _current) _scale) 'double-float))))
            (if (equal "PrismaticJointMaxTranslation" _property)
                (progn
                (return-from jreturn (coerce (* (jm_getUpperLimit_0 _current) _scale) 'double-float))))
            (if (equal "PrismaticJointMotorForce" _property)
                (progn
                (return-from jreturn (coerce (jm_getMotorForce_1 _current _inverseDt) 'double-float))))
            (if (equal "PrismaticJointMotorSpeed" _property)
                (progn
                (return-from jreturn (coerce (* (jm_getMotorSpeed_0 _current) _scale) 'double-float))))
            (if (equal "PrismaticJointMaxMotorForce" _property)
                (progn
                (return-from jreturn (coerce (jm_getMaxMotorForce_0 _current) 'double-float))))
            (if (equal "PrismaticJointMotorEnabled" _property)
                (progn
                (return-from jreturn (coerce (if (jm_isMotorEnabled_0 _current) 1 0) 'double-float))))
            (if (equal "PrismaticJointLimitsEnabled" _property)
                (progn
                (return-from jreturn (coerce (if (jm_isLimitEnabled_0 _current) 1 0) 'double-float))))
            (return-from jreturn 0.0d0)))
        (if (typep _joint 'PulleyJoint)
            (progn
            (setf _current _joint)
            (if (equal "PulleyJointFirstLength" _property)
                (progn
                (return-from jreturn (coerce (* (jm_getLengthA_0 _current) _scale) 'double-float))))
            (if (equal "PulleyJointSecondLength" _property)
                (progn
                (return-from jreturn (coerce (* (jm_getLengthB_0 _current) _scale) 'double-float))))
            (if (equal "PulleyJointFirstGroundAnchorX" _property)
                (progn
                (return-from jreturn (* (slot-value (jm_getGroundAnchorA_0 _current) 'f_x) _scale))))
            (if (equal "PulleyJointFirstGroundAnchorY" _property)
                (progn
                (return-from jreturn (* (slot-value (jm_getGroundAnchorA_0 _current) 'f_y) _scale))))
            (if (equal "PulleyJointSecondGroundAnchorX" _property)
                (progn
                (return-from jreturn (* (slot-value (jm_getGroundAnchorB_0 _current) 'f_x) _scale))))
            (if (equal "PulleyJointSecondGroundAnchorY" _property)
                (progn
                (return-from jreturn (* (slot-value (jm_getGroundAnchorB_0 _current) 'f_y) _scale))))
            (if (equal "PulleyJointRatio" _property)
                (progn
                (return-from jreturn (coerce (jm_getRatio_0 _current) 'double-float))))
            (return-from jreturn 0.0d0)))
        (if (typep _joint 'GearJoint)
            (progn
            (setf _current _joint)
            (if (equal "GearJointRatio" _property)
                (progn
                (return-from jreturn (coerce (jm_getRatio_0 _current) 'double-float))))
            (if (equal "GearJointFirstJoint" _property)
                (progn
                (return-from jreturn (GDPhysicsJointSettings.jm_id_2 _joints (jm_getJoint1_0 _current)))))
            (if (equal "GearJointSecondJoint" _property)
                (progn
                (return-from jreturn (GDPhysicsJointSettings.jm_id_2 _joints (jm_getJoint2_0 _current)))))
            (return-from jreturn 0.0d0)))
        (if (typep _joint 'MouseJoint)
            (progn
            (setf _current _joint)
            (if (equal "MouseJointTargetX" _property)
                (progn
                (return-from jreturn (* (slot-value (jm_getTarget_0 _current) 'f_x) _scale))))
            (if (equal "MouseJointTargetY" _property)
                (progn
                (return-from jreturn (* (slot-value (jm_getTarget_0 _current) 'f_y) _scale))))
            (if (equal "MouseJointMaxForce" _property)
                (progn
                (return-from jreturn (coerce (jm_getMaxForce_0 _current) 'double-float))))
            (if (equal "MouseJointFrequency" _property)
                (progn
                (return-from jreturn (coerce (jm_getFrequency_0 _current) 'double-float))))
            (if (equal "MouseJointDampingRatio" _property)
                (progn
                (return-from jreturn (coerce (jm_getDampingRatio_0 _current) 'double-float))))
            (return-from jreturn 0.0d0)))
        (if (typep _joint 'WheelJoint)
            (progn
            (setf _current _joint)
            (if (equal "WheelJointAxisAngle" _property)
                (progn
                (return-from jreturn (GDPhysicsJointSettings.jm_axisAngle_1 (jm_getLocalAxisA_0 _current)))))
            (if (equal "WheelJointTranslation" _property)
                (progn
                (return-from jreturn (coerce (* (jm_getJointTranslation_0 _current) _scale) 'double-float))))
            (if (equal "WheelJointSpeed" _property)
                (progn
                (return-from jreturn (JR.toDegrees (jm_getJointSpeed_0 _current)))))
            (if (equal "WheelJointMaxMotorTorque" _property)
                (progn
                (return-from jreturn (coerce (jm_getMaxMotorTorque_0 _current) 'double-float))))
            (if (equal "WheelJointMotorTorque" _property)
                (progn
                (return-from jreturn (coerce (jm_getMotorTorque_1 _current _inverseDt) 'double-float))))
            (if (equal "WheelJointMotorSpeed" _property)
                (progn
                (return-from jreturn (JR.toDegrees (jm_getMotorSpeed_0 _current)))))
            (if (equal "WheelJointFrequency" _property)
                (progn
                (return-from jreturn (coerce (jm_getSpringFrequencyHz_0 _current) 'double-float))))
            (if (equal "WheelJointDampingRatio" _property)
                (progn
                (return-from jreturn (coerce (jm_getSpringDampingRatio_0 _current) 'double-float))))
            (if (equal "WheelJointMotorEnabled" _property)
                (progn
                (return-from jreturn (coerce (if (jm_isMotorEnabled_0 _current) 1 0) 'double-float))))
            (return-from jreturn 0.0d0)))
        (if (typep _joint 'FrictionJoint)
            (progn
            (setf _current _joint)
            (if (equal "FrictionJointMaxForce" _property)
                (progn
                (return-from jreturn (coerce (jm_getMaxForce_0 _current) 'double-float))))
            (if (equal "FrictionJointMaxTorque" _property)
                (progn
                (return-from jreturn (coerce (jm_getMaxTorque_0 _current) 'double-float))))
            (return-from jreturn 0.0d0)))
        (if (typep _joint 'RopeJoint)
            (progn
            (setf _current _joint)
            (if (equal "RopeJointMaxLength" _property)
                (progn
                (return-from jreturn (coerce (* (jm_getMaxLength_0 _current) _scale) 'double-float))))
            (return-from jreturn 0.0d0)))
        (if (typep _joint 'WeldJoint)
            (progn
            (setf _current _joint)
            (if (equal "WeldJointReferenceAngle" _property)
                (progn
                (return-from jreturn (JR.toDegrees (jm_getReferenceAngle_0 _current)))))
            (if (equal "WeldJointFrequency" _property)
                (progn
                (return-from jreturn (coerce (jm_getFrequency_0 _current) 'double-float))))
            (if (equal "WeldJointDampingRatio" _property)
                (progn
                (return-from jreturn (coerce (jm_getDampingRatio_0 _current) 'double-float))))
            (return-from jreturn 0.0d0)))
        (return-from jreturn 0.0d0))))

    
(defun GDPhysicsJointSettings.jm_update_4 (_joint _property _value _scale)
  (declare (ignorable _joint _property _value _scale))
  (let (_v _target)
  (declare (ignorable _v _target))
    (block jreturn
        (if (or (Double.jm_isNaN_1 _value) (Double.jm_isInfinite_1 _value))
            (progn
            (return-from jreturn)))
        (setf _v (coerce _value 'single-float))
        (if (typep _joint 'DistanceJoint)
            (progn
            (setf _target _joint)
            (if (and (equal _property "DistanceJointLength") (> _v 0.0f0))
                (progn
                (jm_setLength_1 _target (/ _v _scale)))
                (if (and (equal _property "DistanceJointFrequency") (>= _v 0.0f0))
                (progn
                (jm_setFrequency_1 _target _v))
                (if (and (equal _property "DistanceJointDampingRatio") (>= _v 0.0f0))
                (progn
                (jm_setDampingRatio_1 _target _v))))))
            (if (typep _joint 'RevoluteJoint)
            (progn
            (setf _target _joint)
            (if (and (equal _property "RevoluteJointMaxMotorTorque") (>= _v 0.0f0))
                (progn
                (jm_setMaxMotorTorque_1 _target _v))
                (if (equal _property "RevoluteJointMotorSpeed")
                (progn
                (jm_setMotorSpeed_1 _target (coerce (JR.toRadians _value) 'single-float))))))
            (if (typep _joint 'PrismaticJoint)
            (progn
            (setf _target _joint)
            (if (and (equal _property "PrismaticJointMaxMotorForce") (>= _v 0.0f0))
                (progn
                (jm_setMaxMotorForce_1 _target _v))
                (if (equal _property "PrismaticJointMotorSpeed")
                (progn
                (jm_setMotorSpeed_1 _target (/ _v _scale))))))
            (if (typep _joint 'MouseJoint)
            (progn
            (setf _target _joint)
            (if (and (equal _property "MouseJointFrequency") (>= _v 0.0f0))
                (progn
                (jm_setFrequency_1 _target _v))
                (if (and (equal _property "MouseJointDampingRatio") (>= _v 0.0f0))
                (progn
                (jm_setDampingRatio_1 _target _v))
                (if (and (equal _property "MouseJointMaxForce") (>= _v 0.0f0))
                (progn
                (jm_setMaxForce_1 _target _v))))))
            (if (typep _joint 'WheelJoint)
            (progn
            (setf _target _joint)
            (if (and (equal _property "WheelJointFrequency") (>= _v 0.0f0))
                (progn
                (jm_setSpringFrequencyHz_1 _target _v))
                (if (and (equal _property "WheelJointDampingRatio") (>= _v 0.0f0))
                (progn
                (jm_setSpringDampingRatio_1 _target _v))
                (if (and (equal _property "WheelJointMaxMotorTorque") (>= _v 0.0f0))
                (progn
                (jm_setMaxMotorTorque_1 _target _v))
                (if (equal _property "WheelJointMotorSpeed")
                (progn
                (jm_setMotorSpeed_1 _target (coerce (JR.toRadians _value) 'single-float))))))))
            (if (typep _joint 'WeldJoint)
            (progn
            (setf _target _joint)
            (if (and (equal _property "WeldJointFrequency") (>= _v 0.0f0))
                (progn
                (jm_setFrequency_1 _target _v))
                (if (and (equal _property "WeldJointDampingRatio") (>= _v 0.0f0))
                (progn
                (jm_setDampingRatio_1 _target _v)))))
            (if (typep _joint 'FrictionJoint)
            (progn
            (setf _target _joint)
            (if (and (equal _property "FrictionJointMaxTorque") (>= _v 0.0f0))
                (progn
                (jm_setMaxTorque_1 _target _v))
                (if (and (equal _property "FrictionJointMaxForce") (>= _v 0.0f0))
                (progn
                (jm_setMaxForce_1 _target _v)))))
            (if (and (typep _joint 'GearJoint) (equal _property "GearJointRatio"))
            (progn
            (jm_setRatio_1 _joint _v))
            (if (and (and (typep _joint 'RopeJoint) (equal _property "RopeJointMaxLength")) (> _v 0.0f0))
            (progn
            (jm_setMaxLength_1 _joint (/ _v _scale)))))))))))))))


(JR.classPackage "GDPhysicsJointSettings" "org.allbinary.game.canvas")

