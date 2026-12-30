#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Double.rkt"
  "../../../../java/lang/Boolean.rkt")
(lazy-require ["./GDInstruction.rkt" (GDInstruction.jnew_6 GDInstruction.jm_link_2)])
(lazy-require ["./GDPhysicsJoints.rkt" (GDPhysicsJoints.jm_enabled_1)])
(provide (all-defined-out))

; Converts the JointConnector extension's marker sprites into Physics2 constraints. 
(define GDJointConnector%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDJointConnector")
    (field [f_joint 0])
    (field [f_distance 0.0])
    (field [f_frequency 0.0])
    (field [f_damping 0.0])
    (field [f_breakingForce 0.0])
    (field [f_motor #f])
    (field [f_speed 0.0])
    (field [f_torque 0.0])
    (field [f_limits #f])
    (field [f_lower 0.0])
    (field [f_upper 0.0])
    (define/public (jm_configure_10 _distance _frequency _damping _breakingForce _motor _speed _torque _limits _lower _upper)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_distance this _distance)
        (JR.set-field! f_frequency this _frequency)
        (JR.set-field! f_damping this _damping)
        (JR.set-field! f_breakingForce this _breakingForce)
        (JR.set-field! f_motor this _motor)
        (JR.set-field! f_speed this _speed)
        (JR.set-field! f_torque this _torque)
        (JR.set-field! f_limits this _limits)
        (JR.set-field! f_lower this _lower)
        (JR.set-field! f_upper this _upper))))
    (define/public (jm_create_6 _data _operation _marker _first _second _commonAnchor)
    (let ([_a JR.null][_b JR.null][_x1 JR.null][_y1 JR.null][_x2 JR.null][_y2 JR.null][_angle JR.null][_args JR.null][_type JR.null][_action JR.null])
      (let/ec jreturn
        (set! _a (if _commonAnchor (JR.get-field f_gdObject _marker) (JR.get-field f_gdObject _first)))
        (set! _b (if _commonAnchor (JR.get-field f_gdObject _marker) (JR.get-field f_gdObject _second)))
        (set! _x1 (JR.str (JR.send _a jm_CenterX_0)))
        (set! _y1 (JR.str (JR.send _a jm_CenterY_0)))
        (set! _x2 (JR.str (JR.send _b jm_CenterX_0)))
        (set! _y2 (JR.str (JR.send _b jm_CenterY_0)))
        (set! _angle (JR.str (JR.i32 (- (JR.send (JR.get-field f_gdObject _second) jm_Angle_0) (JR.send (JR.get-field f_gdObject _first) jm_Angle_0)))))
        (set! _args JR.null)
        (set! _type JR.null)
        (let ([jswitch _operation]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (set! _type "Physics2::AddRevoluteJointBetweenTwoBodies")
                (set! _args (vector "" "" _x1 _y1 "" _x2 _y2 (JR.boolean (JR.get-field f_limits this)) _angle (GDJointConnector.jm_number_1 (JR.get-field f_lower this)) (GDJointConnector.jm_number_1 (JR.get-field f_upper this)) (JR.boolean (JR.get-field f_motor this)) (GDJointConnector.jm_number_1 (JR.get-field f_speed this)) (GDJointConnector.jm_number_1 (JR.get-field f_torque this)) "no" ""))
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
                (set! _type "Physics2::AddWeldJoint")
                (set! _args (vector "" "" _x1 _y1 "" _x2 _y2 _angle (GDJointConnector.jm_number_1 (GDJointConnector.jstatic_WELD_FREQUENCY)) (GDJointConnector.jm_number_1 (GDJointConnector.jstatic_WELD_DAMPING)) "no" ""))
                (jbreak (void)) (jcase3))]
        [jcase3 (lambda () (void)
                (set! _type "Physics2::AddDistanceJoint")
                (set! _args (vector "" "" _x1 _y1 "" _x2 _y2 (GDJointConnector.jm_number_1 (JR.get-field f_distance this)) (GDJointConnector.jm_number_1 (JR.get-field f_frequency this)) (GDJointConnector.jm_number_1 (JR.get-field f_damping this)) "no" ""))
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (set! _type "Physics2::AddRopeJoint")
                (set! _args (vector "" "" _x1 _y1 "" _x2 _y2 (GDJointConnector.jm_number_1 (JR.get-field f_distance this)) "no" ""))
                (jbreak (void)) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn 0))]) (cond
        [(or (equal? jswitch "CreateRevoluteJoints")) (jcase1)]
        [(or (equal? jswitch "CreateWeldJoints")) (jcase2)]
        [(or (equal? jswitch "CreateDistanceJoints")) (jcase3)]
        [(or (equal? jswitch "CreateRopeJoints")) (jcase4)] [else (jcase5)]))))
        (set! _action (GDInstruction.jnew_6 (JR.get-field f_scene _data) (JR.get-field f_game _data) (JR.newArray JR.null 0) _type #f _args))
        (jreturn (JR.send (JR.send (JR.get-field f_state _data) jm_physics_0) jm_connect_4 _type _first _second _action)))))
    (define/public (jm_connect_4 _data _operation _marker _bodies)
    (let ([_common JR.null][_first JR.null][_candidate JR.null])
      (let/ec jreturn
        (when (or (not (= (JR.get-field f_joint this) 0)) (JR.send _marker jm_isDestroyed_0))
            (begin
            (jreturn (void))))
        (set! _common (or (equal? _operation "CreateWeldJoints") (equal? _operation "CreateRevoluteJoints")))
        (set! _first _marker)
        (let/ec jbreak (JR.forEach _bodies (lambda (_candidate)
                (let/ec jcontinue
            (when (or (or (eq? _candidate _first) (eq? _candidate _marker)) (JR.send _candidate jm_isDestroyed_0))
                (begin
                (jcontinue (void))))
            (when (not (if _common (GDJointConnector.jm_contains_2 (JR.get-field f_gdObject _candidate) (JR.get-field f_gdObject _marker)) (GDJointConnector.jm_contains_2 (JR.get-field f_gdObject _marker) (JR.get-field f_gdObject _candidate))))
                (begin
                (jcontinue (void))))
            (if (eq? _first _marker)
                (begin
                (set! _first _candidate)
                (GDInstruction.jm_link_2 _first _marker))
                (begin
                (JR.set-field! f_joint this (JR.send this jm_create_6 _data _operation _marker _first _candidate _common))
                (when (not (= (JR.get-field f_joint this) 0))
                    (begin
                    (GDInstruction.jm_link_2 _candidate _marker)
                    (JR.send (JR.get-field f_variables _data) jm_set_3 (JR.get-field f_gdObject _marker) (GDJointConnector.jstatic_ID) (JR.get-field f_joint this))))
                (jbreak (void)))))))))))
    (define/public (jm_update_2 _data _operation)
    (let ()
      (let/ec jreturn
        (let ([jswitch _operation]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (JR.set-field! f_breakingForce this (JR.send _data jm_n_1 2))
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
            (void) (jcase3))]
        [jcase3 (lambda () (void)
                (JR.set-field! f_motor this (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 2)))
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (JR.set-field! f_torque this (JR.send _data jm_n_1 2))
                (jbreak (void)) (jcase5))]
        [jcase5 (lambda () (void)
                (JR.set-field! f_speed this (JR.send _data jm_n_1 2))
                (jbreak (void)) (jcase6))]
        [jcase6 (lambda () (void)
                (JR.set-field! f_limits this (GDPhysicsJoints.jm_enabled_1 (JR.send _data jm_p_1 2)))
                (jbreak (void)) (jcase7))]
        [jcase7 (lambda () (void)
                (JR.set-field! f_upper this (JR.send _data jm_n_1 2))
                (jbreak (void)) (jcase8))]
        [jcase8 (lambda () (void)
                (JR.set-field! f_lower this (JR.send _data jm_n_1 2))
                (jbreak (void)) (jcase9))]
        [jcase9 (lambda () (void)
                (JR.set-field! f_frequency this (JR.send _data jm_n_1 2))
                (jbreak (void)) (jcase10))]
        [jcase10 (lambda () (void)
                (JR.set-field! f_damping this (JR.send _data jm_n_1 2))
                (jbreak (void)) (jcase11))]
        [jcase11 (lambda () (void)
                (JR.set-field! f_distance this (JR.send _data jm_n_1 2))
                (jbreak (void)) (jcase12))]
        [jcase12 (lambda () (void)
                (when (and (> (JR.get-field f_joint this) 0) (>= (JR.send (JR.send (JR.get-field f_state _data) jm_physics_0) jm_reactionForce_1 (JR.get-field f_joint this)) (JR.get-field f_breakingForce this)))
                    (begin
                    (JR.send (JR.send (JR.get-field f_state _data) jm_physics_0) jm_remove_1 (JR.get-field f_joint this))
                    (JR.set-field! f_joint this (JR.i32 (- 1)))))
                (jbreak (void)) (jcase13))]
        [jcase13 (lambda () (void)
                (jreturn #f))]) (cond
        [(or (equal? jswitch "SetBreakingForce")) (jcase1)]
        [(or (equal? jswitch "SetEnableMotor")) (jcase2)]
        [(or (equal? jswitch "SetMotorEnabled")) (jcase3)]
        [(or (equal? jswitch "SetMotorStrength")) (jcase4)]
        [(or (equal? jswitch "SetMotorSpeed")) (jcase5)]
        [(or (equal? jswitch "SetEnableAngleLimits")) (jcase6)]
        [(or (equal? jswitch "SetClockwiseAngleLimit")) (jcase7)]
        [(or (equal? jswitch "SetCounterClockwiseAngleLimit")) (jcase8)]
        [(or (equal? jswitch "SetFrequency")) (jcase9)]
        [(or (equal? jswitch "SetDampingRatio")) (jcase10)]
        [(or (equal? jswitch "SetMaxDistance")) (jcase11)]
        [(or (equal? jswitch "BreakJointIfNeeded")) (jcase12)] [else (jcase13)]))))
        (jreturn #t))))))
(define (GDJointConnector.jclassValue) GDJointConnector%)
(JR.registerType "GDJointConnector" GDJointConnector%)

(define GDJointConnector.jcell_ID 'jnone)
(define (GDJointConnector.jstatic_ID)
  (when (eq? GDJointConnector.jcell_ID 'jnone) (set! GDJointConnector.jcell_ID "JointID"))
  GDJointConnector.jcell_ID)
(define (GDJointConnector.jsetstatic_ID value) (set! GDJointConnector.jcell_ID value))

(define GDJointConnector.jcell_WELD_FREQUENCY 'jnone)
(define (GDJointConnector.jstatic_WELD_FREQUENCY)
  (when (eq? GDJointConnector.jcell_WELD_FREQUENCY 'jnone) (set! GDJointConnector.jcell_WELD_FREQUENCY 30.0))
  GDJointConnector.jcell_WELD_FREQUENCY)
(define (GDJointConnector.jsetstatic_WELD_FREQUENCY value) (set! GDJointConnector.jcell_WELD_FREQUENCY value))

(define GDJointConnector.jcell_WELD_DAMPING 'jnone)
(define (GDJointConnector.jstatic_WELD_DAMPING)
  (when (eq? GDJointConnector.jcell_WELD_DAMPING 'jnone) (set! GDJointConnector.jcell_WELD_DAMPING 1.0))
  GDJointConnector.jcell_WELD_DAMPING)
(define (GDJointConnector.jsetstatic_WELD_DAMPING value) (set! GDJointConnector.jcell_WELD_DAMPING value))

(define (GDJointConnector.jinit_0 this)
    
    
    
    
    
    
    
    
    
    
    
  (void))
(define (GDJointConnector.jnew_0)
  (define this (new GDJointConnector% [jclass "GDJointConnector"]))
  (GDJointConnector.jinit_0 this)
  this)

(define (GDJointConnector.jm_contains_2 _area _point)
    (let ([_angle JR.null][_cos JR.null][_sin JR.null][_dx JR.null][_dy JR.null])
      (let/ec jreturn
        (set! _angle (toRadians (JR.send _area jm_Angle_0)))
        (set! _cos (cos _angle))
        (set! _sin (sin _angle))
        (set! _dx (JR.toDouble (JR.i32 (- (JR.send _point jm_CenterX_0) (JR.send _area jm_CenterX_0)))))
        (set! _dy (JR.toDouble (JR.i32 (- (JR.send _point jm_CenterY_0) (JR.send _area jm_CenterY_0)))))
        (jreturn (and (<= (abs (+ (* _dx _cos) (* _dy _sin))) (* (JR.toDouble (JR.get-field f_width _area)) 0.5)) (<= (abs (- (* _dy _cos) (* _dx _sin))) (* (JR.toDouble (JR.get-field f_height _area)) 0.5)))))))

(define (GDJointConnector.jm_number_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (JR.float _value)))))

(define (GDJointConnector.jm_execute_4 _data _type _picked _index)
    (let ([_operation JR.null][_bodies JR.null][_marker JR.null])
      (let/ec jreturn
        (set! _operation (JR.substring _type (JR.i32 (+ (JR.lastIndexOf _type "::") 2))))
        (when (JR.startsWith _operation "Create")
            (begin
            (set! _bodies (ArrayList.jnew_0))
            (JR.send _data jm_collect_2 (JR.send _data jm_p_1 1) _bodies)
            (JR.send _data jm_collect_2 (JR.send _data jm_p_1 3) (JR.get-field f_selection _data))
            (let/ec jbreak (JR.forEach (JR.get-field f_selection _data) (lambda (_marker)
                    (let/ec jcontinue
                (JR.send (JR.send (JR.get-field f_state _data) jm_jointConnector_1 _marker) jm_connect_4 _data _operation _marker _bodies)))))
            (jreturn #t)))
        (JR.send _data jm_collect_2 (JR.send _data jm_p_1 0) (JR.get-field f_selection _data))
        (when (>= _index 0)
            (begin
            (jreturn (and (< _index (JR.send (JR.get-field f_selection _data) jm_size_0)) (JR.send (JR.send (JR.get-field f_state _data) jm_jointConnector_1 (JR.send (JR.get-field f_selection _data) jm_get_1 _index)) jm_update_2 _data _operation)))))
        (let/ec jbreak (JR.forEach _picked (lambda (_marker)
                (let/ec jcontinue
            (when (and (not (JR.null? _marker)) (JR.send (JR.get-field f_selection _data) jm_contains_1 _marker))
                (begin
                (jreturn (JR.send (JR.send (JR.get-field f_state _data) jm_jointConnector_1 _marker) jm_update_2 _data _operation))))))))
        (let/ec jbreak (JR.forEach (JR.get-field f_selection _data) (lambda (_marker)
                (let/ec jcontinue
            (when (not (JR.send (JR.send (JR.get-field f_state _data) jm_jointConnector_1 _marker) jm_update_2 _data _operation))
                (begin
                (jreturn #f)))))))
        (jreturn #t))))



