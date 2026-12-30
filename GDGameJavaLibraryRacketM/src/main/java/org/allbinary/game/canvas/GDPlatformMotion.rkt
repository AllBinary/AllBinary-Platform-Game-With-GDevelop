#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/IdentityHashMap.rkt"
  "../../../../java/util/WeakHashMap.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/GDMutableGrid.rkt" (GDMutableGrid.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/layer/GDMarchingField.rkt" (GDMarchingField.jstatic_EMPTY)])
(lazy-require ["./GDPlatformerTrajectory.rkt" (GDPlatformerTrajectory.jm_speedForHeight_4 GDPlatformerTrajectory.jm_peakTime_4 GDPlatformerTrajectory.jm_crossingTime_6 GDPlatformerTrajectory.jm_jumpY_5)])
(provide (all-defined-out))

; Rectangular GDevelop platforms and per-instance motion in scene coordinates. 
(define GDPlatformMotion%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPlatformMotion")
    (field [f_bodies JR.null])
    (field [f_bounds JR.null])
    (field [f_surfaces JR.null])
    (field [f_ladders JR.null])
    (define/public (jm_body_1 _layer)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_bodies this) jm_put_2 _layer (GDPlatformMotion_Body.jnew_0))))
        (jreturn (JR.send (JR.get-field f_bodies this) jm_get_1 _layer)))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_surfaces this) jm_clear_0)
        (JR.send (JR.get-field f_ladders this) jm_clear_0)
        (JR.send (JR.get-field f_bodies this) jm_clear_0)
        (JR.send (JR.get-field f_bounds this) jm_clear_0))))
    (define/public (jm_beginFrame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_surfaces this) jm_clear_0)
        (JR.send (JR.get-field f_ladders this) jm_clear_0))))
    (define/public (jm_addLadders_1 _platforms)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_ladders this) jm_add_1 _platforms))))
    (define/public (jm_addLadders_2 _platforms _rectangles)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addLadders_1 _platforms)
        (JR.send (JR.get-field f_bounds this) jm_put_2 _platforms _rectangles))))
    (define/public (jm_addJumpThroughTiles_2 _platforms _rectangles)
    (let ([_i JR.null])
      (let/ec jreturn
        (JR.send this jm_addSurfaces_2 _platforms _rectangles)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _platforms jm_size_0))
                (let/ec jcontinue
            (JR.send this jm_jumpThrough_2 (JR.send _platforms jm_get_1 _i) #t))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_onLadder_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_climbing (JR.send this jm_body_1 _layer))))))
    (define/public (jm_nearLadder_1 _layer)
    (let ([_mid JR.null][_ladder JR.null][_rectangles JR.null][_left JR.null][_top JR.null][_r JR.null][_i JR.null][_list JR.null])
      (let/ec jreturn
        (set! _mid (JR.i32 (+ (JR.send _layer jm_getXP_0) (JR.idiv (JR.get-field f_width (JR.get-field f_gdObject _layer)) 2))))
        (let/ec jbreak (JR.forEach (JR.get-field f_ladders this) (lambda (_list)
                (let/ec jcontinue
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send _list jm_size_0))
                    (let/ec jcontinue
                (set! _ladder (JR.send _list jm_get_1 _i))
                (when (JR.send _ladder jm_isDestroyed_0)
                    (begin
                    (jcontinue (void))))
                (when (JR.send (JR.get-field f_bounds this) jm_containsKey_1 _list)
                    (begin
                    (set! _rectangles (JR.send (JR.get-field f_bounds this) jm_get_1 _list))
                    (begin
                        (set! _r 0)
                        (let/ec jbreak (let jloop () (when (< _r (JR.length _rectangles))
                            (let/ec jcontinue
                        (set! _left (JR.i32 (+ (JR.send _ladder jm_getXP_0) (vector-ref _rectangles _r))))
                        (set! _top (JR.i32 (+ (JR.send _ladder jm_getYP_0) (vector-ref _rectangles (JR.i32 (+ _r 1))))))
                        (when (and (and (and (>= _mid _left) (< _mid (JR.i32 (+ _left (vector-ref _rectangles (JR.i32 (+ _r 2))))))) (> (JR.send _layer jm_getY2_0) _top)) (< (JR.send _layer jm_getYP_0) (JR.i32 (+ _top (vector-ref _rectangles (JR.i32 (+ _r 3)))))))
                            (begin
                            (jreturn #t))))
                            (set! _r (JR.i32 (+ _r 4))) (jloop)))))
                    (jcontinue (void))))
                (when (and (and (and (>= _mid (JR.send _ladder jm_getXP_0)) (< _mid (JR.send _ladder jm_getX2_0))) (> (JR.send _layer jm_getY2_0) (JR.send _ladder jm_getYP_0))) (< (JR.send _layer jm_getYP_0) (JR.send _ladder jm_getY2_0)))
                    (begin
                    (jreturn #t))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))))
        (jreturn #f))))
    (define/public (jm_addSurfaces_1 _platforms)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_surfaces this) jm_add_1 _platforms))))
    (define/public (jm_contains_3 _target _x _y)
    (let ([_rectangles JR.null][_left JR.null][_top JR.null][_r JR.null][_list JR.null])
      (let/ec jreturn
        (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_bounds this) jm_keySet_0) (lambda (_list)
                (let/ec jcontinue
            (when (not (JR.send _list jm_contains_1 _target))
                (begin
                (jcontinue (void))))
            (set! _rectangles (JR.send (JR.get-field f_bounds this) jm_get_1 _list))
            (begin
                (set! _r 0)
                (let/ec jbreak (let jloop () (when (< _r (JR.length _rectangles))
                    (let/ec jcontinue
                (set! _left (JR.i32 (+ (JR.send _target jm_getXP_0) (vector-ref _rectangles _r))))
                (set! _top (JR.i32 (+ (JR.send _target jm_getYP_0) (vector-ref _rectangles (JR.i32 (+ _r 1))))))
                (when (and (and (and (>= _x _left) (< _x (JR.i32 (+ _left (vector-ref _rectangles (JR.i32 (+ _r 2))))))) (>= _y _top)) (< _y (JR.i32 (+ _top (vector-ref _rectangles (JR.i32 (+ _r 3)))))))
                    (begin
                    (jreturn #t))))
                    (set! _r (JR.i32 (+ _r 4))) (jloop)))))
            (jreturn #f)))))
        (jreturn (and (and (and (>= _x (JR.send _target jm_getXP_0)) (< _x (JR.send _target jm_getX2_0))) (>= _y (JR.send _target jm_getYP_0))) (< _y (JR.send _target jm_getY2_0)))))))
    (define/public (jm_addSurfaces_2 _platforms _rectangles)
    (let ()
      (let/ec jreturn
        (JR.send this jm_addSurfaces_1 _platforms)
        (JR.send (JR.get-field f_bounds this) jm_put_2 _platforms _rectangles))))
    (define/public (jm_falling_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (> (JR.get-field f_vy (JR.send this jm_body_1 _layer)) 0)))))
    (define/public (jm_grounded_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_grounded (JR.send this jm_body_1 _layer))))))
    (define/public (jm_markFootOrigin_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_footOrigin (JR.send this jm_body_1 _layer) #t))))
    (define/public (jm_canJump_1 _layer)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (jreturn (and (not (JR.get-field f_paused _body)) (or (JR.get-field f_canJump _body) (> (JR.get-field f_remainingMillis _body) 0)))))))
    (define/public (jm_allowJump_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_canJump (JR.send this jm_body_1 _layer) #t))))
    (define/public (jm_jumpSpeed_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_jumpSpeed (JR.send this jm_body_1 _layer))))))
    (define/public (jm_configureEvaluator_6 _characters _gravity _maxFall _maxSpeed _sustain _height)
    (let ([_layer JR.null][_body JR.null][_index JR.null])
      (let/ec jreturn
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (JR.send _characters jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _characters jm_get_1 _index))
            (set! _body (JR.send this jm_body_1 _layer))
            (when (JR.get-field f_evaluator _body)
                (begin
                (jcontinue (void))))
            (JR.set-field! f_evaluator _body #t)
            (JR.set-field! f_gravity _body _gravity)
            (JR.set-field! f_maxFall _body _maxFall)
            (JR.set-field! f_maxSpeed _body _maxSpeed)
            (JR.send this jm_setJumpSustain_2 _layer _sustain)
            (JR.send this jm_jumpHeight_2 _layer _height))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_gravity_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_gravity (JR.send this jm_body_1 _layer))))))
    (define/public (jm_maxFall_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxFall (JR.send this jm_body_1 _layer))))))
    (define/public (jm_sustain_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sustainDuration (JR.send this jm_body_1 _layer))))))
    (define/public (jm_gravity_2 _layer _value)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (JR.set-field! f_gravity _body (max 0 _value))
        (JR.set-field! f_customGravity _body #t))))
    (define/public (jm_maxFall_2 _layer _value)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (JR.set-field! f_maxFall _body (max 0 _value))
        (JR.set-field! f_customMaxFall _body #t))))
    (define/public (jm_sustain_2 _layer _value)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (JR.set-field! f_sustainDuration _body (max 0 _value))
        (JR.set-field! f_customSustain _body #t))))
    (define/public (jm_jumpHeight_2 _layer _height)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (JR.send this jm_jumpSpeed_2 _layer (GDPlatformerTrajectory.jm_speedForHeight_4 _height (JR.get-field f_sustainDuration _body) (JR.get-field f_gravity _body) (JR.get-field f_maxFall _body))))))
    (define/public (jm_drawJump_2 _layer _painter)
    (let ([_body JR.null][_frequency JR.null][_samples JR.null][_x JR.null][_held JR.null][_released JR.null][_speed JR.null][_time JR.null][_index JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (set! _frequency 30)
        (set! _samples (JR.i32 (* 3 _frequency)))
        (set! _x (JR.newTypedArray #\I 0 _samples))
        (set! _held (JR.newTypedArray #\I 0 _samples))
        (set! _released (JR.newTypedArray #\I 0 _samples))
        (set! _speed (JR.send this jm_maximumSpeed_1 _layer))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _samples)
                (let/ec jcontinue
            (set! _time (JR.fdiv (JR.toDouble _index) (JR.toDouble _frequency)))
            (vector-set! _x _index (JR.castIntegral 'INT (JR.round JR.d2l (* _speed _time))))
            (vector-set! _held _index (JR.castIntegral 'INT (JR.round JR.d2l (GDPlatformerTrajectory.jm_jumpY_5 _time (JR.get-field f_sustainDuration _body) (JR.get-field f_jumpSpeed _body) (JR.get-field f_gravity _body) (JR.get-field f_maxFall _body)))))
            (vector-set! _released _index (JR.castIntegral 'INT (JR.round JR.d2l (GDPlatformerTrajectory.jm_jumpY_5 _time 0 (JR.get-field f_jumpSpeed _body) (JR.get-field f_gravity _body) (JR.get-field f_maxFall _body))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _painter jm_drawBand_3 _x _held _released))))
    (define/public (jm_evaluateJump_4 _layer _property _value _sustain)
    (let ([_body JR.null][_speed JR.null][_peak JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (set! _speed (JR.get-field f_jumpSpeed _body))
        (when (equal? _property "JumpY")
            (begin
            (jreturn (GDPlatformerTrajectory.jm_jumpY_5 _value _sustain _speed (JR.get-field f_gravity _body) (JR.get-field f_maxFall _body)))))
        (when (or (equal? _property "JumpPeakTime") (equal? _property "JumpPeakY"))
            (begin
            (set! _peak (GDPlatformerTrajectory.jm_peakTime_4 _sustain _speed (JR.get-field f_gravity _body) (JR.get-field f_maxFall _body)))
            (jreturn (if (equal? _property "JumpPeakTime") _peak (GDPlatformerTrajectory.jm_jumpY_5 _peak _sustain _speed (JR.get-field f_gravity _body) (JR.get-field f_maxFall _body))))))
        (jreturn (GDPlatformerTrajectory.jm_crossingTime_6 _value (equal? _property "JumpDownTime") _sustain _speed (JR.get-field f_gravity _body) (JR.get-field f_maxFall _body))))))
    (define/public (jm_jumpSpeed_2 _layer _value)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (JR.set-field! f_jumpSpeed _body (max 0 _value))
        (JR.set-field! f_customJumpSpeed _body #t))))
    (define/public (jm_coyoteTime_2 _layer _seconds)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (when (JR.get-field f_initialStep _body)
            (begin
            (JR.set-field! f_canJump _body #f)))
        (JR.set-field! f_graceMillis _body (max 0 (JR.round JR.d2l (* _seconds 1000.0)))))))
    (define/public (jm_canCoyoteJump_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (> (JR.get-field f_remainingMillis (JR.send this jm_body_1 _layer)) 0)))))
    (define/public (jm_jumping_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (and (not (JR.send this jm_onLadder_1 _layer)) (< (JR.get-field f_vy (JR.send this jm_body_1 _layer)) 0))))))
    (define/public (jm_hasBodies_0)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.send (JR.get-field f_bodies this) jm_isEmpty_0))))))
    (define/public (jm_usesLayerBounds_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer) (> (JR.get-field f_maxSpeed (JR.send this jm_body_1 _layer)) 0))))))
    (define/public (jm_horizontalSpeed_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_vx (JR.send this jm_body_1 _layer))))))
    (define/public (jm_moving_1 _layer)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (jreturn (or (or (not (= (JR.get-field f_vx _body) 0)) (not (= (JR.get-field f_vy _body) 0))) (not (= (JR.get-field f_move _body) 0)))))))
    (define/public (jm_movingEvenALittle_1 _layer)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (jreturn (or (not (= (JR.get-field f_vx _body) 0)) (not (= (JR.get-field f_vy _body) 0)))))))
    (define/public (jm_setMaximumSpeed_2 _layer _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_speedLimit (JR.send this jm_body_1 _layer) (max 0 _value)))))
    (define/public (jm_maximumSpeed_1 _layer)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (jreturn (if (>= (JR.get-field f_speedLimit _body) 0) (JR.get-field f_speedLimit _body) (JR.get-field f_maxSpeed _body))))))
    (define/public (jm_ignoreControls_2 _layer _ignore)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ignoreControls (JR.send this jm_body_1 _layer) _ignore))))
    (define/public (jm_jumpThrough_2 _layer _jumpThrough)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_jumpThrough (JR.send this jm_body_1 _layer) _jumpThrough))))
    (define/public (jm_active_2 _layer _active)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_paused (JR.send this jm_body_1 _layer) (not _active)))))
    (define/public (jm_configureDive_4 _layer _speed _gravity _limit)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (JR.set-field! f_diveSpeed _body _speed)
        (JR.set-field! f_diveGravity _body _gravity)
        (JR.set-field! f_diveLimit _body _limit))))
    (define/public (jm_configureDash_7 _layer _initial _acceleration _maximum _gravity _minimumTime _maximumTime)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (JR.set-field! f_dashInitial _body _initial)
        (JR.set-field! f_dashAcceleration _body _acceleration)
        (JR.set-field! f_dashMax _body _maximum)
        (JR.set-field! f_dashGravity _body _gravity)
        (JR.set-field! f_minDuration _body _minimumTime)
        (JR.set-field! f_maxDuration _body _maximumTime))))
    (define/public (jm_dash_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_dashHeld (JR.send this jm_body_1 _layer) #t))))
    (define/public (jm_dive_1 _layer)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (when (and (and (and (not (JR.get-field f_paused _body)) (not (JR.get-field f_grounded _body))) (not (JR.get-field f_diving _body))) (not (= (JR.get-field f_vy _body) 0)))
            (begin
            (JR.set-field! f_requestDive _body #t))))))
    (define/public (jm_setJumpSustain_2 _layer _seconds)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (when (not (JR.get-field f_customSustain _body))
            (begin
            (JR.set-field! f_sustainDuration _body (max 0 _seconds)))))))
    (define/public (jm_mapControls_6 _layer _up _left _down _right _jump)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_controls (JR.send this jm_body_1 _layer) (vector _up _left _down _right _jump)))))
    (define/public (jm_remappedControls_3 _layer _state _defaults)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (when (= (JR.length (JR.get-field f_controls _body)) 0)
            (begin
            (when _defaults
                (begin
                (JR.send this jm_defaultControls_2 _layer _state)))
            (jreturn (void))))
        (when (or (JR.get-field f_ignoreControls _body) (JR.get-field f_paused _body))
            (begin
            (jreturn (void))))
        (when (JR.send _state jm_held_1 (vector-ref (JR.get-field f_controls _body) 0))
            (begin
            (JR.send this jm_control_2 _layer "Up")))
        (when (JR.send _state jm_held_1 (vector-ref (JR.get-field f_controls _body) 1))
            (begin
            (JR.send this jm_control_2 _layer "Left")))
        (when (JR.send _state jm_held_1 (vector-ref (JR.get-field f_controls _body) 2))
            (begin
            (JR.send this jm_control_2 _layer "Down")))
        (when (JR.send _state jm_held_1 (vector-ref (JR.get-field f_controls _body) 3))
            (begin
            (JR.send this jm_control_2 _layer "Right")))
        (JR.set-field! f_jumpHeld _body (JR.send _state jm_held_1 (vector-ref (JR.get-field f_controls _body) 4)))
        (when (JR.send _state jm_justPressed_1 (vector-ref (JR.get-field f_controls _body) 4))
            (begin
            (JR.send this jm_control_2 _layer "Jump"))))))
    (define/public (jm_defaultControls_2 _layer _state)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (when (or (JR.get-field f_ignoreControls _body) (JR.get-field f_paused _body))
            (begin
            (jreturn (void))))
        (when (not (JR.send (JR.get-field f_ladders this) jm_isEmpty_0))
            (begin
            (when (JR.send _state jm_held_1 "Up")
                (begin
                (JR.send this jm_control_2 _layer "Up")))
            (when (JR.send _state jm_held_1 "Down")
                (begin
                (JR.send this jm_control_2 _layer "Down")))))
        (when (JR.send _state jm_held_1 "Left")
            (begin
            (JR.send this jm_control_2 _layer "Left")))
        (when (JR.send _state jm_held_1 "Right")
            (begin
            (JR.send this jm_control_2 _layer "Right")))
        (JR.set-field! f_jumpHeld _body (or (or (JR.send _state jm_held_1 "Space") (JR.send _state jm_held_1 "Up")) (JR.send _state jm_held_1 "LShift")))
        (when (or (or (JR.send _state jm_justPressed_1 "Space") (JR.send _state jm_justPressed_1 "Up")) (JR.send _state jm_justPressed_1 "LShift"))
            (begin
            (JR.send this jm_control_2 _layer "Jump"))))))
    (define/public (jm_touchControls_5 _layer _state _mapper _sticks _buttons)
    (let ([_body JR.null][_stick JR.null][_direction JR.null][_angle JR.null][_i JR.null][_pressed JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (when (or (JR.get-field f_paused _body) (not (JR.send _state jm_enabled_2 _layer _mapper)))
            (begin
            (JR.set-field! f_touchJumpHeld _body #f)
            (jreturn (void))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _sticks jm_size_0))
                (let/ec jcontinue
            (set! _stick (JR.send _sticks jm_get_1 _i))
            (when (<= (JR.send _state jm_joystick_2 _stick #f) 0.2)
                (begin
                (jcontinue (void))))
            (set! _direction (JR.send _state jm_joystick_2 _stick #t))
            (set! _angle (abs _direction))
            (when (< _angle 67.5)
                (begin
                (JR.send this jm_control_2 _layer "Right")))
            (when (> _angle 112.5)
                (begin
                (JR.send this jm_control_2 _layer "Left")))
            (when (and (and (not (JR.send (JR.get-field f_ladders this) jm_isEmpty_0)) (> _angle 22.5)) (< _angle 157.5))
                (begin
                (JR.send this jm_control_2 _layer (if (< _direction 0.0) "Up" "Down"))))
            (jbreak (void)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (set! _pressed (JR.send _state jm_pressingAny_1 _buttons))
        (when (and _pressed (not (JR.get-field f_touchJumpHeld _body)))
            (begin
            (JR.send this jm_control_2 _layer "Jump")))
        (JR.set-field! f_touchJumpHeld _body _pressed)
        (JR.update! (JR.get-field f_jumpHeld _body) jold (JR.bor jold _pressed)))))
    (define/public (jm_control_2 _layer _command)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (when (JR.equalsIgnoreCase "Jump" _command)
            (begin
            (JR.set-field! f_jump _body #t)
            (JR.set-field! f_jumpHeld _body #t)))
        (when (JR.equalsIgnoreCase "Ladder" _command)
            (begin
            (JR.set-field! f_grabLadder _body #t)))
        (when (JR.equalsIgnoreCase "Up" _command)
            (begin
            (JR.set-field! f_climb _body (JR.i32 (- 1)))))
        (when (JR.equalsIgnoreCase "Down" _command)
            (begin
            (JR.set-field! f_climb _body 1)))
        (when (JR.equalsIgnoreCase "Right" _command)
            (begin
            (JR.update! (JR.get-field f_move _body) jold (JR.i32 (+ jold 1)))))
        (when (JR.equalsIgnoreCase "Left" _command)
            (begin
            (JR.update! (JR.get-field f_move _body) jold (JR.i32 (- jold 1))))))))
    (define/public (jm_step_8 _layer _elapsed _gravity _maxFall _jump _maxSpeed _acceleration _deceleration)
    (let ([_body JR.null][_limit JR.null][_seconds JR.null][_ladder JR.null][_takingOff JR.null][_sustained JR.null][_before JR.null][_after JR.null][_dx JR.null][_dy JR.null][_x JR.null][_y JR.null][_height JR.null][_wasGrounded JR.null][_fixed JR.null][_platform JR.null][_field JR.null][_grid JR.null][_rectangles JR.null][_whole JR.null][_left JR.null][_right JR.null][_top JR.null][_bottom JR.null][_footAtTop JR.null][_startsOnFloor JR.null][_r JR.null][_i JR.null][_platforms JR.null])
      (let/ec jreturn
        (when (or (<= _elapsed 0) (JR.send _layer jm_isDestroyed_0))
            (begin
            (jreturn (void))))
        (set! _body (JR.send this jm_body_1 _layer))
        (when (not (JR.get-field f_customJumpSpeed _body))
            (begin
            (JR.set-field! f_jumpSpeed _body _jump)))
        (when (not (JR.get-field f_customGravity _body))
            (begin
            (JR.set-field! f_gravity _body _gravity)))
        (when (not (JR.get-field f_customMaxFall _body))
            (begin
            (JR.set-field! f_maxFall _body _maxFall)))
        (when (JR.get-field f_paused _body)
            (begin
            (jreturn (void))))
        (JR.set-field! f_maxSpeed _body _maxSpeed)
        (set! _limit (JR.send this jm_maximumSpeed_1 _layer))
        (set! _seconds (/ (min _elapsed 100) 1000.0))
        (when (> (JR.get-field f_remainingMillis _body) 0)
            (begin
            (JR.set-field! f_remainingMillis _body (max 0 (JR.i64 (- (JR.get-field f_remainingMillis _body) _elapsed))))))
        (set! _ladder (and (and (not (JR.send (JR.get-field f_ladders this) jm_isEmpty_0)) (or (or (JR.get-field f_climbing _body) (JR.get-field f_grabLadder _body)) (not (= (JR.get-field f_climb _body) 0)))) (JR.send this jm_nearLadder_1 _layer)))
        (JR.set-field! f_climbing _body (and _ladder (or (not (JR.get-field f_jump _body)) (not (= (JR.get-field f_climb _body) 0)))))
        (JR.set-field! f_grabLadder _body #f)
        (when (JR.get-field f_climbing _body)
            (begin
            (JR.set-field! f_jump _body #f)
            (JR.set-field! f_canJump _body #t)
            (JR.set-field! f_sustainLeft _body 0.0)))
        (set! _takingOff (and (or (JR.get-field f_canJump _body) (> (JR.get-field f_remainingMillis _body) 0)) (JR.get-field f_jump _body)))
        (when _takingOff
            (begin
            (JR.set-field! f_remainingMillis _body 0)
            (JR.set-field! f_vy _body (- (JR.get-field f_jumpSpeed _body)))
            (when (JR.get-field f_evaluator _body)
                (begin
                (JR.set-field! f_flightTime _body 0.0)
                (JR.set-field! f_flightSpeed _body (JR.get-field f_jumpSpeed _body))
                (JR.set-field! f_flightSustain _body (JR.get-field f_sustainDuration _body))))
            (JR.set-field! f_sustainLeft _body (JR.get-field f_sustainDuration _body))
            (JR.set-field! f_canJump _body #f)))
        (JR.set-field! f_jump _body #f)
        (when (and (not (JR.get-field f_dashing _body)) (not (= (JR.get-field f_move _body) 0)))
            (begin
            (JR.set-field! f_facing _body (if (< (JR.get-field f_move _body) 0) (JR.i32 (- 1)) 1))))
        (when (and (and (JR.get-field f_dashHeld _body) (JR.get-field f_dashReady _body)) (> (JR.get-field f_maxDuration _body) 0))
            (begin
            (JR.set-field! f_dashReady _body #f)
            (JR.set-field! f_dashing _body #t)
            (JR.set-field! f_dashTime _body 0.0)
            (JR.set-field! f_vx _body (* (JR.get-field f_facing _body) (JR.get-field f_dashInitial _body)))
            (JR.set-field! f_vy _body 0.0)
            (JR.set-field! f_remainderY _body 0.0)))
        (when (and (JR.get-field f_dashing _body) (or (or (JR.get-field f_requestDive _body) (>= (JR.get-field f_dashTime _body) (JR.get-field f_maxDuration _body))) (and (not (JR.get-field f_dashHeld _body)) (>= (JR.get-field f_dashTime _body) (JR.get-field f_minDuration _body)))))
            (begin
            (JR.set-field! f_dashing _body #f)))
        (when (and (and (not (JR.get-field f_dashHeld _body)) (JR.get-field f_grounded _body)) (not (JR.get-field f_dashing _body)))
            (begin
            (JR.set-field! f_dashReady _body #t)))
        (JR.set-field! f_dashHeld _body #f)
        (if (JR.get-field f_dashing _body)
            (begin
            (JR.update! (JR.get-field f_dashTime _body) jold (+ jold _seconds))
            (JR.set-field! f_vx _body (JR.i32 (* (JR.get-field f_facing _body) (min (JR.get-field f_dashMax _body) (JR.i32 (+ (abs (JR.get-field f_vx _body)) (* (JR.get-field f_dashAcceleration _body) _seconds))))))))
            (if (not (= (JR.get-field f_move _body) 0))
            (begin
            (JR.set-field! f_vx _body (max (- _limit) (min _limit (+ (JR.get-field f_vx _body) (* (* (signum (JR.get-field f_move _body)) _acceleration) _seconds))))))
            (begin
            (JR.set-field! f_vx _body (JR.i32 (* (signum (JR.get-field f_vx _body)) (max 0 (- (abs (JR.get-field f_vx _body)) (* _deceleration _seconds)))))))))
        (JR.set-field! f_move _body 0)
        (when (and (JR.get-field f_requestDive _body) (> (JR.get-field f_diveLimit _body) 0))
            (begin
            (JR.set-field! f_diving _body #t)
            (JR.set-field! f_remainingMillis _body 0)
            (JR.set-field! f_canJump _body #f)
            (JR.set-field! f_vy _body (JR.get-field f_diveSpeed _body))
            (JR.set-field! f_remainderY _body 0.0)))
        (JR.set-field! f_requestDive _body #f)
        (when (and (not (JR.get-field f_jumpHeld _body)) (JR.get-field f_evaluator _body))
            (begin
            (JR.set-field! f_flightSustain _body (min (JR.get-field f_flightTime _body) (JR.get-field f_flightSustain _body)))))
        (when (or (or (or (not (JR.get-field f_jumpHeld _body)) (>= (JR.get-field f_vy _body) 0)) (JR.get-field f_dashing _body)) (JR.get-field f_diving _body))
            (begin
            (JR.set-field! f_sustainLeft _body 0.0)))
        (JR.set-field! f_jumpHeld _body #f)
        (set! _sustained (min _seconds (JR.get-field f_sustainLeft _body)))
        (JR.update! (JR.get-field f_sustainLeft _body) jold (- jold _sustained))
        (JR.update! (JR.get-field f_remainderX _body) jold (+ jold (* (JR.get-field f_vx _body) _seconds)))
        (if (and (and (and (and (JR.get-field f_evaluator _body) (> (JR.get-field f_flightSpeed _body) 0)) (not (JR.get-field f_diving _body))) (not (JR.get-field f_dashing _body))) (not (JR.get-field f_climbing _body)))
            (begin
            (set! _before (GDPlatformerTrajectory.jm_jumpY_5 (JR.get-field f_flightTime _body) (JR.get-field f_flightSustain _body) (JR.get-field f_flightSpeed _body) (JR.get-field f_gravity _body) (JR.get-field f_maxFall _body)))
            (JR.update! (JR.get-field f_flightTime _body) jold (+ jold _seconds))
            (set! _after (GDPlatformerTrajectory.jm_jumpY_5 (JR.get-field f_flightTime _body) (JR.get-field f_flightSustain _body) (JR.get-field f_flightSpeed _body) (JR.get-field f_gravity _body) (JR.get-field f_maxFall _body)))
            (JR.set-field! f_vy _body (JR.fdiv (- _after _before) _seconds))
            (JR.update! (JR.get-field f_remainderY _body) jold (+ jold (- _after _before))))
            (begin
            (JR.set-field! f_flightSpeed _body 0.0)
            (JR.set-field! f_vy _body (if (JR.get-field f_diving _body) (min (JR.get-field f_diveLimit _body) (+ (JR.get-field f_vy _body) (* (JR.get-field f_diveGravity _body) _seconds))) (min (JR.get-field f_maxFall _body) (+ (JR.get-field f_vy _body) (* (if (JR.get-field f_dashing _body) (JR.get-field f_dashGravity _body) (JR.get-field f_gravity _body)) (- _seconds _sustained))))))
            (when (JR.get-field f_climbing _body)
                (begin
                (JR.set-field! f_vy _body (* (JR.get-field f_climb _body) _limit))))
            (JR.update! (JR.get-field f_remainderY _body) jold (+ jold (* (JR.get-field f_vy _body) _seconds)))))
        (JR.set-field! f_climb _body 0)
        (set! _dx (JR.castIntegral 'INT (JR.get-field f_remainderX _body)))
        (set! _dy (JR.castIntegral 'INT (JR.get-field f_remainderY _body)))
        (JR.update! (JR.get-field f_remainderX _body) jold (- jold (JR.toDouble _dx)))
        (JR.update! (JR.get-field f_remainderY _body) jold (- jold (JR.toDouble _dy)))
        (set! _x (JR.i32 (+ (JR.send _layer jm_getXP_0) _dx)))
        (set! _y (JR.i32 (+ (JR.send _layer jm_getYP_0) _dy)))
        (set! _height (JR.i32 (- (JR.send _layer jm_getY2_0) (JR.send _layer jm_getYP_0))))
        (set! _wasGrounded (JR.get-field f_grounded _body))
        (JR.set-field! f_grounded _body #f)
        (let/ec jbreak (JR.forEach (JR.get-field f_surfaces this) (lambda (_platforms)
                (let/ec jcontinue
            (set! _fixed (JR.send (JR.get-field f_bounds this) jm_getOrDefault_2 _platforms (GDPlatformMotion.jstatic_WHOLE_OBJECT)))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send _platforms jm_size_0))
                    (let/ec jcontinue
                (set! _platform (JR.send _platforms jm_get_1 _i))
                (when (or (eq? _platform _layer) (JR.send _platform jm_isDestroyed_0))
                    (begin
                    (jcontinue (void))))
                (set! _field (not (eq? (JR.get-field f_field _platform) (GDMarchingField.jstatic_EMPTY))))
                (set! _grid (not (eq? (JR.get-field f_grid _platform) (GDMutableGrid.jstatic_EMPTY))))
                (set! _rectangles (if _field (JR.send (JR.get-field f_field _platform) jm_hitboxes_0) (if _grid (JR.get-field f_bounds (JR.get-field f_grid _platform)) _fixed)))
                (set! _whole (= (JR.length _rectangles) 0))
                (when (and (or _field _grid) _whole)
                    (begin
                    (jcontinue (void))))
                (begin
                    (set! _r 0)
                    (let/ec jbreak (let jloop () (when (< _r (max 4 (JR.length _rectangles)))
                        (let/ec jcontinue
                    (set! _left (JR.i32 (+ (if _field 0 (JR.send _platform jm_getXP_0)) (if _whole 0 (vector-ref _rectangles _r)))))
                    (set! _right (if _whole (JR.send _platform jm_getX2_0) (JR.i32 (+ _left (vector-ref _rectangles (JR.i32 (+ _r 2)))))))
                    (when (or (>= _x _right) (<= (JR.i32 (+ (JR.send _layer jm_getX2_0) _dx)) _left))
                        (begin
                        (jcontinue (void))))
                    (set! _top (JR.i32 (+ (if _field 0 (JR.send _platform jm_getYP_0)) (if _whole 0 (vector-ref _rectangles (JR.i32 (+ _r 1)))))))
                    (set! _bottom (if _whole (JR.send _platform jm_getY2_0) (JR.i32 (+ _top (vector-ref _rectangles (JR.i32 (+ _r 3)))))))
                    (set! _footAtTop (and (and (JR.get-field f_initialStep _body) (JR.get-field f_footOrigin _body)) (= (JR.send _layer jm_getYP_0) _top)))
                    (set! _startsOnFloor (and (and (and (or (JR.get-field f_initialStep _body) _grid) (not (JR.get-field f_jumpThrough (JR.send this jm_body_1 _platform)))) (or _footAtTop (<= (JR.i32 (+ (JR.send _layer jm_getYP_0) (JR.idiv _height 2))) _top))) (> (JR.send _layer jm_getY2_0) _top)))
                    (if (and (and (>= (JR.get-field f_vy _body) 0) (or (<= (JR.send _layer jm_getY2_0) _top) _startsOnFloor)) (>= (JR.i32 (+ _y _height)) _top))
                        (begin
                        (set! _y (JR.i32 (- _top _height)))
                        (JR.set-field! f_flightSpeed _body 0.0)
                        (JR.set-field! f_grounded _body #t)
                        (JR.set-field! f_diving _body #f)
                        (JR.set-field! f_canJump _body #t)
                        (JR.set-field! f_vy _body 0.0)
                        (JR.set-field! f_remainderY _body 0.0))
                        (when (and (and (and (not (JR.get-field f_jumpThrough (JR.send this jm_body_1 _platform))) (< (JR.get-field f_vy _body) 0)) (>= (JR.send _layer jm_getYP_0) _bottom)) (<= _y _bottom))
                        (begin
                        (set! _y _bottom)
                        (JR.set-field! f_flightSpeed _body 0.0)
                        (JR.set-field! f_vy _body 0.0)
                        (JR.set-field! f_remainderY _body 0.0)))))
                        (set! _r (JR.i32 (+ _r 4))) (jloop))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))))
        (if (JR.get-field f_grounded _body)
            (begin
            (JR.set-field! f_remainingMillis _body 0))
            (when (and (and _wasGrounded (not _takingOff)) (>= (JR.get-field f_graceMillis _body) 0))
            (begin
            (JR.set-field! f_canJump _body #f)
            (JR.set-field! f_remainingMillis _body (JR.get-field f_graceMillis _body)))))
        (JR.set-field! f_initialStep _body #f)
        (JR.send _layer jm_setPosition_3 _x _y (JR.send _layer jm_getZP_0))
        (JR.send _layer jm_updateGDObject_1 _elapsed))))))
(define (GDPlatformMotion.jclassValue) GDPlatformMotion%)
(JR.registerType "GDPlatformMotion" GDPlatformMotion%)

(define GDPlatformMotion.jcell_WHOLE_OBJECT 'jnone)
(define (GDPlatformMotion.jstatic_WHOLE_OBJECT)
  (when (eq? GDPlatformMotion.jcell_WHOLE_OBJECT 'jnone) (set! GDPlatformMotion.jcell_WHOLE_OBJECT (JR.newTypedArray #\I 0 0)))
  GDPlatformMotion.jcell_WHOLE_OBJECT)
(define (GDPlatformMotion.jsetstatic_WHOLE_OBJECT value) (set! GDPlatformMotion.jcell_WHOLE_OBJECT value))

(define (GDPlatformMotion.jinit_0 this)
    (set-field! f_bodies this (WeakHashMap.jnew_0))
    (set-field! f_bounds this (IdentityHashMap.jnew_0))
    (set-field! f_surfaces this (ArrayList.jnew_0))
    (set-field! f_ladders this (ArrayList.jnew_0))
  (void))
(define (GDPlatformMotion.jnew_0)
  (define this (new GDPlatformMotion% [jclass "GDPlatformMotion"]))
  (GDPlatformMotion.jinit_0 this)
  this)

(define GDPlatformMotion_Body%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPlatformMotion_Body")
    (field [f_controls JR.null])
    (field [f_vx 0.0])
    (field [f_vy 0.0])
    (field [f_remainderX 0.0])
    (field [f_remainderY 0.0])
    (field [f_grounded #f])
    (field [f_footOrigin #f])
    (field [f_graceMillis 0])
    (field [f_remainingMillis 0])
    (field [f_initialStep #f])
    (field [f_paused #f])
    (field [f_canJump #f])
    (field [f_jump #f])
    (field [f_jumpHeld #f])
    (field [f_touchJumpHeld #f])
    (field [f_jumpSpeed 0.0])
    (field [f_customJumpSpeed #f])
    (field [f_evaluator #f])
    (field [f_customSustain #f])
    (field [f_gravity 0.0])
    (field [f_maxFall 0.0])
    (field [f_customGravity #f])
    (field [f_customMaxFall #f])
    (field [f_flightTime 0.0])
    (field [f_flightSpeed 0.0])
    (field [f_flightSustain 0.0])
    (field [f_sustainLeft 0.0])
    (field [f_sustainDuration 0.0])
    (field [f_diving #f])
    (field [f_requestDive #f])
    (field [f_dashHeld #f])
    (field [f_dashing #f])
    (field [f_dashReady #f])
    (field [f_facing 0])
    (field [f_dashTime 0.0])
    (field [f_dashInitial 0.0])
    (field [f_dashAcceleration 0.0])
    (field [f_dashMax 0.0])
    (field [f_dashGravity 0.0])
    (field [f_minDuration 0.0])
    (field [f_maxDuration 0.0])
    (field [f_diveSpeed 0.0])
    (field [f_diveGravity 0.0])
    (field [f_diveLimit 0.0])
    (field [f_move 0])
    (field [f_speedLimit 0.0])
    (field [f_maxSpeed 0.0])
    (field [f_ignoreControls #f])
    (field [f_jumpThrough #f])
    (field [f_climbing #f])
    (field [f_grabLadder #f])
    (field [f_climb 0])))
(define (GDPlatformMotion_Body.jclassValue) GDPlatformMotion_Body%)
(JR.registerType "GDPlatformMotion_Body" GDPlatformMotion_Body%)

(define (GDPlatformMotion_Body.jinit_0 this)
        (set-field! f_controls this (JR.newArray JR.null 0))
        
        
        
        
        
        
        (set-field! f_graceMillis this (JR.i32 (- 1)))
        
        (set-field! f_initialStep this #t)
        
        (set-field! f_canJump this #t)
        
        
        
        
        
        
        
        (set-field! f_gravity this 1000.0)
        (set-field! f_maxFall this 700.0)
        
        
        
        
        
        
        
        
        
        
        
        (set-field! f_dashReady this #t)
        (set-field! f_facing this 1)
        
        
        
        
        
        
        
        
        
        
        
        (set-field! f_speedLimit this (JR.toDouble (JR.i32 (- 1))))
        
        
        
        
        
        
  (void))
(define (GDPlatformMotion_Body.jnew_0)
  (define this (new GDPlatformMotion_Body% [jclass "GDPlatformMotion_Body"]))
  (GDPlatformMotion_Body.jinit_0 this)
  this)




