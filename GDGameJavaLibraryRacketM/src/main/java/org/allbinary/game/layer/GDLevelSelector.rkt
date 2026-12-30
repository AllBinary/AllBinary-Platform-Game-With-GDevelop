#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Graphics.rkt" (Graphics.jstatic_TOP Graphics.jstatic_LEFT)])
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jm_load_1)])
(provide (all-defined-out))

; Grid and map buttons use the authored tile order, including snake layouts. 
(define GDLevelSelector%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDLevelSelector")
    (field [f_positions JR.null])
    (field [f_total 0])
    (field [f_slots 0])
    (field [f_atlas JR.null])
    (field [f_showStars #f])
    (field [f_stars JR.null])
    (field [f_unlocked 0])
    (field [f_chosen 0])
    (field [f_page 0])
    (define/public (jm_setStars_1 _values)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_stars this _values))))
    (define/public (jm_goToLevel_1 _level)
    (let ()
      (let/ec jreturn
        (when (> (JR.get-field f_slots this) 0)
            (begin
            (JR.set-field! f_page this (JR.idiv (max 0 (JR.i32 (- (min _level (JR.get-field f_total this)) 1))) (JR.get-field f_slots this))))))))
    (define/public (jm_click_2 _x _y)
    (let ([_dx JR.null][_dy JR.null][_size JR.null][_level JR.null][_i JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.i32 (+ (JR.get-field f_slots this) 2)))
                (let/ec jcontinue
            (set! _dx (JR.i32 (- _x (vector-ref (JR.get-field f_positions this) (JR.i32 (* _i 2))))))
            (set! _dy (JR.i32 (- _y (vector-ref (JR.get-field f_positions this) (JR.i32 (+ (JR.i32 (* _i 2)) 1))))))
            (set! _size (if (< _i (JR.get-field f_slots this)) 96 64))
            (when (or (or (or (< _dx 0) (< _dy 0)) (>= _dx _size)) (>= _dy _size))
                (begin
                (jcontinue (void))))
            (if (= _i (JR.get-field f_slots this))
                (begin
                (JR.set-field! f_page this (max 0 (JR.i32 (- (JR.get-field f_page this) 1)))))
                (if (> _i (JR.get-field f_slots this))
                (begin
                (when (< (JR.i32 (* (JR.i32 (+ (JR.get-field f_page this) 1)) (JR.get-field f_slots this))) (JR.get-field f_total this))
                    (begin
                    (JR.update! (JR.get-field f_page this) jold (JR.i32 (+ jold 1))))))
                (begin
                (set! _level (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.get-field f_page this) (JR.get-field f_slots this))) _i)) 1)))
                (when (and (<= _level (JR.get-field f_unlocked this)) (<= _level (JR.get-field f_total this)))
                    (begin
                    (JR.set-field! f_chosen this _level))))))
            (jreturn (void)))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_region_6 _graphics _index _width _height _x _y)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawRegion_9 (vector-ref (JR.get-field f_atlas this) 0) (JR.i32 (* (remainder _index 10) 96)) (JR.i32 (* (JR.idiv _index 10) 96)) _width _height 0 _x _y (bitwise-ior (Graphics.jstatic_TOP) (Graphics.jstatic_LEFT))))))
    (define/public (jm_paint_3 _graphics _x _y)
    (let ([_level JR.null][_left JR.null][_top JR.null][_score JR.null][_i JR.null][_offset JR.null])
      (let/ec jreturn
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.get-field f_slots this))
                (let/ec jcontinue
            (set! _level (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.get-field f_page this) (JR.get-field f_slots this))) _i)) 1)))
            (when (> _level (JR.get-field f_total this))
                (begin
                (jbreak (void))))
            (set! _left (JR.i32 (+ _x (vector-ref (JR.get-field f_positions this) (JR.i32 (* 2 _i))))))
            (set! _top (JR.i32 (+ _y (vector-ref (JR.get-field f_positions this) (JR.i32 (+ (JR.i32 (* 2 _i)) 1))))))
            (JR.send this jm_region_6 _graphics (if (<= _level (JR.get-field f_unlocked this)) _level 0) 96 96 _left _top)
            (when (JR.get-field f_showStars this)
                (begin
                (set! _score (if (and (<= _level (JR.length (JR.get-field f_stars this))) (real? (vector-ref (JR.get-field f_stars this) (JR.i32 (- _level 1))))) (JR.i32 (JR.toIntegral (vector-ref (JR.get-field f_stars this) (JR.i32 (- _level 1))))) 0))
                (JR.send this jm_region_6 _graphics (JR.i32 (+ (JR.i32 (+ (JR.get-field f_total this) 1)) (max 0 (min 3 _score)))) 91 35 (JR.i32 (+ _left 2)) (JR.i32 (+ _top 98))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (when (> (JR.get-field f_total this) (JR.get-field f_slots this))
            (begin
            (JR.send this jm_region_6 _graphics (JR.i32 (+ (JR.i32 (+ (JR.get-field f_total this) 7)) (JR.get-field f_page this))) 96 40 (JR.i32 (+ _x (vector-ref (JR.get-field f_positions this) (JR.i32 (- (JR.length (JR.get-field f_positions this)) 2))))) (JR.i32 (+ _y (vector-ref (JR.get-field f_positions this) (JR.i32 (- (JR.length (JR.get-field f_positions this)) 1))))))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i 2)
                    (let/ec jcontinue
                (set! _offset (JR.i32 (* 2 (JR.i32 (+ (JR.get-field f_slots this) _i)))))
                (JR.send this jm_region_6 _graphics (JR.i32 (+ (JR.i32 (+ (JR.get-field f_total this) 5)) _i)) 64 64 (JR.i32 (+ _x (vector-ref (JR.get-field f_positions this) _offset))) (JR.i32 (+ _y (vector-ref (JR.get-field f_positions this) (JR.i32 (+ _offset 1)))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop))))))))))))
