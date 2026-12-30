#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../org/jbox2d/common/Vec2.rkt" (Vec2.jm_of_2)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/DistanceJointDef.rkt" (DistanceJointDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/FrictionJointDef.rkt" (FrictionJointDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/PrismaticJointDef.rkt" (PrismaticJointDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/PulleyJointDef.rkt" (PulleyJointDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/RevoluteJointDef.rkt" (RevoluteJointDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/RopeJointDef.rkt" (RopeJointDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/WeldJointDef.rkt" (WeldJointDef.jnew_0)])
(lazy-require ["../../../../org/jbox2d/dynamics/joints/WheelJointDef.rkt" (WheelJointDef.jnew_0)])
(provide (all-defined-out))

; Build a constraint from the two independent world-space anchors supplied by Physics2. 
(define GDPhysicsJoints%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPhysicsJoints")))
(define (GDPhysicsJoints.jclassValue) GDPhysicsJoints%)
(JR.registerType "GDPhysicsJoints" GDPhysicsJoints%)

(define (GDPhysicsJoints.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GDPhysicsJoints.jnew_0)
  (define this (new GDPhysicsJoints% [jclass "GDPhysicsJoints"]))
  (GDPhysicsJoints.jinit_0 this)
  this)

(define (GDPhysicsJoints.jm_enabled_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (or (or (JR.equalsIgnoreCase "yes" _value) (equal? "1" _value)) (Boolean.jm_parseBoolean_1 _value))))))

(define (GDPhysicsJoints.jm_angle_1 _degrees)
    (let ()
      (let/ec jreturn
        (jreturn (JR.f32 (toRadians _degrees))))))

(define (GDPhysicsJoints.jm_axis_2 _owner _degrees)
    (let ([_angle JR.null])
      (let/ec jreturn
        (set! _angle (- (toRadians _degrees) (JR.send _owner jm_getAngle_0)))
        (jreturn (Vec2.jm_of_2 (JR.f32 (cos _angle)) (JR.f32 (sin _angle)))))))

(define (GDPhysicsJoints.jm_position_3 _action _index _scale)
    (let ()
      (let/ec jreturn
        (jreturn (Vec2.jm_of_2 (JR.f32 (JR.fdiv (JR.f32 (JR.send _action jm_n_1 _index)) _scale)) (JR.f32 (JR.fdiv (JR.f32 (JR.send _action jm_n_1 (JR.i32 (+ _index 1)))) _scale)))))))

