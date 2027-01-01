# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)

# Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
# Java class GDPhysicsJointSettings
(var jproto nil)
(var jnew_0 nil)
(var jm_axisAngle nil)
(var jm_id nil)
(var jm_read nil)
(var jm_update nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPhysicsJointSettings" :jname "org.allbinary.game.canvas.GDPhysicsJointSettings"} jproto))
    this))

    
(set jm_axisAngle (fn jm_axisAngle [_axis]
        (* (math/atan2 (_axis :f_y) (_axis :f_x)) (/ 180 math/pi))))
    
(set jm_id (fn jm_id [_joints _joint]
    (label jreturn
        (do (def jeach (JR/iterableValues (JR/invoke _joints :jm_keySet))) (var jindex 0)
            (while (< jindex (length jeach)) (var _key (jeach jindex)) (++ jindex)
                (do
            (if (= _joint (JR/invoke _joints :jm_get _key))
                (do
                (return jreturn _key))))))
        (return jreturn 0))))
    
(set jm_read (fn jm_read [_joints _joint _property _scale _inverseDt]
        (if (JR/instanceOf _joint "DistanceJoint")
            (do
            (var _current _joint)
            (if (= "DistanceJointDampingRatio" _property)
                (do
                (break (JR/invoke _current :jm_getDampingRatio))))
            (if (= "DistanceJointFrequency" _property)
                (do
                (break (JR/invoke _current :jm_getFrequency))))
            (if (= "DistanceJointLength" _property)
                (do
                (break (* (JR/invoke _current :jm_getLength) _scale))))
            (break 0)))
        (if (JR/instanceOf _joint "RevoluteJoint")
            (do
            (var _current _joint)
            (if (= "RevoluteJointReferenceAngle" _property)
                (do
                (break (* (JR/invoke _current :jm_getReferenceAngle) (/ 180 math/pi)))))
            (if (= "RevoluteJointAngle" _property)
                (do
                (break (* (JR/invoke _current :jm_getJointAngle) (/ 180 math/pi)))))
            (if (= "RevoluteJointSpeed" _property)
                (do
                (break (* (JR/invoke _current :jm_getJointSpeed) (/ 180 math/pi)))))
            (if (= "RevoluteJointMinAngle" _property)
                (do
                (break (* (JR/invoke _current :jm_getLowerLimit) (/ 180 math/pi)))))
            (if (= "RevoluteJointMaxAngle" _property)
                (do
                (break (* (JR/invoke _current :jm_getUpperLimit) (/ 180 math/pi)))))
            (if (= "RevoluteJointMaxMotorTorque" _property)
                (do
                (break (JR/invoke _current :jm_getMaxMotorTorque))))
            (if (= "RevoluteJointMotorTorque" _property)
                (do
                (break (JR/invoke _current :jm_getMotorTorque _inverseDt))))
            (if (= "RevoluteJointMotorSpeed" _property)
                (do
                (break (* (JR/invoke _current :jm_getMotorSpeed) (/ 180 math/pi)))))
            (if (= "RevoluteJointMotorEnabled" _property)
                (do
                (break (if (JR/invoke _current :jm_isMotorEnabled) 1 0))))
            (if (= "RevoluteJointLimitsEnabled" _property)
                (do
                (break (if (JR/invoke _current :jm_isLimitEnabled) 1 0))))
            (break 0)))
        (if (JR/instanceOf _joint "PrismaticJoint")
            (do
            (var _current _joint)
            (if (= "PrismaticJointAxisAngle" _property)
                (do
                (break (jm_axisAngle (JR/invoke _current :jm_getLocalAxisA)))))
            (if (= "PrismaticJointSpeed" _property)
                (do
                (break (* (JR/invoke _current :jm_getJointSpeed) _scale))))
            (if (= "PrismaticJointTranslation" _property)
                (do
                (break (* (JR/invoke _current :jm_getJointTranslation) _scale))))
            (if (= "PrismaticJointReferenceAngle" _property)
                (do
                (break (* (JR/invoke _current :jm_getReferenceAngle) (/ 180 math/pi)))))
            (if (= "PrismaticJointMinTranslation" _property)
                (do
                (break (* (JR/invoke _current :jm_getLowerLimit) _scale))))
            (if (= "PrismaticJointMaxTranslation" _property)
                (do
                (break (* (JR/invoke _current :jm_getUpperLimit) _scale))))
            (if (= "PrismaticJointMotorForce" _property)
                (do
                (break (JR/invoke _current :jm_getMotorForce _inverseDt))))
            (if (= "PrismaticJointMotorSpeed" _property)
                (do
                (break (* (JR/invoke _current :jm_getMotorSpeed) _scale))))
            (if (= "PrismaticJointMaxMotorForce" _property)
                (do
                (break (JR/invoke _current :jm_getMaxMotorForce))))
            (if (= "PrismaticJointMotorEnabled" _property)
                (do
                (break (if (JR/invoke _current :jm_isMotorEnabled) 1 0))))
            (if (= "PrismaticJointLimitsEnabled" _property)
                (do
                (break (if (JR/invoke _current :jm_isLimitEnabled) 1 0))))
            (break 0)))
        (if (JR/instanceOf _joint "PulleyJoint")
            (do
            (var _current _joint)
            (if (= "PulleyJointFirstLength" _property)
                (do
                (break (* (JR/invoke _current :jm_getLengthA) _scale))))
            (if (= "PulleyJointSecondLength" _property)
                (do
                (break (* (JR/invoke _current :jm_getLengthB) _scale))))
            (if (= "PulleyJointFirstGroundAnchorX" _property)
                (do
                (break (* ((JR/invoke _current :jm_getGroundAnchorA) :f_x) _scale))))
            (if (= "PulleyJointFirstGroundAnchorY" _property)
                (do
                (break (* ((JR/invoke _current :jm_getGroundAnchorA) :f_y) _scale))))
            (if (= "PulleyJointSecondGroundAnchorX" _property)
                (do
                (break (* ((JR/invoke _current :jm_getGroundAnchorB) :f_x) _scale))))
            (if (= "PulleyJointSecondGroundAnchorY" _property)
                (do
                (break (* ((JR/invoke _current :jm_getGroundAnchorB) :f_y) _scale))))
            (if (= "PulleyJointRatio" _property)
                (do
                (break (JR/invoke _current :jm_getRatio))))
            (break 0)))
        (if (JR/instanceOf _joint "GearJoint")
            (do
            (var _current _joint)
            (if (= "GearJointRatio" _property)
                (do
                (break (JR/invoke _current :jm_getRatio))))
            (if (= "GearJointFirstJoint" _property)
                (do
                (break (jm_id _joints (JR/invoke _current :jm_getJoint1)))))
            (if (= "GearJointSecondJoint" _property)
                (do
                (break (jm_id _joints (JR/invoke _current :jm_getJoint2)))))
            (break 0)))
        (if (JR/instanceOf _joint "MouseJoint")
            (do
            (var _current _joint)
            (if (= "MouseJointTargetX" _property)
                (do
                (break (* ((JR/invoke _current :jm_getTarget) :f_x) _scale))))
            (if (= "MouseJointTargetY" _property)
                (do
                (break (* ((JR/invoke _current :jm_getTarget) :f_y) _scale))))
            (if (= "MouseJointMaxForce" _property)
                (do
                (break (JR/invoke _current :jm_getMaxForce))))
            (if (= "MouseJointFrequency" _property)
                (do
                (break (JR/invoke _current :jm_getFrequency))))
            (if (= "MouseJointDampingRatio" _property)
                (do
                (break (JR/invoke _current :jm_getDampingRatio))))
            (break 0)))
        (if (JR/instanceOf _joint "WheelJoint")
            (do
            (var _current _joint)
            (if (= "WheelJointAxisAngle" _property)
                (do
                (break (jm_axisAngle (JR/invoke _current :jm_getLocalAxisA)))))
            (if (= "WheelJointTranslation" _property)
                (do
                (break (* (JR/invoke _current :jm_getJointTranslation) _scale))))
            (if (= "WheelJointSpeed" _property)
                (do
                (break (* (JR/invoke _current :jm_getJointSpeed) (/ 180 math/pi)))))
            (if (= "WheelJointMaxMotorTorque" _property)
                (do
                (break (JR/invoke _current :jm_getMaxMotorTorque))))
            (if (= "WheelJointMotorTorque" _property)
                (do
                (break (JR/invoke _current :jm_getMotorTorque _inverseDt))))
            (if (= "WheelJointMotorSpeed" _property)
                (do
                (break (* (JR/invoke _current :jm_getMotorSpeed) (/ 180 math/pi)))))
            (if (= "WheelJointFrequency" _property)
                (do
                (break (JR/invoke _current :jm_getSpringFrequencyHz))))
            (if (= "WheelJointDampingRatio" _property)
                (do
                (break (JR/invoke _current :jm_getSpringDampingRatio))))
            (if (= "WheelJointMotorEnabled" _property)
                (do
                (break (if (JR/invoke _current :jm_isMotorEnabled) 1 0))))
            (break 0)))
        (if (JR/instanceOf _joint "FrictionJoint")
            (do
            (var _current _joint)
            (if (= "FrictionJointMaxForce" _property)
                (do
                (break (JR/invoke _current :jm_getMaxForce))))
            (if (= "FrictionJointMaxTorque" _property)
                (do
                (break (JR/invoke _current :jm_getMaxTorque))))
            (break 0)))
        (if (JR/instanceOf _joint "RopeJoint")
            (do
            (var _current _joint)
            (if (= "RopeJointMaxLength" _property)
                (do
                (break (* (JR/invoke _current :jm_getMaxLength) _scale))))
            (break 0)))
        (if (JR/instanceOf _joint "WeldJoint")
            (do
            (var _current _joint)
            (if (= "WeldJointReferenceAngle" _property)
                (do
                (break (* (JR/invoke _current :jm_getReferenceAngle) (/ 180 math/pi)))))
            (if (= "WeldJointFrequency" _property)
                (do
                (break (JR/invoke _current :jm_getFrequency))))
            (if (= "WeldJointDampingRatio" _property)
                (do
                (break (JR/invoke _current :jm_getDampingRatio))))
            (break 0)))
        (break 0)))
    
