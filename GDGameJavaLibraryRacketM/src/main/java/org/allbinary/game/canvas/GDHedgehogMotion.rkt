#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/IdentityHashMap.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Double.rkt")
(provide (all-defined-out))

; Fixed-step ground and air motion on a Tiled polygon profile. 
(define GDHedgehogMotion%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDHedgehogMotion")
    (field [f_bodies JR.null])
    (define/public (jm_body_1 _layer)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_bodies this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_bodies this) jm_put_2 _layer (GDHedgehogMotion_Body.jnew_1 _layer))))
        (jreturn (JR.send (JR.get-field f_bodies this) jm_get_1 _layer)))))
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_bodies this) jm_clear_0))))
    (define/public (jm_control_2 _layer _control)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (if (equal? "Left" _control)
            (begin
            (JR.set-field! f_left _body #t))
            (if (equal? "Right" _control)
            (begin
            (JR.set-field! f_right _body #t))
            (when (equal? "Jump" _control)
            (begin
            (JR.set-field! f_jump _body #t))))))))
    (define/public (jm_step_17 _layer _state _profile _milliseconds _name _controls _gravity _jump _maxSpeed _fallLimit _acceleration _airAcceleration _friction _braking _jumpReducer _originToFoot _sensor)
    (let ([_body JR.null][_anyType JR.null][_foot JR.null][_direction JR.null][_steps JR.null][_dt JR.null][_bottom JR.null][_rate JR.null][_dx JR.null][_dy JR.null][_snap JR.null][_surface JR.null][_i JR.null][_prefix JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_body_1 _layer))
        (set! _anyType (JR.get-field f_gdObject _layer))
        (set! _foot (JR.toDouble (JR.get-field f_height _anyType)))
        (when _controls
            (begin
            (JR.update! (JR.get-field f_left _body) jold (JR.bor jold (JR.send _state jm_held_1 "Left")))
            (JR.update! (JR.get-field f_right _body) jold (JR.bor jold (JR.send _state jm_held_1 "Right")))
            (JR.update! (JR.get-field f_jump _body) jold (JR.bor jold (JR.send _state jm_held_1 "Space")))))
        (when (or (not (eq? (JR.round JR.d2i (JR.get-field f_x _body)) (JR.send _layer jm_getXP_0))) (not (eq? (JR.round JR.d2i (JR.get-field f_y _body)) (JR.send _layer jm_getYP_0))))
            (begin
            (JR.set-field! f_x _body (JR.toDouble (JR.send _layer jm_getXP_0)))
            (JR.set-field! f_y _body (JR.toDouble (JR.send _layer jm_getYP_0)))
            (JR.set-field! f_grounded _body #f)))
        (when (not (JR.get-field f_placed _body))
            (begin
            (JR.update! (JR.get-field f_y _body) jold (- jold (- _foot _originToFoot)))
            (JR.set-field! f_placed _body #t)))
        (set! _direction (JR.i32 (- (if (JR.get-field f_right _body) 1 0) (if (JR.get-field f_left _body) 1 0))))
        (when (and (and (not (JR.get-field f_jump _body)) (JR.get-field f_previousJump _body)) (< (JR.get-field f_vy _body) (* (- _jump) _jumpReducer)))
            (begin
            (JR.set-field! f_vy _body (* (- _jump) _jumpReducer))))
        (set! _steps (max 1 (JR.castIntegral 'INT (ceil (/ (min 100 _milliseconds) 8.0)))))
        (set! _dt (JR.idiv (* (min 100 _milliseconds) 0.001) _steps))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _steps)
                (let/ec jcontinue
            (set! _bottom (+ (JR.get-field f_y _body) _foot))
            (set! _rate (if (JR.get-field f_grounded _body) (if (= _direction 0) _friction (if (< (* (JR.get-field f_vx _body) _direction) 0) _braking _acceleration)) _airAcceleration))
            (when (or (not (= _direction 0)) (JR.get-field f_grounded _body))
                (begin
                (JR.set-field! f_vx _body (GDHedgehogMotion.jm_approach_3 (JR.get-field f_vx _body) (* (JR.toDouble _direction) _maxSpeed) (* _rate _dt)))))
            (when (and (and (JR.get-field f_grounded _body) (JR.get-field f_jump _body)) (not (JR.get-field f_previousJump _body)))
                (begin
                (JR.set-field! f_vy _body (- _jump))
                (JR.set-field! f_grounded _body #f)))
            (set! _dx (* (JR.get-field f_vx _body) _dt))
            (JR.update! (JR.get-field f_x _body) jold (+ jold _dx))
            (JR.set-field! f_vy _body (min _fallLimit (+ (JR.get-field f_vy _body) (* _gravity _dt))))
            (set! _dy (* (JR.get-field f_vy _body) _dt))
            (set! _snap (if (JR.get-field f_grounded _body) (max 3 (JR.i32 (+ (abs _dx) 1))) 1))
            (set! _surface (JR.send _profile jm_support_4 (+ (JR.get-field f_x _body) _sensor) _bottom _snap (max _snap _dy)))
            (if (and (>= (JR.get-field f_vy _body) 0) (Double.jm_isFinite_1 _surface))
                (begin
                (JR.set-field! f_y _body (- _surface _foot))
                (JR.set-field! f_vy _body 0.0)
                (JR.set-field! f_grounded _body #t))
                (begin
                (JR.set-field! f_grounded _body #f)
                (JR.update! (JR.get-field f_y _body) jold (+ jold _dy)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send _anyType jm_setX_1 (JR.castIntegral 'INT (JR.round JR.d2i (JR.get-field f_x _body))))
        (JR.send _anyType jm_setY_1 (JR.castIntegral 'INT (JR.round JR.d2i (JR.get-field f_y _body))))
        (JR.send _layer jm_updatePosition_0)
        (set! _prefix (JR.concat (JR.concat "__behavior." _name) "."))
        (JR.send (JR.get-field f_variables _state) jm_set_3 _anyType (JR.concat _prefix "GroundSpeed") (JR.get-field f_vx _body))
        (JR.send (JR.get-field f_variables _state) jm_set_3 _anyType (JR.concat _prefix "SpeedX") (JR.get-field f_vx _body))
        (JR.send (JR.get-field f_variables _state) jm_set_3 _anyType (JR.concat _prefix "SpeedY") (JR.get-field f_vy _body))
        (JR.send (JR.get-field f_variables _state) jm_set_3 _anyType (JR.concat _prefix "IsOnFloor") (JR.get-field f_grounded _body))
        (JR.send (JR.get-field f_variables _state) jm_set_3 _anyType (JR.concat _prefix "IsJumping") (and (not (JR.get-field f_grounded _body)) (< (JR.get-field f_vy _body) 0)))
        (JR.send (JR.get-field f_variables _state) jm_set_3 _anyType (JR.concat _prefix "IsLeftKeyPressed") (JR.get-field f_left _body))
        (JR.send (JR.get-field f_variables _state) jm_set_3 _anyType (JR.concat _prefix "IsRightKeyPressed") (JR.get-field f_right _body))
        (JR.set-field! f_previousJump _body (JR.get-field f_jump _body))
        (JR.set-field! f_left _body #f)
        (JR.set-field! f_right _body #f)
        (JR.set-field! f_jump _body #f))))))
(define (GDHedgehogMotion.jclassValue) GDHedgehogMotion%)
(JR.registerType "GDHedgehogMotion" GDHedgehogMotion%)

(define (GDHedgehogMotion.jinit_0 this)
    (set-field! f_bodies this (IdentityHashMap.jnew_0))
  (void))
(define (GDHedgehogMotion.jnew_0)
  (define this (new GDHedgehogMotion% [jclass "GDHedgehogMotion"]))
  (GDHedgehogMotion.jinit_0 this)
  this)

(define (GDHedgehogMotion.jm_approach_3 _value _target _change)
    (let ()
      (let/ec jreturn
        (jreturn (if (< _value _target) (min _target (+ _value _change)) (max _target (- _value _change)))))))

(define GDHedgehogMotion_Body%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDHedgehogMotion_Body")
    (field [f_x 0.0])
    (field [f_y 0.0])
    (field [f_vx 0.0])
    (field [f_vy 0.0])
    (field [f_grounded #f])
    (field [f_placed #f])
    (field [f_left #f])
    (field [f_right #f])
    (field [f_jump #f])
    (field [f_previousJump #f])))
(define (GDHedgehogMotion_Body.jclassValue) GDHedgehogMotion_Body%)
(JR.registerType "GDHedgehogMotion_Body" GDHedgehogMotion_Body%)

(define (GDHedgehogMotion_Body.jinit_1 this _layer)
        
        
        
        
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_x this (JR.toDouble (JR.send _layer jm_getXP_0)))
            (JR.set-field! f_y this (JR.toDouble (JR.send _layer jm_getYP_0))))))
(define (GDHedgehogMotion_Body.jnew_1 _layer)
  (define this (new GDHedgehogMotion_Body% [jclass "GDHedgehogMotion_Body"]))
  (GDHedgehogMotion_Body.jinit_1 this _layer)
  this)


(define GDHedgehogMotion_Profile%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDHedgehogMotion_Profile")
    (field [f_edges JR.null])
    (define/public (jm_support_4 _x _bottom _above _below)
    (let ([_nearest JR.null][_edge JR.null][_y JR.null][_i JR.null])
      (let/ec jreturn
            (set! _nearest (Double.jstatic_POSITIVE_INFINITY))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_edges this) jm_size_0))
                    (let/ec jcontinue
                (set! _edge (JR.send (JR.get-field f_edges this) jm_get_1 _i))
                (when (or (< _x (JR.toDouble (vector-ref _edge 0))) (>= _x (JR.toDouble (vector-ref _edge 2))))
                    (begin
                    (jcontinue (void))))
                (set! _y (+ (JR.toDouble (vector-ref _edge 1)) (JR.fdiv (* (- _x (JR.toDouble (vector-ref _edge 0))) (JR.toDouble (JR.i32 (- (vector-ref _edge 3) (vector-ref _edge 1))))) (JR.toDouble (JR.i32 (- (vector-ref _edge 2) (vector-ref _edge 0)))))))
                (when (and (<= (- _bottom _above) _y) (<= _y (+ _bottom _below)))
                    (begin
                    (set! _nearest (min _nearest _y)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (jreturn _nearest))))))
(define (GDHedgehogMotion_Profile.jclassValue) GDHedgehogMotion_Profile%)
(JR.registerType "GDHedgehogMotion_Profile" GDHedgehogMotion_Profile%)

(define (GDHedgehogMotion_Profile.jinit_1 this _encoded)
        (set-field! f_edges this (ArrayList.jnew_0))
    (let ([_index JR.null][_edge JR.null][_end JR.null][_i JR.null])
      (let/ec jreturn
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index (string-length _encoded))
                    (let/ec jcontinue
                (set! _edge (JR.newTypedArray #\I 0 4))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.length _edge))
                        (let/ec jcontinue
                    (set! _end (JR.indexOf _encoded (char->integer #\,) _index))
                    (vector-set! _edge _i (Integer.jm_parseInt_1 (JR.substring _encoded _index _end)))
                    (set! _index (JR.i32 (+ _end 1))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))
                (JR.send (JR.get-field f_edges this) jm_add_1 _edge)) (jloop)))))))
(define (GDHedgehogMotion_Profile.jnew_1 _encoded)
  (define this (new GDHedgehogMotion_Profile% [jclass "GDHedgehogMotion_Profile"]))
  (GDHedgehogMotion_Profile.jinit_1 this _encoded)
  this)




