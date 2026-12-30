#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/Arrays.rkt")
(lazy-require ["./GDRichText.rkt" (GDRichText.jm_rgb_1)])
(provide (all-defined-out))

; Projects live layer positions into a fixed map or a player-relative radar. 
(define GDMinimap%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDMinimap")
    (field [f_dots JR.null])
    (field [f_pixels JR.null])
    (field [f_used 0])
    (field [f_count 0])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_shiftX 0])
    (field [f_shiftY 0])
    (field [f_follow #f])
    (field [f_round #f])
    (field [f_rotate #f])
    (field [f_sweep 0.0])
    (field [f_speed 0.0])
    (field [f_focusX 0.0])
    (field [f_focusY 0.0])
    (field [f_angle 0.0])
    (field [f_radiusX 0.0])
    (field [f_radiusY 0.0])
    (field [f_scaleX 0.0])
    (field [f_scaleY 0.0])
    (define/public (jm_begin_14 _map _follow _round _rotate _padding _range _speed _left _top _areaWidth _areaHeight _shiftX _shiftY _elapsed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_used this 0)
        (JR.set-field! f_width this (JR.get-field f_width (JR.get-field f_gdObject _map)))
        (JR.set-field! f_height this (JR.get-field f_height (JR.get-field f_gdObject _map)))
        (JR.set-field! f_shiftX this _shiftX)
        (JR.set-field! f_shiftY this _shiftY)
        (JR.set-field! f_follow this _follow)
        (JR.set-field! f_round this _round)
        (JR.set-field! f_rotate this _rotate)
        (JR.set-field! f_speed this _speed)
        (JR.set-field! f_sweep this (JR.frem (+ (JR.get-field f_sweep this) (* (* (JR.toDouble _elapsed) _speed) 0.001)) 360.0))
        (JR.set-field! f_focusX this (+ _left (/ _areaWidth 2.0)))
        (JR.set-field! f_focusY this (+ _top (/ _areaHeight 2.0)))
        (JR.set-field! f_angle this 0.0)
        (JR.set-field! f_radiusX this (max 1 (- (/ (JR.toDouble (JR.get-field f_width this)) 2.0) _padding)))
        (JR.set-field! f_radiusY this (max 1 (- (/ (JR.toDouble (JR.get-field f_height this)) 2.0) _padding)))
        (JR.set-field! f_scaleX this (JR.fdiv (JR.get-field f_radiusX this) (max 1 (if _follow _range (/ _areaWidth 2.0)))))
        (JR.set-field! f_scaleY this (JR.fdiv (JR.get-field f_radiusY this) (max 1 (if _follow _range (/ _areaHeight 2.0))))))))
    (define/public (jm_focus_1 _candidates)
    (let ([_target JR.null])
      (let/ec jreturn
        (when (or (not (JR.get-field f_follow this)) (= (JR.send _candidates jm_size_0) 0))
            (begin
            (jreturn (void))))
        (set! _target (JR.send _candidates jm_get_1 0))
        (JR.set-field! f_focusX this (JR.toDouble (JR.i32 (- (JR.i32 (+ (JR.send (JR.get-field f_gdObject _target) jm_CenterX_0) (JR.get-field f_shiftX this))) (JR.get-field f_viewOriginX _target)))))
        (JR.set-field! f_focusY this (JR.toDouble (JR.i32 (- (JR.i32 (+ (JR.send (JR.get-field f_gdObject _target) jm_CenterY_0) (JR.get-field f_shiftY this))) (JR.get-field f_viewOriginY _target)))))
        (when (JR.get-field f_rotate this)
            (begin
            (JR.set-field! f_angle this (JR.toDouble (JR.i32 (- (JR.send (JR.get-field f_gdObject _target) jm_Angle_0))))))))))
    (define/public (jm_mark_6 _layers _color _shape _size _edge _rotateMarker)
    (let ([_rgb JR.null][_cos JR.null][_sin JR.null][_layer JR.null][_dx JR.null][_dy JR.null][_x JR.null][_y JR.null][_distance JR.null][_dot JR.null][_i JR.null])
      (let/ec jreturn
        (set! _rgb (GDRichText.jm_rgb_1 _color))
        (set! _cos (cos (toRadians (JR.get-field f_angle this))))
        (set! _sin (sin (toRadians (JR.get-field f_angle this))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send _layers jm_size_0))
                (let/ec jcontinue
            (set! _layer (JR.send _layers jm_get_1 _i))
            (when (JR.send _layer jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _dx (- (JR.toDouble (JR.i32 (- (JR.i32 (+ (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0) (JR.get-field f_shiftX this))) (JR.get-field f_viewOriginX _layer)))) (JR.get-field f_focusX this)))
            (set! _dy (- (JR.toDouble (JR.i32 (- (JR.i32 (+ (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0) (JR.get-field f_shiftY this))) (JR.get-field f_viewOriginY _layer)))) (JR.get-field f_focusY this)))
            (set! _x (* (- (* _dx _cos) (* _dy _sin)) (JR.get-field f_scaleX this)))
            (set! _y (* (+ (* _dy _cos) (* _dx _sin)) (JR.get-field f_scaleY this)))
            (set! _distance (if (JR.get-field f_round this) (hypot (JR.fdiv _x (JR.get-field f_radiusX this)) (JR.fdiv _y (JR.get-field f_radiusY this))) (max (abs (JR.fdiv _x (JR.get-field f_radiusX this))) (abs (JR.fdiv _y (JR.get-field f_radiusY this))))))
            (when (> _distance 1.0)
                (begin
                (when (not _edge)
                    (begin
                    (jcontinue (void))))
                (set! _x (JR.fdiv _x _distance))
                (set! _y (JR.fdiv _y _distance))))
            (when (= (JR.get-field f_used this) (JR.send (JR.get-field f_dots this) jm_size_0))
                (begin
                (JR.send (JR.get-field f_dots this) jm_add_1 (JR.newTypedArray #\I 0 6))))
            (set! _dot (JR.send (JR.get-field f_dots this) jm_get_1 (JR.update-post! (JR.get-field f_used this) jold (JR.i32 (+ jold 1)))))
            (vector-set! _dot 0 (JR.castIntegral 'INT (JR.round JR.d2l _x)))
            (vector-set! _dot 1 (JR.castIntegral 'INT (JR.round JR.d2l _y)))
            (vector-set! _dot 2 _rgb)
            (vector-set! _dot 3 (max 1 (JR.castIntegral 'INT (JR.round JR.d2l (/ _size 2.0)))))
            (vector-set! _dot 4 (if (equal? "Square" _shape) 4 (if (equal? "Triangle" _shape) 3 (if (equal? "Star" _shape) 10 (if (equal? "Diamond" _shape) 8 0)))))
            (vector-set! _dot 5 (JR.i32 (+ (JR.castIntegral 'INT (JR.get-field f_angle this)) (if _rotateMarker (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0) 0)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_finish_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_count this (JR.get-field f_used this)))))
    (define/public (jm_line_5 _x1 _y1 _x2 _y2 _rgb)
    (let ([_length JR.null][_x JR.null][_y JR.null][_i JR.null])
      (let/ec jreturn
        (set! _length (max 1 (max (JR.i32 (abs (JR.i32 (- _x2 _x1)))) (JR.i32 (abs (JR.i32 (- _y2 _y1)))))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (<= _i _length)
                (let/ec jcontinue
            (set! _x (JR.i32 (+ _x1 (JR.round JR.d2i (JR.f32 (JR.fdiv (JR.f32 (* (JR.f32 (JR.i32 (- _x2 _x1))) (JR.f32 _i))) (JR.f32 _length)))))))
            (set! _y (JR.i32 (+ _y1 (JR.round JR.d2i (JR.f32 (JR.fdiv (JR.f32 (* (JR.f32 (JR.i32 (- _y2 _y1))) (JR.f32 _i))) (JR.f32 _length)))))))
            (when (and (and (and (>= _x 0) (< _x (JR.get-field f_width this))) (>= _y 0)) (< _y (JR.get-field f_height this)))
                (begin
                (vector-set! (JR.get-field f_pixels this) (JR.i32 (+ (JR.i32 (* _y (JR.get-field f_width this))) _x)) (bitwise-ior (JR.i32 #xff000000) _rgb)))))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_paint_3 _graphics _left _top)
    (let ([_cx JR.null][_cy JR.null][_dot JR.null][_x JR.null][_y JR.null][_r JR.null][_sides JR.null][_previousX JR.null][_previousY JR.null][_angle JR.null][_radius JR.null][_nextX JR.null][_nextY JR.null][_point JR.null][_extent JR.null][_row JR.null][_i JR.null])
      (let/ec jreturn
        (when (or (<= (JR.get-field f_width this) 0) (<= (JR.get-field f_height this) 0))
            (begin
            (jreturn (void))))
        (if (not (= (JR.length (JR.get-field f_pixels this)) (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
            (begin
            (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this))))))
            (begin
            (Arrays.jm_fill_2 (JR.get-field f_pixels this) 0)))
        (set! _cx (JR.idiv (JR.get-field f_width this) 2))
        (set! _cy (JR.idiv (JR.get-field f_height this) 2))
        (when (not (= (JR.get-field f_speed this) 0.0))
            (begin
            (JR.send this jm_line_5 _cx _cy (JR.i32 (+ _cx (JR.castIntegral 'INT (* (JR.get-field f_radiusX this) (cos (toRadians (JR.get-field f_sweep this))))))) (JR.i32 (+ _cy (JR.castIntegral 'INT (* (JR.get-field f_radiusY this) (sin (toRadians (JR.get-field f_sweep this))))))) #x55bb99)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.get-field f_count this))
                (let/ec jcontinue
            (set! _dot (JR.send (JR.get-field f_dots this) jm_get_1 _i))
            (set! _x (JR.i32 (+ _cx (vector-ref _dot 0))))
            (set! _y (JR.i32 (+ _cy (vector-ref _dot 1))))
            (set! _r (vector-ref _dot 3))
            (if (or (= (vector-ref _dot 4) 0) (= (vector-ref _dot 4) 4))
                (begin
                (begin
                    (set! _row (JR.i32 (- _r)))
                    (let/ec jbreak (let jloop () (when (<= _row _r)
                        (let/ec jcontinue
                    (set! _extent (if (= (vector-ref _dot 4) 4) _r (JR.castIntegral 'INT (sqrt (JR.i32 (- (JR.i32 (* _r _r)) (JR.i32 (* _row _row))))))))
                    (JR.send this jm_line_5 (JR.i32 (- _x _extent)) (JR.i32 (+ _y _row)) (JR.i32 (+ _x _extent)) (JR.i32 (+ _y _row)) (vector-ref _dot 2)))
                        (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                (begin
                (set! _sides (if (= (vector-ref _dot 4) 8) 4 (vector-ref _dot 4)))
                (set! _previousX _x)
                (set! _previousY _y)
                (begin
                    (set! _point 0)
                    (let/ec jbreak (let jloop () (when (<= _point _sides)
                        (let/ec jcontinue
                    (set! _angle (toRadians (+ (JR.toDouble (vector-ref _dot 5)) (JR.fdiv (* (JR.toDouble _point) 360.0) (JR.toDouble _sides)))))
                    (set! _radius (if (and (= _sides 10) (= (remainder _point 2) 1)) (JR.idiv _r 2) _r))
                    (set! _nextX (JR.i32 (+ _x (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _radius) (cos _angle)))))))
                    (set! _nextY (JR.i32 (+ _y (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _radius) (sin _angle)))))))
                    (when (> _point 0)
                        (begin
                        (JR.send this jm_line_5 _previousX _previousY _nextX _nextY (vector-ref _dot 2))))
                    (set! _previousX _nextX)
                    (set! _previousY _nextY))
                        (set! _point (JR.i32 (+ _point 1))) (jloop))))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) 0 (JR.get-field f_width this) _left _top (JR.get-field f_width this) (JR.get-field f_height this) #t))))))
(define (GDMinimap.jclassValue) GDMinimap%)
(JR.registerType "GDMinimap" GDMinimap%)

(define GDMinimap.jcell_NONE 'jnone)
(define (GDMinimap.jstatic_NONE)
  (when (eq? GDMinimap.jcell_NONE 'jnone) (set! GDMinimap.jcell_NONE (GDMinimap.jnew_0)))
  GDMinimap.jcell_NONE)
(define (GDMinimap.jsetstatic_NONE value) (set! GDMinimap.jcell_NONE value))

(define (GDMinimap.jinit_0 this)
    (set-field! f_dots this (ArrayList.jnew_0))
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (void))
(define (GDMinimap.jnew_0)
  (define this (new GDMinimap% [jclass "GDMinimap"]))
  (GDMinimap.jinit_0 this)
  this)



