#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Random.rkt")
(provide (all-defined-out))

; Scene-local 2D simplex noise for procedural terrain expressions. 
(define GDNoise2D%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDNoise2D")
    (field [f_permutation JR.null])
    (field [f_seed 0])
    (define/public (jm_seed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_seed this)))))
    (define/public (jm_setSeed_1 _seed)
    (let ([_random JR.null][_j JR.null][_i JR.null])
      (let/ec jreturn
        (JR.set-field! f_seed this _seed)
        (set! _random (Random.jnew_1 _seed))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_permutation this)))
                (let/ec jcontinue
            (set! _j (JR.send _random jm_nextInt_1 (JR.i32 (+ _i 1))))
            (vector-set! (JR.get-field f_permutation this) _i (vector-ref (JR.get-field f_permutation this) _j))
            (vector-set! (JR.get-field f_permutation this) _j _i))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_contribution_4 _i _j _x _y)
    (let ([_weight JR.null][_gradient JR.null][_square JR.null])
      (let/ec jreturn
        (set! _weight (- (- 0.5 (* _x _x)) (* _y _y)))
        (when (<= _weight 0.0)
            (begin
            (jreturn 0.0)))
        (set! _gradient (JR.irem (vector-ref (JR.get-field f_permutation this) (bitwise-and (JR.i32 (+ _i (vector-ref (JR.get-field f_permutation this) (bitwise-and _j 255)))) 255)) (JR.length (GDNoise2D.jstatic_X))))
        (set! _square (* _weight _weight))
        (jreturn (* (* _square _square) (JR.i32 (+ (* _x (vector-ref (GDNoise2D.jstatic_X) _gradient)) (* _y (vector-ref (GDNoise2D.jstatic_Y) _gradient)))))))))
    (define/public (jm_value_2 _x _y)
    (let ([_skew JR.null][_i JR.null][_j JR.null][_unskew JR.null][_a JR.null][_b JR.null][_stepX JR.null][_stepY JR.null][_far JR.null][_total JR.null])
      (let/ec jreturn
        (set! _skew (* (+ _x _y) (GDNoise2D.jstatic_SKEW)))
        (set! _i (JR.castIntegral 'INT (floor (+ _x _skew))))
        (set! _j (JR.castIntegral 'INT (floor (+ _y _skew))))
        (set! _unskew (* (JR.toDouble (JR.i32 (+ _i _j))) (GDNoise2D.jstatic_UNSKEW)))
        (set! _a (+ (- _x (JR.toDouble _i)) _unskew))
        (set! _b (+ (- _y (JR.toDouble _j)) _unskew))
        (set! _stepX (if (> _a _b) 1 0))
        (set! _stepY (JR.i32 (- 1 _stepX)))
        (set! _far (- (* 2.0 (GDNoise2D.jstatic_UNSKEW)) 1.0))
        (set! _total (+ (+ (JR.send this jm_contribution_4 _i _j _a _b) (JR.send this jm_contribution_4 (JR.i32 (+ _i _stepX)) (JR.i32 (+ _j _stepY)) (+ (- _a (JR.toDouble _stepX)) (GDNoise2D.jstatic_UNSKEW)) (+ (- _b (JR.toDouble _stepY)) (GDNoise2D.jstatic_UNSKEW)))) (JR.send this jm_contribution_4 (JR.i32 (+ _i 1)) (JR.i32 (+ _j 1)) (+ _a _far) (+ _b _far))))
        (jreturn (max (- 1.0) (min 1.0 (* 70.0 _total)))))))))
(define (GDNoise2D.jclassValue) GDNoise2D%)
(JR.registerType "GDNoise2D" GDNoise2D%)

(define GDNoise2D.jcell_SKEW 'jnone)
(define (GDNoise2D.jstatic_SKEW)
  (when (eq? GDNoise2D.jcell_SKEW 'jnone) (set! GDNoise2D.jcell_SKEW (/ (- (sqrt 3) 1.0) 2.0)))
  GDNoise2D.jcell_SKEW)
(define (GDNoise2D.jsetstatic_SKEW value) (set! GDNoise2D.jcell_SKEW value))

(define GDNoise2D.jcell_UNSKEW 'jnone)
(define (GDNoise2D.jstatic_UNSKEW)
  (when (eq? GDNoise2D.jcell_UNSKEW 'jnone) (set! GDNoise2D.jcell_UNSKEW (/ (- 3.0 (sqrt 3)) 6.0)))
  GDNoise2D.jcell_UNSKEW)
(define (GDNoise2D.jsetstatic_UNSKEW value) (set! GDNoise2D.jcell_UNSKEW value))

(define GDNoise2D.jcell_X 'jnone)
(define (GDNoise2D.jstatic_X)
  (when (eq? GDNoise2D.jcell_X 'jnone) (set! GDNoise2D.jcell_X (JR.typedArray #\I (vector 1 (JR.i32 (- 1)) 1 (JR.i32 (- 1)) 1 (JR.i32 (- 1)) 1 (JR.i32 (- 1)) 0 0 0 0))))
  GDNoise2D.jcell_X)
(define (GDNoise2D.jsetstatic_X value) (set! GDNoise2D.jcell_X value))

(define GDNoise2D.jcell_Y 'jnone)
(define (GDNoise2D.jstatic_Y)
  (when (eq? GDNoise2D.jcell_Y 'jnone) (set! GDNoise2D.jcell_Y (JR.typedArray #\I (vector 1 1 (JR.i32 (- 1)) (JR.i32 (- 1)) 0 0 0 0 1 (JR.i32 (- 1)) 1 (JR.i32 (- 1))))))
  GDNoise2D.jcell_Y)
(define (GDNoise2D.jsetstatic_Y value) (set! GDNoise2D.jcell_Y value))

(define (GDNoise2D.jinit_0 this)
    (set-field! f_permutation this (JR.newTypedArray #\I 0 256))
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setSeed_1 0))))
(define (GDNoise2D.jnew_0)
  (define this (new GDNoise2D% [jclass "GDNoise2D"]))
  (GDNoise2D.jinit_0 this)
  this)



