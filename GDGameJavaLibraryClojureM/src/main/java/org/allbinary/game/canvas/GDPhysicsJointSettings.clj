;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
(ns GDPhysicsJointSettings)

(JR/register 'GDPhysicsJointSettings nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPhysicsJointSettings)] (jinit_0 o) o))

    
(defn jm_axisAngle_1 [p_axis]
  (let [this nil l_axis p_axis]
        (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (JR/fget l_axis :y)) (double (JR/fget l_axis :x)))))))

    
(defn jm_id_2 [p_joints p_joint]
  (let [this nil l_joints p_joints l_joint p_joint l_ (volatile! nil) l_key (volatile! nil)](JR/method
        (let [jfe_N71107 (JR/invoke (JR/invoke l_joints :jm_keySet_0) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N71107 :jm_hasNext_0) (vreset! l_key (JR/invoke jfe_N71107 :jm_next_0))
            (if (JR/eq l_joint (JR/invoke l_joints :jm_get_1 @l_key))
                (do
                (JR/jreturn @l_key)))))
        0)))

    
(defn jm_read_5 [p_joints p_joint p_property p_scale p_inverseDt]
  (let [this nil l_joints p_joints l_joint p_joint l_property p_property l_scale p_scale l_inverseDt p_inverseDt l_current (volatile! nil)](JR/method
        (if (JR/instance-of l_joint 'DistanceJoint)
            (do
            (vreset! l_current l_joint)
            (if (JR/sequals "DistanceJointDampingRatio" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getDampingRatio_0))))))
            (if (JR/sequals "DistanceJointFrequency" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getFrequency_0))))))
            (if (JR/sequals "DistanceJointLength" l_property)
                (do
                (JR/jreturn (double (JR/c2i (* (JR/invoke @l_current :jm_getLength_0) l_scale))))))
            (JR/jreturn 0.0)))
        (if (JR/instance-of l_joint 'RevoluteJoint)
            (do
            (vreset! l_current l_joint)
            (if (JR/sequals "RevoluteJointReferenceAngle" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke @l_current :jm_getReferenceAngle_0))))))
            (if (JR/sequals "RevoluteJointAngle" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke @l_current :jm_getJointAngle_0))))))
            (if (JR/sequals "RevoluteJointSpeed" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke @l_current :jm_getJointSpeed_0))))))
            (if (JR/sequals "RevoluteJointMinAngle" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke @l_current :jm_getLowerLimit_0))))))
            (if (JR/sequals "RevoluteJointMaxAngle" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke @l_current :jm_getUpperLimit_0))))))
            (if (JR/sequals "RevoluteJointMaxMotorTorque" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getMaxMotorTorque_0))))))
            (if (JR/sequals "RevoluteJointMotorTorque" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getMotorTorque_1 l_inverseDt))))))
            (if (JR/sequals "RevoluteJointMotorSpeed" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke @l_current :jm_getMotorSpeed_0))))))
            (if (JR/sequals "RevoluteJointMotorEnabled" l_property)
                (do
                (JR/jreturn (double (JR/c2i (if (JR/invoke @l_current :jm_isMotorEnabled_0) 1 0))))))
            (if (JR/sequals "RevoluteJointLimitsEnabled" l_property)
                (do
                (JR/jreturn (double (JR/c2i (if (JR/invoke @l_current :jm_isLimitEnabled_0) 1 0))))))
            (JR/jreturn 0.0)))
        (if (JR/instance-of l_joint 'PrismaticJoint)
            (do
            (vreset! l_current l_joint)
            (if (JR/sequals "PrismaticJointAxisAngle" l_property)
                (do
                (JR/jreturn (GDPhysicsJointSettings/jm_axisAngle_1 (JR/invoke @l_current :jm_getLocalAxisA_0)))))
            (if (JR/sequals "PrismaticJointSpeed" l_property)
                (do
                (JR/jreturn (double (JR/c2i (* (JR/invoke @l_current :jm_getJointSpeed_0) l_scale))))))
            (if (JR/sequals "PrismaticJointTranslation" l_property)
                (do
                (JR/jreturn (double (JR/c2i (* (JR/invoke @l_current :jm_getJointTranslation_0) l_scale))))))
            (if (JR/sequals "PrismaticJointReferenceAngle" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke @l_current :jm_getReferenceAngle_0))))))
            (if (JR/sequals "PrismaticJointMinTranslation" l_property)
                (do
                (JR/jreturn (double (JR/c2i (* (JR/invoke @l_current :jm_getLowerLimit_0) l_scale))))))
            (if (JR/sequals "PrismaticJointMaxTranslation" l_property)
                (do
                (JR/jreturn (double (JR/c2i (* (JR/invoke @l_current :jm_getUpperLimit_0) l_scale))))))
            (if (JR/sequals "PrismaticJointMotorForce" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getMotorForce_1 l_inverseDt))))))
            (if (JR/sequals "PrismaticJointMotorSpeed" l_property)
                (do
                (JR/jreturn (double (JR/c2i (* (JR/invoke @l_current :jm_getMotorSpeed_0) l_scale))))))
            (if (JR/sequals "PrismaticJointMaxMotorForce" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getMaxMotorForce_0))))))
            (if (JR/sequals "PrismaticJointMotorEnabled" l_property)
                (do
                (JR/jreturn (double (JR/c2i (if (JR/invoke @l_current :jm_isMotorEnabled_0) 1 0))))))
            (if (JR/sequals "PrismaticJointLimitsEnabled" l_property)
                (do
                (JR/jreturn (double (JR/c2i (if (JR/invoke @l_current :jm_isLimitEnabled_0) 1 0))))))
            (JR/jreturn 0.0)))
        (if (JR/instance-of l_joint 'PulleyJoint)
            (do
            (vreset! l_current l_joint)
            (if (JR/sequals "PulleyJointFirstLength" l_property)
                (do
                (JR/jreturn (double (JR/c2i (* (JR/invoke @l_current :jm_getLengthA_0) l_scale))))))
            (if (JR/sequals "PulleyJointSecondLength" l_property)
                (do
                (JR/jreturn (double (JR/c2i (* (JR/invoke @l_current :jm_getLengthB_0) l_scale))))))
            (if (JR/sequals "PulleyJointFirstGroundAnchorX" l_property)
                (do
                (JR/jreturn (* (JR/fget (JR/invoke @l_current :jm_getGroundAnchorA_0) :x) l_scale))))
            (if (JR/sequals "PulleyJointFirstGroundAnchorY" l_property)
                (do
                (JR/jreturn (* (JR/fget (JR/invoke @l_current :jm_getGroundAnchorA_0) :y) l_scale))))
            (if (JR/sequals "PulleyJointSecondGroundAnchorX" l_property)
                (do
                (JR/jreturn (* (JR/fget (JR/invoke @l_current :jm_getGroundAnchorB_0) :x) l_scale))))
            (if (JR/sequals "PulleyJointSecondGroundAnchorY" l_property)
                (do
                (JR/jreturn (* (JR/fget (JR/invoke @l_current :jm_getGroundAnchorB_0) :y) l_scale))))
            (if (JR/sequals "PulleyJointRatio" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getRatio_0))))))
            (JR/jreturn 0.0)))
        (if (JR/instance-of l_joint 'GearJoint)
            (do
            (vreset! l_current l_joint)
            (if (JR/sequals "GearJointRatio" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getRatio_0))))))
            (if (JR/sequals "GearJointFirstJoint" l_property)
                (do
                (JR/jreturn (GDPhysicsJointSettings/jm_id_2 l_joints (JR/invoke @l_current :jm_getJoint1_0)))))
            (if (JR/sequals "GearJointSecondJoint" l_property)
                (do
                (JR/jreturn (GDPhysicsJointSettings/jm_id_2 l_joints (JR/invoke @l_current :jm_getJoint2_0)))))
            (JR/jreturn 0.0)))
        (if (JR/instance-of l_joint 'MouseJoint)
            (do
            (vreset! l_current l_joint)
            (if (JR/sequals "MouseJointTargetX" l_property)
                (do
                (JR/jreturn (* (JR/fget (JR/invoke @l_current :jm_getTarget_0) :x) l_scale))))
            (if (JR/sequals "MouseJointTargetY" l_property)
                (do
                (JR/jreturn (* (JR/fget (JR/invoke @l_current :jm_getTarget_0) :y) l_scale))))
            (if (JR/sequals "MouseJointMaxForce" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getMaxForce_0))))))
            (if (JR/sequals "MouseJointFrequency" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getFrequency_0))))))
            (if (JR/sequals "MouseJointDampingRatio" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getDampingRatio_0))))))
            (JR/jreturn 0.0)))
        (if (JR/instance-of l_joint 'WheelJoint)
            (do
            (vreset! l_current l_joint)
            (if (JR/sequals "WheelJointAxisAngle" l_property)
                (do
                (JR/jreturn (GDPhysicsJointSettings/jm_axisAngle_1 (JR/invoke @l_current :jm_getLocalAxisA_0)))))
            (if (JR/sequals "WheelJointTranslation" l_property)
                (do
                (JR/jreturn (double (JR/c2i (* (JR/invoke @l_current :jm_getJointTranslation_0) l_scale))))))
            (if (JR/sequals "WheelJointSpeed" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke @l_current :jm_getJointSpeed_0))))))
            (if (JR/sequals "WheelJointMaxMotorTorque" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getMaxMotorTorque_0))))))
            (if (JR/sequals "WheelJointMotorTorque" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getMotorTorque_1 l_inverseDt))))))
            (if (JR/sequals "WheelJointMotorSpeed" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke @l_current :jm_getMotorSpeed_0))))))
            (if (JR/sequals "WheelJointFrequency" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getSpringFrequencyHz_0))))))
            (if (JR/sequals "WheelJointDampingRatio" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getSpringDampingRatio_0))))))
            (if (JR/sequals "WheelJointMotorEnabled" l_property)
                (do
                (JR/jreturn (double (JR/c2i (if (JR/invoke @l_current :jm_isMotorEnabled_0) 1 0))))))
            (JR/jreturn 0.0)))
        (if (JR/instance-of l_joint 'FrictionJoint)
            (do
            (vreset! l_current l_joint)
            (if (JR/sequals "FrictionJointMaxForce" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getMaxForce_0))))))
            (if (JR/sequals "FrictionJointMaxTorque" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getMaxTorque_0))))))
            (JR/jreturn 0.0)))
        (if (JR/instance-of l_joint 'RopeJoint)
            (do
            (vreset! l_current l_joint)
            (if (JR/sequals "RopeJointMaxLength" l_property)
                (do
                (JR/jreturn (double (JR/c2i (* (JR/invoke @l_current :jm_getMaxLength_0) l_scale))))))
            (JR/jreturn 0.0)))
        (if (JR/instance-of l_joint 'WeldJoint)
            (do
            (vreset! l_current l_joint)
            (if (JR/sequals "WeldJointReferenceAngle" l_property)
                (do
                (JR/jreturn (java.lang.Math/toDegrees (double (JR/invoke @l_current :jm_getReferenceAngle_0))))))
            (if (JR/sequals "WeldJointFrequency" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getFrequency_0))))))
            (if (JR/sequals "WeldJointDampingRatio" l_property)
                (do
                (JR/jreturn (double (JR/c2i (JR/invoke @l_current :jm_getDampingRatio_0))))))
            (JR/jreturn 0.0)))
        0.0)))

    
