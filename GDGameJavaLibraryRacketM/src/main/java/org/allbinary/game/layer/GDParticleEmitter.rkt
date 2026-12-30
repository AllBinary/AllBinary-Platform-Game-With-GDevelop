#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Arrays.rkt"
  "../../../../java/util/Random.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jm_load_1)])
(provide (all-defined-out))

; Software particles in scene coordinates. Active particles occupy the start of the array. 
(define GDParticleEmitter%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDParticleEmitter")
    (field [f_particles JR.null])
    (field [f_random JR.null])
    (field [f_count 0])
    (field [f_remaining 0])
    (field [f_credit 0.0])
    (field [f_flow 0.0])
    (field [f_autoDestroy #f])
    (field [f_radius 0.0])
    (field [f_angle 0.0])
    (field [f_arc 0.0])
    (field [f_force 0.0])
    (field [f_forceRange 0.0])
    (field [f_lifetime 0.0])
    (field [f_lifeRange 0.0])
    (field [f_gravityX 0.0])
    (field [f_gravityY 0.0])
    (field [f_start JR.null])
    (field [f_end JR.null])
    (field [f_additive #f])
    (field [f_line #f])
    (field [f_width 0.0])
    (field [f_height 0.0])
    (field [f_initialSize 0.0])
    (field [f_sizeChange 0.0])
    (field [f_texture JR.null])
    (field [f_textureWidth 0])
    (field [f_textureHeight 0])
    (field [f_pixels JR.null])
    (field [f_disk #f])
    (field [f_minSpin 0.0])
    (field [f_spinRange 0.0])
    (define/public (jm_configureRendering_3 _disk _minSpin _maxSpin)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_disk this _disk)
        (JR.set-field! f_minSpin this (toRadians _minSpin))
        (JR.set-field! f_spinRange this (toRadians (- _maxSpin _minSpin))))))
    (define/public (jm_size_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_count this)))))
    (define/public (jm_emit_0)
    (let ([_particle JR.null][_direction JR.null][_speed JR.null][_distance JR.null][_bearing JR.null])
      (let/ec jreturn
        (when (JR.null? (vector-ref (JR.get-field f_particles this) (JR.get-field f_count this)))
            (begin
            (vector-set! (JR.get-field f_particles this) (JR.get-field f_count this) (GDParticleEmitter_Particle.jnew_0))))
        (set! _particle (vector-ref (JR.get-field f_particles this) (JR.update-post! (JR.get-field f_count this) jold (JR.i32 (+ jold 1)))))
        (set! _direction (toRadians (+ (JR.get-field f_angle this) (* (JR.get-field f_arc this) (JR.send (JR.get-field f_random this) jm_nextDouble_0)))))
        (set! _speed (+ (JR.get-field f_force this) (* (JR.get-field f_forceRange this) (JR.send (JR.get-field f_random this) jm_nextDouble_0))))
        (set! _distance (* (JR.get-field f_radius this) (sqrt (JR.send (JR.get-field f_random this) jm_nextDouble_0))))
        (set! _bearing (* (* (JR.send (JR.get-field f_random this) jm_nextDouble_0) 2.0) (Math.jstatic_PI)))
        (JR.set-field! f_x _particle (* _distance (cos _bearing)))
        (JR.set-field! f_y _particle (* _distance (sin _bearing)))
        (JR.set-field! f_vx _particle (* _speed (cos _direction)))
        (JR.set-field! f_vy _particle (* _speed (sin _direction)))
        (JR.set-field! f_age _particle 0.0)
        (JR.set-field! f_spin _particle (+ (JR.get-field f_minSpin this) (* (JR.get-field f_spinRange this) (JR.send (JR.get-field f_random this) jm_nextDouble_0))))
        (JR.set-field! f_bearing _particle _direction)
        (JR.set-field! f_life _particle (max 0.001 (+ (JR.get-field f_lifetime this) (* (JR.get-field f_lifeRange this) (JR.send (JR.get-field f_random this) jm_nextDouble_0)))))
        (when (> (JR.get-field f_remaining this) 0)
            (begin
            (JR.update! (JR.get-field f_remaining this) jold (JR.i32 (- jold 1))))))))
    (define/public (jm_step_1 _elapsed)
    (let ([_seconds JR.null][_particle JR.null][_i JR.null][_requested JR.null])
      (let/ec jreturn
        (set! _seconds (* (JR.toDouble _elapsed) 0.001))
        (begin
            (set! _i (JR.i32 (- (JR.get-field f_count this) 1)))
            (let/ec jbreak (let jloop () (when (>= _i 0)
                (let/ec jcontinue
            (set! _particle (vector-ref (JR.get-field f_particles this) _i))
            (JR.update! (JR.get-field f_age _particle) jold (+ jold _seconds))
            (when (>= (JR.get-field f_age _particle) (JR.get-field f_life _particle))
                (begin
                (vector-set! (JR.get-field f_particles this) _i (vector-ref (JR.get-field f_particles this) (JR.update! (JR.get-field f_count this) jold (JR.i32 (- jold 1)))))
                (vector-set! (JR.get-field f_particles this) (JR.get-field f_count this) _particle)
                (jcontinue (void))))
            (JR.update! (JR.get-field f_x _particle) jold (+ jold (* (+ (JR.get-field f_vx _particle) (* (* (JR.get-field f_gravityX this) _seconds) 0.5)) _seconds)))
            (JR.update! (JR.get-field f_y _particle) jold (+ jold (* (+ (JR.get-field f_vy _particle) (* (* (JR.get-field f_gravityY this) _seconds) 0.5)) _seconds)))
            (JR.update! (JR.get-field f_vx _particle) jold (+ jold (* (JR.get-field f_gravityX this) _seconds)))
            (JR.update! (JR.get-field f_vy _particle) jold (+ jold (* (JR.get-field f_gravityY this) _seconds))))
                (set! _i (JR.i32 (- _i 1))) (jloop)))))
        (JR.update! (JR.get-field f_credit this) jold (+ jold (if (< (JR.get-field f_flow this) 0.0) (JR.toDouble (JR.length (JR.get-field f_particles this))) (* (JR.get-field f_flow this) _seconds))))
        (set! _requested (JR.castIntegral 'INT (JR.get-field f_credit this)))
        (JR.update! (JR.get-field f_credit this) jold (- jold (JR.toDouble _requested)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (and (and (< _i _requested) (not (= (JR.get-field f_remaining this) 0))) (< (JR.get-field f_count this) (JR.length (JR.get-field f_particles this))))
                (let/ec jcontinue
            (JR.send this jm_emit_0))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn (and (and (JR.get-field f_autoDestroy this) (= (JR.get-field f_remaining this) 0)) (= (JR.get-field f_count this) 0))))))
    (define/public (jm_channel_2 _index _t)
    (let ()
      (let/ec jreturn
        (jreturn (max 0 (min 255 (JR.castIntegral 'INT (+ (JR.toDouble (vector-ref (JR.get-field f_start this) _index)) (* (JR.toDouble (JR.i32 (- (vector-ref (JR.get-field f_end this) _index) (vector-ref (JR.get-field f_start this) _index)))) _t)))))))))
    (define/public (jm_blend_5 _index _alpha _red _green _blue)
    (let ([_previous JR.null][_weight JR.null][_a JR.null][_r JR.null][_g JR.null][_b JR.null])
      (let/ec jreturn
        (when (= _alpha 0)
            (begin
            (jreturn (void))))
        (set! _previous (vector-ref (JR.get-field f_pixels this) _index))
        (set! _weight (if (JR.get-field f_additive this) 255 (JR.i32 (- 255 _alpha))))
        (set! _a (min 255 (JR.i32 (+ _alpha (JR.idiv (JR.i32 (* (JR.urshift _previous 24) _weight)) 255)))))
        (set! _r (min 255 (JR.idiv (JR.i32 (+ (JR.i32 (* _red _alpha)) (JR.i32 (* (bitwise-and (JR.urshift _previous 16) 255) _weight)))) 255)))
        (set! _g (min 255 (JR.idiv (JR.i32 (+ (JR.i32 (* _green _alpha)) (JR.i32 (* (bitwise-and (JR.urshift _previous 8) 255) _weight)))) 255)))
        (set! _b (min 255 (JR.idiv (JR.i32 (+ (JR.i32 (* _blue _alpha)) (JR.i32 (* (bitwise-and _previous 255) _weight)))) 255)))
        (vector-set! (JR.get-field f_pixels this) _index (bitwise-ior (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift _a (bitwise-and 24 31))) (JR.i32 (arithmetic-shift _r (bitwise-and 16 31)))) (JR.i32 (arithmetic-shift _g (bitwise-and 8 31)))) _b)))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_left JR.null][_top JR.null][_right JR.null][_bottom JR.null][_pad JR.null][_p JR.null][_i JR.null][_stride JR.null][_rows JR.null][_length JR.null][_t JR.null][_alpha JR.null][_red JR.null][_green JR.null][_blue JR.null][_scale JR.null][_w JR.null][_h JR.null][_cx JR.null][_cy JR.null][_ox JR.null][_oy JR.null][_sy JR.null][_sample JR.null][_px JR.null][_py JR.null][_cos JR.null][_sin JR.null][_radius JR.null][_dx JR.null][_dy JR.null][_sx JR.null][_direction JR.null][_k JR.null][_j JR.null][_extent JR.null][_pixel JR.null])
      (let/ec jreturn
        (when (= (JR.get-field f_count this) 0)
            (begin
            (jreturn (void))))
        (set! _left (Integer.jstatic_MAX_VALUE))
        (set! _top (Integer.jstatic_MAX_VALUE))
        (set! _right (Integer.jstatic_MIN_VALUE))
        (set! _bottom (Integer.jstatic_MIN_VALUE))
        (set! _pad (JR.i32 (+ 2 (JR.castIntegral 'INT (ceil (* (+ (JR.get-field f_width this) (JR.get-field f_height this)) (max (JR.get-field f_initialSize this) (+ (JR.get-field f_initialSize this) (JR.get-field f_sizeChange this)))))))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.get-field f_count this))
                (let/ec jcontinue
            (set! _p (vector-ref (JR.get-field f_particles this) _i))
            (set! _left (min _left (JR.i32 (- (JR.castIntegral 'INT (JR.get-field f_x _p)) _pad))))
            (set! _right (max _right (JR.i32 (+ (JR.castIntegral 'INT (JR.get-field f_x _p)) _pad))))
            (set! _top (min _top (JR.i32 (- (JR.castIntegral 'INT (JR.get-field f_y _p)) _pad))))
            (set! _bottom (max _bottom (JR.i32 (+ (JR.castIntegral 'INT (JR.get-field f_y _p)) _pad)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (set! _left (max _left (JR.i32 (- (JR.send _graphics jm_getClipX_0) _x))))
        (set! _top (max _top (JR.i32 (- (JR.send _graphics jm_getClipY_0) _y))))
        (set! _right (min _right (JR.i32 (- (JR.i32 (+ (JR.send _graphics jm_getClipX_0) (JR.send _graphics jm_getClipWidth_0))) _x))))
        (set! _bottom (min _bottom (JR.i32 (- (JR.i32 (+ (JR.send _graphics jm_getClipY_0) (JR.send _graphics jm_getClipHeight_0))) _y))))
        (set! _stride (JR.i32 (- _right _left)))
        (set! _rows (JR.i32 (- _bottom _top)))
        (when (or (<= _stride 0) (<= _rows 0))
            (begin
            (jreturn (void))))
        (set! _length (JR.i32 (* _stride _rows)))
        (when (< (JR.length (JR.get-field f_pixels this)) _length)
            (begin
            (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (+ _length (JR.idiv _length 4)))))))
        (Arrays.jm_fill_4 (JR.get-field f_pixels this) 0 _length 0)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.get-field f_count this))
                (let/ec jcontinue
            (set! _p (vector-ref (JR.get-field f_particles this) _i))
            (set! _t (JR.fdiv (JR.get-field f_age _p) (JR.get-field f_life _p)))
            (set! _alpha (JR.send this jm_channel_2 3 _t))
            (set! _red (JR.send this jm_channel_2 0 _t))
            (set! _green (JR.send this jm_channel_2 1 _t))
            (set! _blue (JR.send this jm_channel_2 2 _t))
            (set! _scale (+ (JR.get-field f_initialSize this) (* _t (JR.get-field f_sizeChange this))))
            (set! _w (max 1 (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.get-field f_width this) _scale)))))
            (set! _h (max 1 (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.get-field f_height this) _scale)))))
            (set! _cx (JR.i32 (- (JR.castIntegral 'INT (JR.round JR.d2i (JR.get-field f_x _p))) _left)))
            (set! _cy (JR.i32 (- (JR.castIntegral 'INT (JR.round JR.d2i (JR.get-field f_y _p))) _top)))
            (if (JR.get-field f_disk this)
                (begin
                (begin
                    (set! _dy (max (JR.i32 (- _w)) (JR.i32 (- _cy))))
                    (let/ec jbreak (let jloop () (when (<= _dy (min _w (JR.i32 (- (JR.i32 (- _rows 1)) _cy))))
                        (let/ec jcontinue
                    (set! _extent (JR.castIntegral 'INT (sqrt (- (* (JR.toDouble _w) (JR.toDouble _w)) (* (JR.toDouble _dy) _dy)))))
                    (begin
                        (set! _dx (max (JR.i32 (- _extent)) (JR.i32 (- _cx))))
                        (let/ec jbreak (let jloop () (when (<= _dx (min _extent (JR.i32 (- (JR.i32 (- _stride 1)) _cx))))
                            (let/ec jcontinue
                        (JR.send this jm_blend_5 (+ (+ (* (+ (JR.toDouble _cy) _dy) (JR.toDouble _stride)) (JR.toDouble _cx)) _dx) _alpha _red _green _blue))
                            (set! _dx (+ _dx 1)) (jloop))))))
                        (set! _dy (+ _dy 1)) (jloop))))))
                (if (JR.get-field f_line this)
                (begin
                (set! _direction (if (and (= (JR.get-field f_spin _p) 0) (or (not (= (JR.get-field f_vx _p) 0)) (not (= (JR.get-field f_vy _p) 0)))) (atan2 (JR.get-field f_vy _p) (JR.get-field f_vx _p)) (+ (JR.get-field f_bearing _p) (* (JR.get-field f_age _p) (JR.get-field f_spin _p)))))
                (set! _cos (cos _direction))
                (set! _sin (sin _direction))
                (begin
                    (set! _j (JR.idiv (JR.i32 (- _w)) 2))
                    (let/ec jbreak (let jloop () (when (< _j (JR.i32 (- _w (JR.idiv _w 2))))
                        (let/ec jcontinue
                    (begin
                        (set! _k (JR.idiv (JR.i32 (- _h)) 2))
                        (let/ec jbreak (let jloop () (when (< _k (JR.i32 (- _h (JR.idiv _h 2))))
                            (let/ec jcontinue
                        (set! _px (JR.i32 (+ _cx (JR.castIntegral 'INT (JR.round JR.d2l (- (* _cos (JR.toDouble _j)) (* _sin (JR.toDouble _k))))))))
                        (set! _py (JR.i32 (+ _cy (JR.castIntegral 'INT (JR.round JR.d2l (+ (* _sin (JR.toDouble _j)) (* _cos (JR.toDouble _k))))))))
                        (when (and (and (and (>= _px 0) (>= _py 0)) (< _px _stride)) (< _py _rows))
                            (begin
                            (JR.send this jm_blend_5 (JR.i32 (+ (JR.i32 (* _py _stride)) _px)) _alpha _red _green _blue))))
                            (set! _k (JR.i32 (+ _k 1))) (jloop))))))
                        (set! _j (JR.i32 (+ _j 1))) (jloop))))))
                (if (not (= (JR.get-field f_spin _p) 0))
                (begin
                (set! _cos (cos (* (JR.get-field f_age _p) (JR.get-field f_spin _p))))
                (set! _sin (sin (* (JR.get-field f_age _p) (JR.get-field f_spin _p))))
                (set! _radius (JR.castIntegral 'INT (ceil (/ (hypot _w _h) 2.0))))
                (begin
                    (set! _py (max 0 (JR.i32 (- _cy _radius))))
                    (let/ec jbreak (let jloop () (when (< _py (min _rows (JR.i32 (+ _cy _radius))))
                        (let/ec jcontinue
                    (begin
                        (set! _px (max 0 (JR.i32 (- _cx _radius))))
                        (let/ec jbreak (let jloop () (when (< _px (min _stride (JR.i32 (+ _cx _radius))))
                            (let/ec jcontinue
                        (set! _dx (+ (JR.toDouble (JR.i32 (- _px _cx))) 0.5))
                        (set! _dy (+ (JR.toDouble (JR.i32 (- _py _cy))) 0.5))
                        (set! _sx (JR.castIntegral 'INT (floor (* (+ 0.5 (JR.fdiv (+ (* _dx _cos) (* _dy _sin)) (JR.toDouble _w))) (JR.toDouble (JR.get-field f_textureWidth this))))))
                        (set! _sy (JR.castIntegral 'INT (floor (* (+ 0.5 (JR.fdiv (- (* _dy _cos) (* _dx _sin)) (JR.toDouble _h))) (JR.toDouble (JR.get-field f_textureHeight this))))))
                        (when (or (or (or (< _sx 0) (< _sy 0)) (>= _sx (JR.get-field f_textureWidth this))) (>= _sy (JR.get-field f_textureHeight this)))
                            (begin
                            (jcontinue (void))))
                        (set! _sample (vector-ref (JR.get-field f_texture this) (JR.i32 (+ (JR.i32 (* _sy (JR.get-field f_textureWidth this))) _sx))))
                        (JR.send this jm_blend_5 (JR.i32 (+ (JR.i32 (* _py _stride)) _px)) (JR.idiv (JR.i32 (* _alpha (JR.urshift _sample 24))) 255) (JR.idiv (JR.i32 (* _red (bitwise-and (JR.urshift _sample 16) 255))) 255) (JR.idiv (JR.i32 (* _green (bitwise-and (JR.urshift _sample 8) 255))) 255) (JR.idiv (JR.i32 (* _blue (bitwise-and _sample 255))) 255)))
                            (set! _px (JR.i32 (+ _px 1))) (jloop))))))
                        (set! _py (JR.i32 (+ _py 1))) (jloop))))))
                (begin
                (set! _ox (JR.i32 (- _cx (JR.idiv _w 2))))
                (set! _oy (JR.i32 (- _cy (JR.idiv _h 2))))
                (begin
                    (set! _py (max 0 _oy))
                    (let/ec jbreak (let jloop () (when (< _py (min _rows (JR.i32 (+ _oy _h))))
                        (let/ec jcontinue
                    (set! _sy (JR.idiv (JR.i32 (* (JR.i32 (- _py _oy)) (JR.get-field f_textureHeight this))) _h))
                    (begin
                        (set! _px (max 0 _ox))
                        (let/ec jbreak (let jloop () (when (< _px (min _stride (JR.i32 (+ _ox _w))))
                            (let/ec jcontinue
                        (set! _sample (vector-ref (JR.get-field f_texture this) (JR.i32 (+ (JR.i32 (* _sy (JR.get-field f_textureWidth this))) (JR.idiv (JR.i32 (* (JR.i32 (- _px _ox)) (JR.get-field f_textureWidth this))) _w)))))
                        (JR.send this jm_blend_5 (JR.i32 (+ (JR.i32 (* _py _stride)) _px)) (JR.idiv (JR.i32 (* _alpha (JR.urshift _sample 24))) 255) (JR.idiv (JR.i32 (* _red (bitwise-and (JR.urshift _sample 16) 255))) 255) (JR.idiv (JR.i32 (* _green (bitwise-and (JR.urshift _sample 8) 255))) 255) (JR.idiv (JR.i32 (* _blue (bitwise-and _sample 255))) 255)))
                            (set! _px (JR.i32 (+ _px 1))) (jloop))))))
                        (set! _py (JR.i32 (+ _py 1))) (jloop))))))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _length)
                (let/ec jcontinue
            (set! _pixel (vector-ref (JR.get-field f_pixels this) _i))
            (set! _alpha (JR.urshift _pixel 24))
            (when (and (> _alpha 0) (< _alpha 255))
                (begin
                (vector-set! (JR.get-field f_pixels this) _i (bitwise-ior (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift _alpha (bitwise-and 24 31))) (JR.i32 (arithmetic-shift (JR.idiv (JR.i32 (* (bitwise-and (JR.urshift _pixel 16) 255) 255)) _alpha) (bitwise-and 16 31)))) (JR.i32 (arithmetic-shift (JR.idiv (JR.i32 (* (bitwise-and (JR.urshift _pixel 8) 255) 255)) _alpha) (bitwise-and 8 31)))) (JR.idiv (JR.i32 (* (bitwise-and _pixel 255) 255)) _alpha))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 _stride (JR.i32 (+ _x _left)) (JR.i32 (+ _y _top)) _stride _rows #t))))))
(define (GDParticleEmitter.jclassValue) GDParticleEmitter%)
(JR.registerType "GDParticleEmitter" GDParticleEmitter%)

(define (GDParticleEmitter.jinit_22 this _capacity _tank _flow _autoDestroy _radius _fromAngle _toAngle _minForce _maxForce _minLife _maxLife _gravityX _gravityY _start _end _additive _line _width _height _initialSize _finalSize _resource)
    
    (set-field! f_random this (Random.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_texture this (JR.typedArray #\I (vector (JR.i32 (- 1)))))
    (set-field! f_textureWidth this 1)
    (set-field! f_textureHeight this 1)
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    
    
    
    (let ([_image JR.null])
      (let/ec jreturn
        (JR.set-field! f_particles this (JR.newArray JR.null (max 1 _capacity)))
        (JR.set-field! f_flow this _flow)
        (JR.set-field! f_autoDestroy this _autoDestroy)
        (JR.set-field! f_radius this _radius)
        (JR.set-field! f_angle this _fromAngle)
        (JR.set-field! f_arc this (- _toAngle _fromAngle))
        (JR.set-field! f_force this _minForce)
        (JR.set-field! f_forceRange this (- _maxForce _minForce))
        (JR.set-field! f_lifetime this _minLife)
        (JR.set-field! f_lifeRange this (- _maxLife _minLife))
        (JR.set-field! f_gravityX this _gravityX)
        (JR.set-field! f_gravityY this _gravityY)
        (JR.set-field! f_start this _start)
        (JR.set-field! f_end this _end)
        (JR.set-field! f_additive this _additive)
        (JR.set-field! f_line this _line)
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_initialSize this (* _initialSize 0.01))
        (JR.set-field! f_sizeChange this (* (- _finalSize _initialSize) 0.01))
        (when (and (not _line) (not (= (string-length _resource) 0)))
            (begin
            (set! _image (GDWorldImage.jm_load_1 _resource))
            (JR.set-field! f_textureWidth this (JR.send _image jm_getWidth_0))
            (JR.set-field! f_textureHeight this (JR.send _image jm_getHeight_0))
            (JR.set-field! f_texture this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_textureWidth this) (JR.get-field f_textureHeight this)))))
            (JR.send _image jm_getRGB_7 (JR.get-field f_texture this) 0 (JR.get-field f_textureWidth this) 0 0 (JR.get-field f_textureWidth this) (JR.get-field f_textureHeight this))))
        (JR.set-field! f_remaining this _tank))))
(define (GDParticleEmitter.jnew_22 _capacity _tank _flow _autoDestroy _radius _fromAngle _toAngle _minForce _maxForce _minLife _maxLife _gravityX _gravityY _start _end _additive _line _width _height _initialSize _finalSize _resource)
  (define this (new GDParticleEmitter% [jclass "GDParticleEmitter"]))
  (GDParticleEmitter.jinit_22 this _capacity _tank _flow _autoDestroy _radius _fromAngle _toAngle _minForce _maxForce _minLife _maxLife _gravityX _gravityY _start _end _additive _line _width _height _initialSize _finalSize _resource)
  this)

(define GDParticleEmitter_Particle%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDParticleEmitter_Particle")
    (field [f_x 0.0])
    (field [f_y 0.0])
    (field [f_vx 0.0])
    (field [f_vy 0.0])
    (field [f_age 0.0])
    (field [f_life 0.0])
    (field [f_spin 0.0])
    (field [f_bearing 0.0])))
(define (GDParticleEmitter_Particle.jclassValue) GDParticleEmitter_Particle%)
(JR.registerType "GDParticleEmitter_Particle" GDParticleEmitter_Particle%)

(define (GDParticleEmitter_Particle.jinit_0 this)
        
        
        
        
        
        
        
        
  (void))
(define (GDParticleEmitter_Particle.jnew_0)
  (define this (new GDParticleEmitter_Particle% [jclass "GDParticleEmitter_Particle"]))
  (GDParticleEmitter_Particle.jinit_0 this)
  this)




