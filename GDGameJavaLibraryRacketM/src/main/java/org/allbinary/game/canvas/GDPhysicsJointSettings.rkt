#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Double.rkt")
(lazy-require ["../../../../org/jbox2d/dynamics/joints/DistanceJoint.rkt" (DistanceJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/FrictionJoint.rkt" (FrictionJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/GearJoint.rkt" (GearJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/MouseJoint.rkt" (MouseJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/PrismaticJoint.rkt" (PrismaticJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/PulleyJoint.rkt" (PulleyJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/RevoluteJoint.rkt" (RevoluteJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/RopeJoint.rkt" (RopeJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/WeldJoint.rkt" (WeldJoint.jclassValue)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/WheelJoint.rkt" (WheelJoint.jclassValue)])
(provide (all-defined-out))

; Property conversion between GDevelop pixels/degrees and JBox2D metres/radians. 
(define GDPhysicsJointSettings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPhysicsJointSettings")))
(define (GDPhysicsJointSettings.jclassValue) GDPhysicsJointSettings%)
(JR.registerType "GDPhysicsJointSettings" GDPhysicsJointSettings%)

(define (GDPhysicsJointSettings.jinit_0 this)
  (void))
(define (GDPhysicsJointSettings.jnew_0)
  (define this (new GDPhysicsJointSettings% [jclass "GDPhysicsJointSettings"]))
  (GDPhysicsJointSettings.jinit_0 this)
  this)

(define (GDPhysicsJointSettings.jm_axisAngle_1 _axis)
    (let ()
      (let/ec jreturn
        (jreturn (toDegrees (atan2 (JR.get-field f_y _axis) (JR.get-field f_x _axis)))))))

(define (GDPhysicsJointSettings.jm_id_2 _joints _joint)
    (let ([_key JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.send _joints jm_keySet_0) (lambda (_key)
                (let/ec jcontinue
            (when (eq? _joint (JR.send _joints jm_get_1 _key))
                (begin
                (jreturn _key)))))))
        (jreturn 0))))

(define (GDPhysicsJointSettings.jm_read_5 _joints _joint _property _scale _inverseDt)
    (let ([_current JR.null])
      (let/ec jreturn
        (when (is-a? _joint (DistanceJoint.jclassValue))
            (begin
            (set! _current _joint)
            (when (equal? "DistanceJointDampingRatio" _property)
                (begin
                (jreturn (JR.send _current jm_getDampingRatio_0))))
            (when (equal? "DistanceJointFrequency" _property)
                (begin
                (jreturn (JR.send _current jm_getFrequency_0))))
            (when (equal? "DistanceJointLength" _property)
                (begin
                (jreturn (JR.f32 (* (JR.send _current jm_getLength_0) _scale)))))
            (jreturn 0.0)))
        (when (is-a? _joint (RevoluteJoint.jclassValue))
            (begin
            (set! _current _joint)
            (when (equal? "RevoluteJointReferenceAngle" _property)
                (begin
                (jreturn (toDegrees (JR.send _current jm_getReferenceAngle_0)))))
            (when (equal? "RevoluteJointAngle" _property)
                (begin
                (jreturn (toDegrees (JR.send _current jm_getJointAngle_0)))))
            (when (equal? "RevoluteJointSpeed" _property)
                (begin
                (jreturn (toDegrees (JR.send _current jm_getJointSpeed_0)))))
            (when (equal? "RevoluteJointMinAngle" _property)
                (begin
                (jreturn (toDegrees (JR.send _current jm_getLowerLimit_0)))))
            (when (equal? "RevoluteJointMaxAngle" _property)
                (begin
                (jreturn (toDegrees (JR.send _current jm_getUpperLimit_0)))))
            (when (equal? "RevoluteJointMaxMotorTorque" _property)
                (begin
                (jreturn (JR.send _current jm_getMaxMotorTorque_0))))
            (when (equal? "RevoluteJointMotorTorque" _property)
                (begin
                (jreturn (JR.send _current jm_getMotorTorque_1 _inverseDt))))
            (when (equal? "RevoluteJointMotorSpeed" _property)
                (begin
                (jreturn (toDegrees (JR.send _current jm_getMotorSpeed_0)))))
            (when (equal? "RevoluteJointMotorEnabled" _property)
                (begin
                (jreturn (JR.toDouble (if (JR.send _current jm_isMotorEnabled_0) 1 0)))))
            (when (equal? "RevoluteJointLimitsEnabled" _property)
                (begin
                (jreturn (JR.toDouble (if (JR.send _current jm_isLimitEnabled_0) 1 0)))))
            (jreturn 0.0)))
        (when (is-a? _joint (PrismaticJoint.jclassValue))
            (begin
            (set! _current _joint)
            (when (equal? "PrismaticJointAxisAngle" _property)
                (begin
                (jreturn (GDPhysicsJointSettings.jm_axisAngle_1 (JR.send _current jm_getLocalAxisA_0)))))
            (when (equal? "PrismaticJointSpeed" _property)
                (begin
                (jreturn (JR.f32 (* (JR.send _current jm_getJointSpeed_0) _scale)))))
            (when (equal? "PrismaticJointTranslation" _property)
                (begin
                (jreturn (JR.f32 (* (JR.send _current jm_getJointTranslation_0) _scale)))))
            (when (equal? "PrismaticJointReferenceAngle" _property)
                (begin
                (jreturn (toDegrees (JR.send _current jm_getReferenceAngle_0)))))
            (when (equal? "PrismaticJointMinTranslation" _property)
                (begin
                (jreturn (JR.f32 (* (JR.send _current jm_getLowerLimit_0) _scale)))))
            (when (equal? "PrismaticJointMaxTranslation" _property)
                (begin
                (jreturn (JR.f32 (* (JR.send _current jm_getUpperLimit_0) _scale)))))
            (when (equal? "PrismaticJointMotorForce" _property)
                (begin
                (jreturn (JR.send _current jm_getMotorForce_1 _inverseDt))))
            (when (equal? "PrismaticJointMotorSpeed" _property)
                (begin
                (jreturn (JR.f32 (* (JR.send _current jm_getMotorSpeed_0) _scale)))))
            (when (equal? "PrismaticJointMaxMotorForce" _property)
                (begin
                (jreturn (JR.send _current jm_getMaxMotorForce_0))))
            (when (equal? "PrismaticJointMotorEnabled" _property)
                (begin
                (jreturn (JR.toDouble (if (JR.send _current jm_isMotorEnabled_0) 1 0)))))
            (when (equal? "PrismaticJointLimitsEnabled" _property)
                (begin
                (jreturn (JR.toDouble (if (JR.send _current jm_isLimitEnabled_0) 1 0)))))
            (jreturn 0.0)))
        (when (is-a? _joint (PulleyJoint.jclassValue))
            (begin
            (set! _current _joint)
            (when (equal? "PulleyJointFirstLength" _property)
                (begin
                (jreturn (JR.f32 (* (JR.send _current jm_getLengthA_0) _scale)))))
            (when (equal? "PulleyJointSecondLength" _property)
                (begin
                (jreturn (JR.f32 (* (JR.send _current jm_getLengthB_0) _scale)))))
            (when (equal? "PulleyJointFirstGroundAnchorX" _property)
                (begin
                (jreturn (* (JR.get-field f_x (JR.send _current jm_getGroundAnchorA_0)) _scale))))
            (when (equal? "PulleyJointFirstGroundAnchorY" _property)
                (begin
                (jreturn (* (JR.get-field f_y (JR.send _current jm_getGroundAnchorA_0)) _scale))))
            (when (equal? "PulleyJointSecondGroundAnchorX" _property)
                (begin
                (jreturn (* (JR.get-field f_x (JR.send _current jm_getGroundAnchorB_0)) _scale))))
            (when (equal? "PulleyJointSecondGroundAnchorY" _property)
                (begin
                (jreturn (* (JR.get-field f_y (JR.send _current jm_getGroundAnchorB_0)) _scale))))
            (when (equal? "PulleyJointRatio" _property)
                (begin
                (jreturn (JR.send _current jm_getRatio_0))))
            (jreturn 0.0)))
        (when (is-a? _joint (GearJoint.jclassValue))
            (begin
            (set! _current _joint)
            (when (equal? "GearJointRatio" _property)
                (begin
                (jreturn (JR.send _current jm_getRatio_0))))
            (when (equal? "GearJointFirstJoint" _property)
                (begin
                (jreturn (GDPhysicsJointSettings.jm_id_2 _joints (JR.send _current jm_getJoint1_0)))))
            (when (equal? "GearJointSecondJoint" _property)
                (begin
                (jreturn (GDPhysicsJointSettings.jm_id_2 _joints (JR.send _current jm_getJoint2_0)))))
            (jreturn 0.0)))
        (when (is-a? _joint (MouseJoint.jclassValue))
            (begin
            (set! _current _joint)
            (when (equal? "MouseJointTargetX" _property)
                (begin
                (jreturn (* (JR.get-field f_x (JR.send _current jm_getTarget_0)) _scale))))
            (when (equal? "MouseJointTargetY" _property)
                (begin
                (jreturn (* (JR.get-field f_y (JR.send _current jm_getTarget_0)) _scale))))
            (when (equal? "MouseJointMaxForce" _property)
                (begin
                (jreturn (JR.send _current jm_getMaxForce_0))))
            (when (equal? "MouseJointFrequency" _property)
                (begin
                (jreturn (JR.send _current jm_getFrequency_0))))
            (when (equal? "MouseJointDampingRatio" _property)
                (begin
                (jreturn (JR.send _current jm_getDampingRatio_0))))
            (jreturn 0.0)))
        (when (is-a? _joint (WheelJoint.jclassValue))
            (begin
            (set! _current _joint)
            (when (equal? "WheelJointAxisAngle" _property)
                (begin
                (jreturn (GDPhysicsJointSettings.jm_axisAngle_1 (JR.send _current jm_getLocalAxisA_0)))))
            (when (equal? "WheelJointTranslation" _property)
                (begin
                (jreturn (JR.f32 (* (JR.send _current jm_getJointTranslation_0) _scale)))))
            (when (equal? "WheelJointSpeed" _property)
                (begin
                (jreturn (toDegrees (JR.send _current jm_getJointSpeed_0)))))
            (when (equal? "WheelJointMaxMotorTorque" _property)
                (begin
                (jreturn (JR.send _current jm_getMaxMotorTorque_0))))
            (when (equal? "WheelJointMotorTorque" _property)
                (begin
                (jreturn (JR.send _current jm_getMotorTorque_1 _inverseDt))))
            (when (equal? "WheelJointMotorSpeed" _property)
                (begin
                (jreturn (toDegrees (JR.send _current jm_getMotorSpeed_0)))))
            (when (equal? "WheelJointFrequency" _property)
                (begin
                (jreturn (JR.send _current jm_getSpringFrequencyHz_0))))
            (when (equal? "WheelJointDampingRatio" _property)
                (begin
                (jreturn (JR.send _current jm_getSpringDampingRatio_0))))
            (when (equal? "WheelJointMotorEnabled" _property)
                (begin
                (jreturn (JR.toDouble (if (JR.send _current jm_isMotorEnabled_0) 1 0)))))
            (jreturn 0.0)))
        (when (is-a? _joint (FrictionJoint.jclassValue))
            (begin
            (set! _current _joint)
            (when (equal? "FrictionJointMaxForce" _property)
                (begin
                (jreturn (JR.send _current jm_getMaxForce_0))))
            (when (equal? "FrictionJointMaxTorque" _property)
                (begin
                (jreturn (JR.send _current jm_getMaxTorque_0))))
            (jreturn 0.0)))
        (when (is-a? _joint (RopeJoint.jclassValue))
            (begin
            (set! _current _joint)
            (when (equal? "RopeJointMaxLength" _property)
                (begin
                (jreturn (JR.f32 (* (JR.send _current jm_getMaxLength_0) _scale)))))
            (jreturn 0.0)))
        (when (is-a? _joint (WeldJoint.jclassValue))
            (begin
            (set! _current _joint)
            (when (equal? "WeldJointReferenceAngle" _property)
                (begin
                (jreturn (toDegrees (JR.send _current jm_getReferenceAngle_0)))))
            (when (equal? "WeldJointFrequency" _property)
                (begin
                (jreturn (JR.send _current jm_getFrequency_0))))
            (when (equal? "WeldJointDampingRatio" _property)
                (begin
                (jreturn (JR.send _current jm_getDampingRatio_0))))
            (jreturn 0.0)))
        (jreturn 0.0))))

(define (GDPhysicsJointSettings.jm_update_4 _joint _property _value _scale)
    (let ([_v JR.null][_target JR.null])
      (let/ec jreturn
        (when (or (Double.jm_isNaN_1 _value) (Double.jm_isInfinite_1 _value))
            (begin
            (jreturn (void))))
        (set! _v (JR.f32 _value))
        (if (is-a? _joint (DistanceJoint.jclassValue))
            (begin
            (set! _target _joint)
            (if (and (equal? _property "DistanceJointLength") (> _v 0.0))
                (begin
                (JR.send _target jm_setLength_1 (JR.f32 (JR.fdiv _v _scale))))
                (if (and (equal? _property "DistanceJointFrequency") (>= _v 0.0))
                (begin
                (JR.send _target jm_setFrequency_1 _v))
                (when (and (equal? _property "DistanceJointDampingRatio") (>= _v 0.0))
                (begin
                (JR.send _target jm_setDampingRatio_1 _v))))))
            (if (is-a? _joint (RevoluteJoint.jclassValue))
            (begin
            (set! _target _joint)
            (if (and (equal? _property "RevoluteJointMaxMotorTorque") (>= _v 0.0))
                (begin
                (JR.send _target jm_setMaxMotorTorque_1 _v))
                (when (equal? _property "RevoluteJointMotorSpeed")
                (begin
                (JR.send _target jm_setMotorSpeed_1 (JR.f32 (toRadians _value)))))))
            (if (is-a? _joint (PrismaticJoint.jclassValue))
            (begin
            (set! _target _joint)
            (if (and (equal? _property "PrismaticJointMaxMotorForce") (>= _v 0.0))
                (begin
                (JR.send _target jm_setMaxMotorForce_1 _v))
                (when (equal? _property "PrismaticJointMotorSpeed")
                (begin
                (JR.send _target jm_setMotorSpeed_1 (JR.f32 (JR.fdiv _v _scale)))))))
            (if (is-a? _joint (MouseJoint.jclassValue))
            (begin
            (set! _target _joint)
            (if (and (equal? _property "MouseJointFrequency") (>= _v 0.0))
                (begin
                (JR.send _target jm_setFrequency_1 _v))
                (if (and (equal? _property "MouseJointDampingRatio") (>= _v 0.0))
                (begin
                (JR.send _target jm_setDampingRatio_1 _v))
                (when (and (equal? _property "MouseJointMaxForce") (>= _v 0.0))
                (begin
                (JR.send _target jm_setMaxForce_1 _v))))))
            (if (is-a? _joint (WheelJoint.jclassValue))
            (begin
            (set! _target _joint)
            (if (and (equal? _property "WheelJointFrequency") (>= _v 0.0))
                (begin
                (JR.send _target jm_setSpringFrequencyHz_1 _v))
                (if (and (equal? _property "WheelJointDampingRatio") (>= _v 0.0))
                (begin
                (JR.send _target jm_setSpringDampingRatio_1 _v))
                (if (and (equal? _property "WheelJointMaxMotorTorque") (>= _v 0.0))
                (begin
                (JR.send _target jm_setMaxMotorTorque_1 _v))
                (when (equal? _property "WheelJointMotorSpeed")
                (begin
                (JR.send _target jm_setMotorSpeed_1 (JR.f32 (toRadians _value)))))))))
            (if (is-a? _joint (WeldJoint.jclassValue))
            (begin
            (set! _target _joint)
            (if (and (equal? _property "WeldJointFrequency") (>= _v 0.0))
                (begin
                (JR.send _target jm_setFrequency_1 _v))
                (when (and (equal? _property "WeldJointDampingRatio") (>= _v 0.0))
                (begin
                (JR.send _target jm_setDampingRatio_1 _v)))))
            (if (is-a? _joint (FrictionJoint.jclassValue))
            (begin
            (set! _target _joint)
            (if (and (equal? _property "FrictionJointMaxTorque") (>= _v 0.0))
                (begin
                (JR.send _target jm_setMaxTorque_1 _v))
                (when (and (equal? _property "FrictionJointMaxForce") (>= _v 0.0))
                (begin
                (JR.send _target jm_setMaxForce_1 _v)))))
            (if (and (is-a? _joint (GearJoint.jclassValue)) (equal? _property "GearJointRatio"))
            (begin
            (JR.send _joint jm_setRatio_1 _v))
            (when (and (and (is-a? _joint (RopeJoint.jclassValue)) (equal? _property "RopeJointMaxLength")) (> _v 0.0))
            (begin
            (JR.send _joint jm_setMaxLength_1 (JR.f32 (JR.fdiv _v _scale))))))))))))))))



