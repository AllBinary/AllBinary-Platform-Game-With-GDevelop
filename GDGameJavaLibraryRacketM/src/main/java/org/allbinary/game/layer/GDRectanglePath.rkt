#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

; Clockwise phase follows the four edge durations, with a movable origin. 
(define GDRectanglePath%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDRectanglePath")
    (field [f_left 0.0])
    (field [f_right 0.0])
    (field [f_top 0.0])
    (field [f_bottom 0.0])
    (field [f_horizontal 0.0])
    (field [f_vertical 0.0])
    (field [f_progress 0.0])
    (field [f_easing JR.null])
    (field [f_previousX 0])
    (field [f_previousY 0])
    (field [f_clockwise #f])
    (define/public (jm_duration_0)
    (let ()
      (let/ec jreturn
        (jreturn (* 2.0 (+ (JR.get-field f_horizontal this) (JR.get-field f_vertical this)))))))
    (define/public (jm_nearestCorner_2 _x _y)
    (let ([_rightSide JR.null][_bottomSide JR.null])
      (let/ec jreturn
        (set! _rightSide (< (abs (- (JR.get-field f_right this) _x)) (abs (- (JR.get-field f_left this) _x))))
        (set! _bottomSide (< (abs (- (JR.get-field f_bottom this) _y)) (abs (- (JR.get-field f_top this) _y))))
        (if _bottomSide
            (begin
            (JR.send this jm_corner_1 (if _rightSide "Bottom-right corner" "Bottom-left corner")))
            (begin
            (JR.send this jm_corner_1 (if _rightSide "Top-right corner" "Top-left corner")))))))
    (define/public (jm_corner_1 _corner)
    (let ()
      (let/ec jreturn
        (let ([jswitch _corner]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (JR.set-field! f_progress this (JR.fdiv (JR.get-field f_horizontal this) (JR.send this jm_duration_0)))
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
                (JR.set-field! f_progress this 0.5)
                (jbreak (void)) (jcase3))]
        [jcase3 (lambda () (void)
                (JR.set-field! f_progress this (+ 0.5 (JR.fdiv (JR.get-field f_horizontal this) (JR.send this jm_duration_0))))
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (JR.set-field! f_progress this 0.0))]) (cond
        [(or (equal? jswitch "Top-right corner")) (jcase1)]
        [(or (equal? jswitch "Bottom-right corner")) (jcase2)]
        [(or (equal? jswitch "Bottom-left corner")) (jcase3)] [else (jcase4)])))))))
    (define/public (jm_edge_0)
    (let ([_t JR.null])
      (let/ec jreturn
        (set! _t (* (JR.get-field f_progress this) (JR.send this jm_duration_0)))
        (when (< _t (JR.get-field f_horizontal this))
            (begin
            (jreturn 0)))
        (when (< _t (+ (JR.get-field f_horizontal this) (JR.get-field f_vertical this)))
            (begin
            (jreturn 1)))
        (when (< _t (+ (* 2.0 (JR.get-field f_horizontal this)) (JR.get-field f_vertical this)))
            (begin
            (jreturn 2)))
        (jreturn 3))))
    (define/public (jm_matches_1 _condition)
    (let ([_edge JR.null][_moving JR.null])
      (let/ec jreturn
        (set! _edge (JR.send this jm_edge_0))
        (set! _moving (remainder (JR.i32 (+ _edge (if (JR.get-field f_clockwise this) 0 2))) 4))
        (let ([jswitch _condition]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.get-field f_clockwise this)) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (= _moving 0)) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (= _moving 1)) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (= _moving 2)) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn (= _moving 3)) (jcase6))]
        [jcase6 (lambda () (void)
                (jreturn (= _edge 0)) (jcase7))]
        [jcase7 (lambda () (void)
                (jreturn (= _edge 1)) (jcase8))]
        [jcase8 (lambda () (void)
                (jreturn (= _edge 2)) (jcase9))]
        [jcase9 (lambda () (void)
                (jreturn (= _edge 3)) (jcase10))]
        [jcase10 (lambda () (void)
                (raise (JR.newException "IllegalArgumentException" _condition)))]) (cond
        [(or (equal? jswitch "IsMovingClockwise")) (jcase1)]
        [(or (equal? jswitch "IsMovingRight")) (jcase2)]
        [(or (equal? jswitch "IsMovingDown")) (jcase3)]
        [(or (equal? jswitch "IsMovingLeft")) (jcase4)]
        [(or (equal? jswitch "IsMovingUp")) (jcase5)]
        [(or (equal? jswitch "IsOnTop")) (jcase6)]
        [(or (equal? jswitch "IsOnRight")) (jcase7)]
        [(or (equal? jswitch "IsOnBottom")) (jcase8)]
        [(or (equal? jswitch "IsOnLeft")) (jcase9)] [else (jcase10)])))))))
    (define/public (jm_value_1 _property)
    (let ()
      (let/ec jreturn
        (let ([jswitch _property]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.get-field f_horizontal this)) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (JR.get-field f_vertical this)) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (JR.get-field f_left this)) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (JR.get-field f_right this)) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn (JR.get-field f_top this)) (jcase6))]
        [jcase6 (lambda () (void)
                (jreturn (JR.get-field f_bottom this)) (jcase7))]
        [jcase7 (lambda () (void)
                (jreturn (- (JR.get-field f_right this) (JR.get-field f_left this))) (jcase8))]
        [jcase8 (lambda () (void)
                (jreturn (- (JR.get-field f_bottom this) (JR.get-field f_top this))) (jcase9))]
        [jcase9 (lambda () (void)
                (jreturn (JR.send this jm_duration_0)) (jcase10))]
        [jcase10 (lambda () (void)
                (jreturn (* (JR.get-field f_progress this) (JR.send this jm_duration_0))) (jcase11))]
        [jcase11 (lambda () (void)
                (raise (JR.newException "IllegalArgumentException" _property)))]) (cond
        [(or (equal? jswitch "HorizontalEdgeDuration")) (jcase1)]
        [(or (equal? jswitch "VerticalEdgeDuration")) (jcase2)]
        [(or (equal? jswitch "Left")) (jcase3)]
        [(or (equal? jswitch "Right")) (jcase4)]
        [(or (equal? jswitch "Top")) (jcase5)]
        [(or (equal? jswitch "Bottom")) (jcase6)]
        [(or (equal? jswitch "Width")) (jcase7)]
        [(or (equal? jswitch "Height")) (jcase8)]
        [(or (equal? jswitch "LoopDuration")) (jcase9)]
        [(or (equal? jswitch "CurrentTime")) (jcase10)] [else (jcase11)])))))))
    (define/public (jm_toggle_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_clockwise this (not (JR.get-field f_clockwise this))))))
    (define/public (jm_set_2 _property _value)
    (let ()
      (let/ec jreturn
        (let ([jswitch _property]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (JR.set-field! f_left this _value)
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
                (JR.set-field! f_right this _value)
                (jbreak (void)) (jcase3))]
        [jcase3 (lambda () (void)
                (JR.set-field! f_top this _value)
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (JR.set-field! f_bottom this _value)
                (jbreak (void)) (jcase5))]
        [jcase5 (lambda () (void)
                (JR.set-field! f_horizontal this (max 0.001 _value))
                (jbreak (void)) (jcase6))]
        [jcase6 (lambda () (void)
                (JR.set-field! f_vertical this (max 0.001 _value))
                (jbreak (void)) (jcase7))]
        [jcase7 (lambda () (void)
                (raise (JR.newException "IllegalArgumentException" _property)))]) (cond
        [(or (equal? jswitch "SetLeft")) (jcase1)]
        [(or (equal? jswitch "SetRight")) (jcase2)]
        [(or (equal? jswitch "SetTop")) (jcase3)]
        [(or (equal? jswitch "SetBottom")) (jcase4)]
        [(or (equal? jswitch "SetHorizontalEdgeDuration")) (jcase5)]
        [(or (equal? jswitch "SetVerticalEdgeDuration")) (jcase6)] [else (jcase7)])))))))
    (define/public (jm_ease_1 _t)
    (let ([_s JR.null][_x JR.null])
      (let/ec jreturn
        (when (equal? "easeInOutSine" (JR.get-field f_easing this))
            (begin
            (jreturn (* (- 1.0 (cos (* (Math.jstatic_PI) _t))) 0.5))))
        (when (equal? "easeInOutBack" (JR.get-field f_easing this))
            (begin
            (set! _s (* 1.70158 1.525))
            (set! _x (if (< _t 0.5) (* 2.0 _t) (- (* 2.0 _t) 2.0)))
            (jreturn (if (< _t 0.5) (/ (* (* _x _x) (- (* (+ _s 1.0) _x) _s)) 2.0) (/ (+ (* (* _x _x) (+ (* (+ _s 1.0) _x) _s)) 2.0) 2.0)))))
        (when (equal? "easeInOutQuad" (JR.get-field f_easing this))
            (begin
            (jreturn (if (< _t 0.5) (* (* 2.0 _t) _t) (- 1.0 (* (* 2.0 (- 1.0 _t)) (- 1.0 _t)))))))
        (jreturn _t))))
    (define/public (jm_step_2 _layer _millis)
    (let ([_dx JR.null][_dy JR.null][_time JR.null][_edge JR.null][_x JR.null][_y JR.null][_width JR.null][_height JR.null])
      (let/ec jreturn
        (when (eq? this (GDRectanglePath.jstatic_EMPTY))
            (begin
            (jreturn (void))))
        (set! _dx (JR.i32 (- (JR.send _layer jm_getXP_0) (JR.get-field f_previousX this))))
        (set! _dy (JR.i32 (- (JR.send _layer jm_getYP_0) (JR.get-field f_previousY this))))
        (JR.update! (JR.get-field f_left this) jold (+ jold (JR.toDouble _dx)))
        (JR.update! (JR.get-field f_right this) jold (+ jold (JR.toDouble _dx)))
        (JR.update! (JR.get-field f_top this) jold (+ jold (JR.toDouble _dy)))
        (JR.update! (JR.get-field f_bottom this) jold (+ jold (JR.toDouble _dy)))
        (set! _time (* (JR.send this jm_duration_0) (JR.get-field f_progress this)))
        (set! _edge (JR.send this jm_edge_0))
        (set! _x (JR.get-field f_left this))
        (set! _y (JR.get-field f_top this))
        (set! _width (- (JR.get-field f_right this) (JR.get-field f_left this)))
        (set! _height (- (JR.get-field f_bottom this) (JR.get-field f_top this)))
        (let ([jswitch _edge]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (set! _x (+ _x (* _width (JR.send this jm_ease_1 (JR.fdiv _time (JR.get-field f_horizontal this))))))
                (jbreak (void)) (jcase2))]
        [jcase2 (lambda () (void)
                (set! _x (JR.get-field f_right this))
                (set! _y (+ _y (* _height (JR.send this jm_ease_1 (JR.fdiv (- _time (JR.get-field f_horizontal this)) (JR.get-field f_vertical this))))))
                (jbreak (void)) (jcase3))]
        [jcase3 (lambda () (void)
                (set! _y (JR.get-field f_bottom this))
                (set! _x (- (JR.get-field f_right this) (* _width (JR.send this jm_ease_1 (JR.fdiv (- (- _time (JR.get-field f_horizontal this)) (JR.get-field f_vertical this)) (JR.get-field f_horizontal this))))))
                (jbreak (void)) (jcase4))]
        [jcase4 (lambda () (void)
                (set! _y (- (JR.get-field f_bottom this) (* _height (JR.send this jm_ease_1 (JR.fdiv (- (- _time (* 2.0 (JR.get-field f_horizontal this))) (JR.get-field f_vertical this)) (JR.get-field f_vertical this))))))
                (jbreak (void)) (jcase5))]
        [jcase5 (lambda () (void)
                (raise (JR.newException "IllegalStateException")))]) (cond
        [(or (equal? jswitch 0)) (jcase1)]
        [(or (equal? jswitch 1)) (jcase2)]
        [(or (equal? jswitch 2)) (jcase3)]
        [(or (equal? jswitch 3)) (jcase4)] [else (jcase5)]))))
        (JR.set-field! f_previousX this (JR.castIntegral 'INT (JR.round JR.d2l _x)))
        (JR.set-field! f_previousY this (JR.castIntegral 'INT (JR.round JR.d2l _y)))
        (JR.send (JR.get-field f_gdObject _layer) jm_setX_1 (JR.get-field f_previousX this))
        (JR.send (JR.get-field f_gdObject _layer) jm_setY_1 (JR.get-field f_previousY this))
        (JR.send _layer jm_updatePosition_0)
        (JR.update! (JR.get-field f_progress this) jold (+ jold (JR.fdiv (JR.toDouble (JR.i64 (* (if (JR.get-field f_clockwise this) 1 (JR.i32 (- 1))) _millis))) (* 1000.0 (JR.send this jm_duration_0)))))
        (JR.update! (JR.get-field f_progress this) jold (- jold (floor (JR.get-field f_progress this)))))))))