(define (GDPhysicsJoints.jm_create_5 _type _a _b _data _scale)
    (let ([_first JR.null][_second JR.null][_localA JR.null][_localB JR.null][_result JR.null][_friction JR.null][_rope JR.null][_weld JR.null][_wheel JR.null][_pulley JR.null][_ratio JR.null][_slider JR.null][_pivot JR.null][_distance JR.null])
      (let/ec jreturn
        (set! _first (GDPhysicsJoints.jm_position_3 _data 2 _scale))
        (set! _second (GDPhysicsJoints.jm_position_3 _data 5 _scale))
        (set! _localA (JR.send _a jm_getLocalPoint_1 _first))
        (set! _localB (JR.send _b jm_getLocalPoint_1 _second))
        (set! _result JR.null)
        (if (equal? "Physics2::AddDistanceJoint" _type)
            (begin
            (set! _distance (DistanceJointDef.jnew_0))
            (JR.send _distance jm_initialize_4 _a _b _first _second)
            (when (> (JR.send _data jm_n_1 7) 0.0)
                (begin
                (set-field! f_length _distance (JR.d2i (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 7)) _scale))))))
            (JR.set-field! f_frequencyHz _distance (JR.f32 (max 0 (JR.send _data jm_n_1 8))))
            (JR.set-field! f_dampingRatio _distance (if (= (JR.valueCall (JR.send _data jm_p_1 9) 'jm_length_0) 0) (JR.f32 1) (JR.f32 (max 0 (JR.send _data jm_n_1 9)))))
            (set! _result _distance))
            (if (equal? "Physics2::AddRevoluteJointBetweenTwoBodies" _type)
            (begin
            (set! _pivot (RevoluteJointDef.jnew_0))
            (JR.send (JR.get-field f_localAnchorA _pivot) jm_set_1 _localA)
            (JR.send (JR.get-field f_localAnchorB _pivot) jm_set_1 _localB)
            (JR.set-field! f_enableLimit _pivot (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 7)))
            (JR.set-field! f_referenceAngle _pivot (GDPhysicsJoints.jm_angle_1 (JR.send _data jm_n_1 8)))
            (JR.set-field! f_lowerAngle _pivot (GDPhysicsJoints.jm_angle_1 (JR.send _data jm_n_1 9)))
            (JR.set-field! f_upperAngle _pivot (GDPhysicsJoints.jm_angle_1 (JR.send _data jm_n_1 10)))
            (JR.set-field! f_enableMotor _pivot (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 11)))
            (JR.set-field! f_motorSpeed _pivot (GDPhysicsJoints.jm_angle_1 (JR.send _data jm_n_1 12)))
            (JR.set-field! f_maxMotorTorque _pivot (JR.f32 (max 0 (JR.send _data jm_n_1 13))))
            (set! _result _pivot))
            (if (equal? "Physics2::AddPrismaticJoint" _type)
            (begin
            (set! _slider (PrismaticJointDef.jnew_0))
            (JR.send (JR.get-field f_localAnchorA _slider) jm_set_1 _localA)
            (JR.send (JR.get-field f_localAnchorB _slider) jm_set_1 _localB)
            (JR.send (JR.get-field f_localAxisA _slider) jm_set_1 (GDPhysicsJoints.jm_axis_2 _a (JR.send _data jm_n_1 7)))
            (JR.set-field! f_referenceAngle _slider (GDPhysicsJoints.jm_angle_1 (JR.send _data jm_n_1 8)))
            (JR.set-field! f_enableLimit _slider (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 9)))
            (JR.set-field! f_lowerTranslation _slider (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 10)) _scale)))
            (JR.set-field! f_upperTranslation _slider (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 11)) _scale)))
            (JR.set-field! f_enableMotor _slider (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 12)))
            (JR.set-field! f_motorSpeed _slider (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 13)) _scale)))
            (JR.set-field! f_maxMotorForce _slider (JR.f32 (max 0 (JR.send _data jm_n_1 14))))
            (set! _result _slider))
            (if (equal? "Physics2::AddPulleyJoint" _type)
            (begin
            (set! _pulley (PulleyJointDef.jnew_0))
            (set! _ratio (JR.f32 (JR.send _data jm_n_1 13)))
            (JR.send _pulley jm_initialize_7 _a _b (GDPhysicsJoints.jm_position_3 _data 7 _scale) (GDPhysicsJoints.jm_position_3 _data 9 _scale) _first _second (if (> _ratio 0.0) _ratio (JR.f32 1)))
            (when (> (JR.send _data jm_n_1 11) 0.0)
                (begin
                (JR.set-field! f_lengthA _pulley (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 11)) _scale)))))
            (when (> (JR.send _data jm_n_1 12) 0.0)
                (begin
                (JR.set-field! f_lengthB _pulley (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 12)) _scale)))))
            (set! _result _pulley))
            (if (equal? "Physics2::AddWheelJoint" _type)
            (begin
            (set! _wheel (WheelJointDef.jnew_0))
            (JR.send (JR.get-field f_localAnchorA _wheel) jm_set_1 _localA)
            (JR.send (JR.get-field f_localAnchorB _wheel) jm_set_1 _localB)
            (JR.send (JR.get-field f_localAxisA _wheel) jm_set_1 (GDPhysicsJoints.jm_axis_2 _a (JR.send _data jm_n_1 7)))
            (JR.set-field! f_frequencyHz _wheel (if (> (JR.send _data jm_n_1 8) 0.0) (JR.f32 (JR.send _data jm_n_1 8)) (JR.f32 1)))
            (JR.set-field! f_dampingRatio _wheel (JR.f32 (max 0 (JR.send _data jm_n_1 9))))
            (JR.set-field! f_enableMotor _wheel (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 10)))
            (JR.set-field! f_motorSpeed _wheel (GDPhysicsJoints.jm_angle_1 (JR.send _data jm_n_1 11)))
            (JR.set-field! f_maxMotorTorque _wheel (JR.f32 (max 0 (JR.send _data jm_n_1 12))))
            (set! _result _wheel))
            (if (equal? "Physics2::AddWeldJoint" _type)
            (begin
            (set! _weld (WeldJointDef.jnew_0))
            (JR.send (JR.get-field f_localAnchorA _weld) jm_set_1 _localA)
            (JR.send (JR.get-field f_localAnchorB _weld) jm_set_1 _localB)
            (JR.set-field! f_referenceAngle _weld (GDPhysicsJoints.jm_angle_1 (JR.send _data jm_n_1 7)))
            (JR.set-field! f_frequencyHz _weld (if (> (JR.send _data jm_n_1 8) 0.0) (JR.f32 (JR.send _data jm_n_1 8)) (JR.f32 1)))
            (JR.set-field! f_dampingRatio _weld (JR.f32 (max 0 (JR.send _data jm_n_1 9))))
            (set! _result _weld))
            (if (equal? "Physics2::AddRopeJoint" _type)
            (begin
            (set! _rope (RopeJointDef.jnew_0))
            (JR.send (JR.get-field f_localAnchorA _rope) jm_set_1 _localA)
            (JR.send (JR.get-field f_localAnchorB _rope) jm_set_1 _localB)
            (JR.set-field! f_maxLength _rope (if (> (JR.send _data jm_n_1 7) 0.0) (JR.f32 (JR.fdiv (JR.f32 (JR.send _data jm_n_1 7)) _scale)) (JR.f32 (JR.valueCall (JR.send _second jm_sub_1 _first) 'jm_length_0))))
            (set! _result _rope))
            (if (equal? "Physics2::AddFrictionJoint" _type)
            (begin
            (set! _friction (FrictionJointDef.jnew_0))
            (JR.send (JR.get-field f_localAnchorA _friction) jm_set_1 _localA)
            (JR.send (JR.get-field f_localAnchorB _friction) jm_set_1 _localB)
            (JR.set-field! f_maxForce _friction (JR.f32 (max 0 (JR.send _data jm_n_1 7))))
            (JR.set-field! f_maxTorque _friction (JR.f32 (max 0 (JR.send _data jm_n_1 8))))
            (set! _result _friction))
            (begin
            (raise (JR.newException "IllegalArgumentException" _type)))))))))))
        (JR.set-field! f_bodyA _result _a)
        (JR.set-field! f_bodyB _result _b)
        (JR.set-field! f_collideConnected _result (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 (JR.i32 (- (JR.send _data jm_parameterCount_0) 2)))))
        (jreturn _result))))