(define (GDLevelSelector.jclassValue) GDLevelSelector%)
(JR.registerType "GDLevelSelector" GDLevelSelector%)

(define GDLevelSelector.jcell_NONE 'jnone)
(define (GDLevelSelector.jstatic_NONE)
  (when (eq? GDLevelSelector.jcell_NONE 'jnone) (set! GDLevelSelector.jcell_NONE (GDLevelSelector.jnew_0)))
  GDLevelSelector.jcell_NONE)
(define (GDLevelSelector.jsetstatic_NONE value) (set! GDLevelSelector.jcell_NONE value))

(define (GDLevelSelector.jinit_0 this)
    
    
    
    
    
    (set-field! f_stars this (JR.newArray JR.null 0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_positions this (JR.newTypedArray #\I 0 0))
        (JR.set-field! f_total this 0)
        (JR.set-field! f_slots this 0)
        (JR.set-field! f_atlas this (JR.newArray JR.null 0))
        (JR.set-field! f_showStars this #f))))
(define (GDLevelSelector.jnew_0)
  (define this (new GDLevelSelector% [jclass "GDLevelSelector"]))
  (GDLevelSelector.jinit_0 this)
  this)

(define (GDLevelSelector.jinit_5 this _resource _count _available _showStars _positions)
    
    
    
    
    
    (set-field! f_stars this (JR.newArray JR.null 0))
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_positions this _positions)
        (JR.set-field! f_total this _count)
        (JR.set-field! f_unlocked this _available)
        (JR.set-field! f_slots this (JR.i32 (- (JR.idiv (JR.length _positions) 2) 3)))
        (JR.set-field! f_showStars this _showStars)
        (JR.set-field! f_atlas this (vector (GDWorldImage.jm_load_1 _resource))))))
(define (GDLevelSelector.jnew_5 _resource _count _available _showStars _positions)
  (define this (new GDLevelSelector% [jclass "GDLevelSelector"]))
  (GDLevelSelector.jinit_5 this _resource _count _available _showStars _positions)
  this)