(define (GDRectanglePath.jclassValue) GDRectanglePath%)
(JR.registerType "GDRectanglePath" GDRectanglePath%)

(define GDRectanglePath.jcell_EMPTY 'jnone)
(define (GDRectanglePath.jstatic_EMPTY)
  (when (eq? GDRectanglePath.jcell_EMPTY 'jnone) (set! GDRectanglePath.jcell_EMPTY (GDRectanglePath.jnew_0)))
  GDRectanglePath.jcell_EMPTY)
(define (GDRectanglePath.jsetstatic_EMPTY value) (set! GDRectanglePath.jcell_EMPTY value))

(define (GDRectanglePath.jinit_0 this)
    
    
    
    
    
    
    
    (set-field! f_easing this "")
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (GDRectanglePath.jnew_0)
  (define this (new GDRectanglePath% [jclass "GDRectanglePath"]))
  (GDRectanglePath.jinit_0 this)
  this)

(define (GDRectanglePath.jinit_8 this _layer _width _height _horizontal _vertical _clockwise _corner _easing)
    
    
    
    
    
    
    
    (set-field! f_easing this "")
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_previousX this (JR.send _layer jm_getXP_0))
        (JR.set-field! f_previousY this (JR.send _layer jm_getYP_0))
        (JR.set-field! f_left this (JR.i32 (- (JR.get-field f_previousX this) (if (JR.contains _corner "right") _width (JR.toDouble 0)))))
        (JR.set-field! f_top this (JR.i32 (- (JR.get-field f_previousY this) (if (JR.startsWith _corner "Bottom") _height (JR.toDouble 0)))))
        (JR.set-field! f_right this (+ (JR.get-field f_left this) _width))
        (JR.set-field! f_bottom this (+ (JR.get-field f_top this) _height))
        (JR.set-field! f_horizontal this (max 0.001 _horizontal))
        (JR.set-field! f_vertical this (max 0.001 _vertical))
        (JR.set-field! f_clockwise this _clockwise)
        (JR.set-field! f_easing this _easing)
        (JR.send this jm_corner_1 _corner))))
(define (GDRectanglePath.jnew_8 _layer _width _height _horizontal _vertical _clockwise _corner _easing)
  (define this (new GDRectanglePath% [jclass "GDRectanglePath"]))
  (GDRectanglePath.jinit_8 this _layer _width _height _horizontal _vertical _clockwise _corner _easing)
  this)



