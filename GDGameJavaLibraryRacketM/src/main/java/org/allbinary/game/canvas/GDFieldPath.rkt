#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Arrays.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/GDPrimitiveDrawing.rkt" (GDPrimitiveDrawing.jclassValue)])
(provide (all-defined-out))

; A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
(define GDFieldPath%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDFieldPath")
    (field [f_width 0.0])
    (field [f_height 0.0])
    (field [f_minimumLength 0.0])
    (field [f_x JR.null])
    (field [f_y JR.null])
    (field [f_count 0])
    (field [f_frame 0])
    (field [f_length 0.0])
    (field [f_start #f])
    (field [f_vertex #f])
    (field [f_done #f])
    (field [f_drawing #f])
    (field [f_hitX 0.0])
    (field [f_hitY 0.0])
    (define/public (jm_append_2 _x _y)
    (let ()
      (let/ec jreturn
        (when (= (JR.get-field f_count this) (JR.length (JR.get-field f_x this)))
            (begin
            (JR.set-field! f_x this (Arrays.jm_copyOf_2 (JR.get-field f_x this) (JR.i32 (* (JR.get-field f_count this) 2))))
            (JR.set-field! f_y this (Arrays.jm_copyOf_2 (JR.get-field f_y this) (JR.i32 (* (JR.get-field f_count this) 2))))))
        (when (> (JR.get-field f_count this) 0)
            (begin
            (JR.update! (JR.get-field f_length this) jold (JR.d2i (+ jold (hypot (- (vector-ref (JR.get-field f_x this) (JR.i32 (- (JR.get-field f_count this) 1))) _x) (- (vector-ref (JR.get-field f_y this) (JR.i32 (- (JR.get-field f_count this) 1))) _y)))))))
        (vector-set! (JR.get-field f_x this) (JR.get-field f_count this) _x)
        (vector-set! (JR.get-field f_y this) (JR.get-field f_count this) _y)
        (JR.update! (JR.get-field f_count this) jold (JR.i32 (+ jold 1))))))
    (define/public (jm_reset_3 _down _x _y)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_start this #f)
        (JR.set-field! f_vertex this #f)
        (JR.set-field! f_done this #f)
        (JR.set-field! f_drawing this _down)
        (JR.set-field! f_count this 0)
        (JR.set-field! f_length this 0)
        (when _down
            (begin
            (JR.send this jm_append_2 _x _y))))))
    (define/public (jm_step_4 _frame _down _x _y)
    (let ([_last JR.null])
      (let/ec jreturn
        (when (= (JR.get-field f_frame this) _frame)
            (begin
            (jreturn #f)))
        (JR.set-field! f_frame this _frame)
        (JR.set-field! f_start this #f)
        (JR.set-field! f_vertex this #f)
        (JR.set-field! f_done this #f)
        (if (and (not (JR.get-field f_drawing this)) _down)
            (begin
            (JR.send this jm_reset_3 #t _x _y)
            (JR.set-field! f_start this #t))
            (when (JR.get-field f_drawing this)
            (begin
            (set! _last (JR.i32 (- (JR.get-field f_count this) 1)))
            (when (or (not (= (floor (JR.fdiv _x (JR.get-field f_width this))) (floor (JR.fdiv (vector-ref (JR.get-field f_x this) _last) (JR.get-field f_width this))))) (not (= (floor (JR.fdiv _y (JR.get-field f_height this))) (floor (JR.fdiv (vector-ref (JR.get-field f_y this) _last) (JR.get-field f_height this))))))
                (begin
                (JR.send this jm_append_2 _x _y)
                (JR.set-field! f_vertex this #t)))
            (when (not _down)
                (begin
                (JR.set-field! f_drawing this #f)
                (JR.set-field! f_done this (>= (JR.toDouble (JR.get-field f_length this)) (JR.get-field f_minimumLength this)))
                (JR.set-field! f_vertex this #f))))))
        (jreturn #t))))
    (define/public (jm_condition_1 _type)
    (let ()
      (let/ec jreturn
        (when (JR.endsWith _type "::PathIsStarted")
            (begin
            (jreturn (JR.get-field f_start this))))
        (when (JR.endsWith _type "::VertexIsAdded")
            (begin
            (jreturn (JR.get-field f_vertex this))))
        (when (JR.endsWith _type "::PathIsDone")
            (begin
            (jreturn (JR.get-field f_done this))))
        (when (JR.endsWith _type "::IsDrawingPath")
            (begin
            (jreturn (JR.get-field f_drawing this))))
        (when (JR.endsWith _type "::PathIsLongEnough")
            (begin
            (jreturn (>= (JR.toDouble (JR.get-field f_length this)) (JR.get-field f_minimumLength this)))))
        (when (JR.endsWith _type "::HasIntersection")
            (begin
            (jreturn (JR.send this jm_crossed_0))))
        (jreturn #f))))
    (define/public (jm_crossed_0)
    (let ([_last JR.null][_ax JR.null][_ay JR.null][_dx JR.null][_dy JR.null][_ex JR.null][_ey JR.null][_divisor JR.null][_ux JR.null][_uy JR.null][_t JR.null][_u JR.null][_i JR.null])
      (let/ec jreturn
        (set! _last (JR.i32 (- (JR.get-field f_count this) 1)))
        (when (< _last 3)
            (begin
            (jreturn #f)))
        (set! _ax (vector-ref (JR.get-field f_x this) (JR.i32 (- _last 1))))
        (set! _ay (vector-ref (JR.get-field f_y this) (JR.i32 (- _last 1))))
        (set! _dx (- (vector-ref (JR.get-field f_x this) _last) _ax))
        (set! _dy (- (vector-ref (JR.get-field f_y this) _last) _ay))
        (begin
            (set! _i 1)
            (let/ec jbreak (let jloop () (when (< _i (JR.i32 (- _last 1)))
                (let/ec jcontinue
            (set! _ex (- (vector-ref (JR.get-field f_x this) _i) (vector-ref (JR.get-field f_x this) (JR.i32 (- _i 1)))))
            (set! _ey (- (vector-ref (JR.get-field f_y this) _i) (vector-ref (JR.get-field f_y this) (JR.i32 (- _i 1)))))
            (set! _divisor (- (* _dx _ey) (* _dy _ex)))
            (when (= _divisor 0.0)
                (begin
                (jcontinue (void))))
            (set! _ux (- (vector-ref (JR.get-field f_x this) (JR.i32 (- _i 1))) _ax))
            (set! _uy (- (vector-ref (JR.get-field f_y this) (JR.i32 (- _i 1))) _ay))
            (set! _t (JR.fdiv (- (* _ux _ey) (* _uy _ex)) _divisor))
            (set! _u (JR.fdiv (- (* _ux _dy) (* _uy _dx)) _divisor))
            (when (and (and (and (>= _t 0.0) (<= _t 1.0)) (>= _u 0.0)) (<= _u 1.0))
                (begin
                (JR.set-field! f_hitX this (+ _ax (* _t _dx)))
                (JR.set-field! f_hitY this (+ _ay (* _t _dy)))
                (jreturn #t))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_intersects_3 _field _x _y)
    (let ([_px JR.null][_py JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (<= _i (JR.get-field f_count this))
                (let/ec jcontinue
            (set! _px (if (= _i (JR.get-field f_count this)) _x (vector-ref (JR.get-field f_x this) _i)))
            (set! _py (if (= _i (JR.get-field f_count this)) _y (vector-ref (JR.get-field f_y this) _i)))
            (when (JR.send _field jm_contains_2 _px _py)
                (begin
                (JR.set-field! f_hitX this _px)
                (JR.set-field! f_hitY this _py)
                (jreturn #t))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn #f))))
    (define/public (jm_deposit_1 _field)
    (let ([_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 1)
            (let/ec jbreak (let jloop () (when (< _i (JR.get-field f_count this))
                (let/ec jcontinue
            (JR.send _field jm_stroke_7 (vector-ref (JR.get-field f_x this) (JR.i32 (- _i 1))) (vector-ref (JR.get-field f_y this) (JR.i32 (- _i 1))) (vector-ref (JR.get-field f_x this) _i) (vector-ref (JR.get-field f_y this) _i) 10 1.5 #f))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_display_3 _layer _x _y)
    (let ([_painter JR.null][_px JR.null][_py JR.null][_i JR.null])
      (let/ec jreturn
        (when (not (is-a? (JR.get-field f_primitiveDrawing _layer) (GDPrimitiveDrawing.jclassValue)))
            (begin
            (jreturn (void))))
        (set! _painter (JR.get-field f_primitiveDrawing _layer))
        (JR.send _painter jm_clearShapes_0)
        (when (not (JR.get-field f_drawing this))
            (begin
            (jreturn (void))))
        (begin
            (set! _i 1)
            (let/ec jbreak (let jloop () (when (<= _i (JR.get-field f_count this))
                (let/ec jcontinue
            (set! _px (if (= _i (JR.get-field f_count this)) _x (vector-ref (JR.get-field f_x this) _i)))
            (set! _py (if (= _i (JR.get-field f_count this)) _y (vector-ref (JR.get-field f_y this) _i)))
            (JR.send _painter jm_draw_6 #f (JR.i32 (- (JR.castIntegral 'INT (vector-ref (JR.get-field f_x this) (JR.i32 (- _i 1)))) (JR.send _layer jm_getXP_0))) (JR.i32 (- (JR.castIntegral 'INT (vector-ref (JR.get-field f_y this) (JR.i32 (- _i 1)))) (JR.send _layer jm_getYP_0))) (JR.i32 (- (JR.castIntegral 'INT _px) (JR.send _layer jm_getXP_0))) (JR.i32 (- (JR.castIntegral 'INT _py) (JR.send _layer jm_getYP_0))) 4))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))))
(define (GDFieldPath.jclassValue) GDFieldPath%)
(JR.registerType "GDFieldPath" GDFieldPath%)

(define (GDFieldPath.jinit_3 this _width _height _minimumLength)
    
    
    
    (set-field! f_x this (JR.newTypedArray #\D 0.0 32))
    (set-field! f_y this (JR.newTypedArray #\D 0.0 32))
    
    (set-field! f_frame this (JR.i32 (- 1)))
    
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this (max 1 _width))
        (JR.set-field! f_height this (max 1 _height))
        (JR.set-field! f_minimumLength this _minimumLength))))
(define (GDFieldPath.jnew_3 _width _height _minimumLength)
  (define this (new GDFieldPath% [jclass "GDFieldPath"]))
  (GDFieldPath.jinit_3 this _width _height _minimumLength)
  this)