(defn jm_update_4 [p_joint p_property p_value p_scale]
  (let [this nil l_joint p_joint l_property p_property l_value p_value l_scale p_scale l_v (volatile! nil) l_target (volatile! nil)](JR/method
        (if (or (java.lang.Double/isNaN l_value) (java.lang.Double/isInfinite l_value))
            (do
            (JR/jreturn)))
        (vreset! l_v (JR/f32 l_value))
        (if (JR/instance-of l_joint 'DistanceJoint)
            (do
            (vreset! l_target l_joint)
            (if (and (JR/sequals l_property "DistanceJointLength") (> @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setLength_1 (/ (double @l_v) l_scale)))
                (if (and (JR/sequals l_property "DistanceJointFrequency") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setFrequency_1 @l_v))
                (if (and (JR/sequals l_property "DistanceJointDampingRatio") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setDampingRatio_1 @l_v))))))
            (if (JR/instance-of l_joint 'RevoluteJoint)
            (do
            (vreset! l_target l_joint)
            (if (and (JR/sequals l_property "RevoluteJointMaxMotorTorque") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setMaxMotorTorque_1 @l_v))
                (if (JR/sequals l_property "RevoluteJointMotorSpeed")
                (do
                (JR/invoke @l_target :jm_setMotorSpeed_1 (JR/f32 (java.lang.Math/toRadians (double l_value))))))))
            (if (JR/instance-of l_joint 'PrismaticJoint)
            (do
            (vreset! l_target l_joint)
            (if (and (JR/sequals l_property "PrismaticJointMaxMotorForce") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setMaxMotorForce_1 @l_v))
                (if (JR/sequals l_property "PrismaticJointMotorSpeed")
                (do
                (JR/invoke @l_target :jm_setMotorSpeed_1 (/ (double @l_v) l_scale))))))
            (if (JR/instance-of l_joint 'MouseJoint)
            (do
            (vreset! l_target l_joint)
            (if (and (JR/sequals l_property "MouseJointFrequency") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setFrequency_1 @l_v))
                (if (and (JR/sequals l_property "MouseJointDampingRatio") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setDampingRatio_1 @l_v))
                (if (and (JR/sequals l_property "MouseJointMaxForce") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setMaxForce_1 @l_v))))))
            (if (JR/instance-of l_joint 'WheelJoint)
            (do
            (vreset! l_target l_joint)
            (if (and (JR/sequals l_property "WheelJointFrequency") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setSpringFrequencyHz_1 @l_v))
                (if (and (JR/sequals l_property "WheelJointDampingRatio") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setSpringDampingRatio_1 @l_v))
                (if (and (JR/sequals l_property "WheelJointMaxMotorTorque") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setMaxMotorTorque_1 @l_v))
                (if (JR/sequals l_property "WheelJointMotorSpeed")
                (do
                (JR/invoke @l_target :jm_setMotorSpeed_1 (JR/f32 (java.lang.Math/toRadians (double l_value))))))))))
            (if (JR/instance-of l_joint 'WeldJoint)
            (do
            (vreset! l_target l_joint)
            (if (and (JR/sequals l_property "WeldJointFrequency") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setFrequency_1 @l_v))
                (if (and (JR/sequals l_property "WeldJointDampingRatio") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setDampingRatio_1 @l_v)))))
            (if (JR/instance-of l_joint 'FrictionJoint)
            (do
            (vreset! l_target l_joint)
            (if (and (JR/sequals l_property "FrictionJointMaxTorque") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setMaxTorque_1 @l_v))
                (if (and (JR/sequals l_property "FrictionJointMaxForce") (>= @l_v 0.0))
                (do
                (JR/invoke @l_target :jm_setMaxForce_1 @l_v)))))
            (if (and (JR/instance-of l_joint 'GearJoint) (JR/sequals l_property "GearJointRatio"))
            (do
            (JR/invoke l_joint :jm_setRatio_1 @l_v))
            (if (and (and (JR/instance-of l_joint 'RopeJoint) (JR/sequals l_property "RopeJointMaxLength")) (> @l_v 0.0))
            (do
            (JR/invoke l_joint :jm_setMaxLength_1 (/ (double @l_v) l_scale)))))))))))))))