(set jm_update (fn jm_update [_joint _property _value _scale]
        (if (or (Double/jm_isNaN _value) (Double/jm_isInfinite _value))
            (do
            (break)))
        (var _v (JR/f32 _value))
        (if (JR/instanceOf _joint "DistanceJoint")
            (do
            (var _target _joint)
            (if (and (= _property "DistanceJointLength") (> _v 0))
                (do
                (JR/invoke _target :jm_setLength (/ _v _scale)))
                (if (and (= _property "DistanceJointFrequency") (>= _v 0))
                (do
                (JR/invoke _target :jm_setFrequency _v))
                (if (and (= _property "DistanceJointDampingRatio") (>= _v 0))
                (do
                (JR/invoke _target :jm_setDampingRatio _v))))))
            (if (JR/instanceOf _joint "RevoluteJoint")
            (do
            (var _target _joint)
            (if (and (= _property "RevoluteJointMaxMotorTorque") (>= _v 0))
                (do
                (JR/invoke _target :jm_setMaxMotorTorque _v))
                (if (= _property "RevoluteJointMotorSpeed")
                (do
                (JR/invoke _target :jm_setMotorSpeed (JR/f32 (* _value (/ math/pi 180))))))))
            (if (JR/instanceOf _joint "PrismaticJoint")
            (do
            (var _target _joint)
            (if (and (= _property "PrismaticJointMaxMotorForce") (>= _v 0))
                (do
                (JR/invoke _target :jm_setMaxMotorForce _v))
                (if (= _property "PrismaticJointMotorSpeed")
                (do
                (JR/invoke _target :jm_setMotorSpeed (/ _v _scale))))))
            (if (JR/instanceOf _joint "MouseJoint")
            (do
            (var _target _joint)
            (if (and (= _property "MouseJointFrequency") (>= _v 0))
                (do
                (JR/invoke _target :jm_setFrequency _v))
                (if (and (= _property "MouseJointDampingRatio") (>= _v 0))
                (do
                (JR/invoke _target :jm_setDampingRatio _v))
                (if (and (= _property "MouseJointMaxForce") (>= _v 0))
                (do
                (JR/invoke _target :jm_setMaxForce _v))))))
            (if (JR/instanceOf _joint "WheelJoint")
            (do
            (var _target _joint)
            (if (and (= _property "WheelJointFrequency") (>= _v 0))
                (do
                (JR/invoke _target :jm_setSpringFrequencyHz _v))
                (if (and (= _property "WheelJointDampingRatio") (>= _v 0))
                (do
                (JR/invoke _target :jm_setSpringDampingRatio _v))
                (if (and (= _property "WheelJointMaxMotorTorque") (>= _v 0))
                (do
                (JR/invoke _target :jm_setMaxMotorTorque _v))
                (if (= _property "WheelJointMotorSpeed")
                (do
                (JR/invoke _target :jm_setMotorSpeed (JR/f32 (* _value (/ math/pi 180))))))))))
            (if (JR/instanceOf _joint "WeldJoint")
            (do
            (var _target _joint)
            (if (and (= _property "WeldJointFrequency") (>= _v 0))
                (do
                (JR/invoke _target :jm_setFrequency _v))
                (if (and (= _property "WeldJointDampingRatio") (>= _v 0))
                (do
                (JR/invoke _target :jm_setDampingRatio _v)))))
            (if (JR/instanceOf _joint "FrictionJoint")
            (do
            (var _target _joint)
            (if (and (= _property "FrictionJointMaxTorque") (>= _v 0))
                (do
                (JR/invoke _target :jm_setMaxTorque _v))
                (if (and (= _property "FrictionJointMaxForce") (>= _v 0))
                (do
                (JR/invoke _target :jm_setMaxForce _v)))))
            (if (and (JR/instanceOf _joint "GearJoint") (= _property "GearJointRatio"))
            (do
            (JR/invoke _joint :jm_setRatio _v))
            (if (and (and (JR/instanceOf _joint "RopeJoint") (= _property "RopeJointMaxLength")) (> _v 0))
            (do
            (JR/invoke _joint :jm_setMaxLength (/ _v _scale))))))))))))))

(set jproto @{:java-type "GDPhysicsJointSettings" :java-interfaces [] })


