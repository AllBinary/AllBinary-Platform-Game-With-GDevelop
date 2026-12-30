#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/WeakHashMap.rkt"
  "../../../../java/lang/Character.rkt"
  "../../../../java/lang/Double.rkt")
(provide (all-defined-out))

; Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
(define GDCurvePath%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDCurvePath")
    (field [f_paths JR.null])
    (field [f_motions JR.null])
    (define/public (jm_create_2 _name _svg)
    (let ([_track JR.null])
      (let/ec jreturn
        (set! _track (GDCurvePath_Track.jnew_0))
        (JR.send _track jm_parse_1 _svg)
        (JR.send (JR.get-field f_paths this) jm_put_2 _name _track))))
    (define/public (jm_endpoint_2 _name _horizontal)
    (let ([_track JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_paths this) jm_containsKey_1 _name))
            (begin
            (jreturn 0.0)))
        (set! _track (JR.send (JR.get-field f_paths this) jm_get_1 _name))
        (jreturn (if _horizontal (JR.get-field f_x _track) (JR.get-field f_y _track))))))
    (define/public (jm_scale_3 _name _x _y)
    (let ([_result JR.null][_point JR.null])
      (let/ec jreturn
        (set! _result (GDCurvePath_Track.jnew_0))
        (let/ec jbreak (JR.forEach (JR.get-field f_points (JR.send (JR.get-field f_paths this) jm_get_1 _name)) (lambda (_point)
                (let/ec jcontinue
            (JR.send _result jm_add_2 (* _x (vector-ref _point 0)) (* _y (vector-ref _point 1)))))))
        (JR.send (JR.get-field f_paths this) jm_put_2 _name _result))))
    (define/public (jm_assign_3 _owner _name _repeat)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_motions this) jm_put_2 _owner (GDCurvePath_Motion.jnew_3 (JR.send (JR.get-field f_paths this) jm_get_1 _name) _owner _repeat)))))
    (define/public (jm_position_2 _owner _offset)
    (let ()
      (let/ec jreturn
        (when (JR.send (JR.get-field f_motions this) jm_containsKey_1 _owner)
            (begin
            (JR.set-field! f_offset (JR.send (JR.get-field f_motions this) jm_get_1 _owner) _offset))))))
    (define/public (jm_accelerate_3 _owner _target _amount)
    (let ([_motion JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 _owner))
            (begin
            (jreturn (void))))
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 _owner))
        (JR.set-field! f_target _motion _target)
        (JR.set-field! f_acceleration _motion (abs _amount)))))
    (define/public (jm_speed_1 _owner)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send (JR.get-field f_motions this) jm_containsKey_1 _owner) (JR.get-field f_speed (JR.send (JR.get-field f_motions this) jm_get_1 _owner)) 0)))))
    (define/public (jm_angle_1 _owner)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send (JR.get-field f_motions this) jm_containsKey_1 _owner) (JR.get-field f_angle (JR.send (JR.get-field f_motions this) jm_get_1 _owner)) 0)))))
    (define/public (jm_step_2 _layer _delta)
    (let ([_motion JR.null][_change JR.null][_track JR.null][_high JR.null][_low JR.null][_middle JR.null][_a JR.null][_b JR.null][_t JR.null])
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 _layer))
            (begin
            (jreturn (void))))
        (set! _motion (JR.send (JR.get-field f_motions this) jm_get_1 _layer))
        (set! _change (/ (* (JR.get-field f_acceleration _motion) _delta) 1000.0))
        (JR.update! (JR.get-field f_speed _motion) jold (+ jold (max (- _change) (min _change (- (JR.get-field f_target _motion) (JR.get-field f_speed _motion))))))
        (set! _track (JR.get-field f_track _motion))
        (JR.update! (JR.get-field f_offset _motion) jold (+ jold (/ (* (JR.get-field f_speed _motion) _delta) 1000.0)))
        (if (JR.get-field f_repeat _motion)
            (begin
            (JR.update! (JR.get-field f_offset _motion) jold (- jold (* (floor (JR.fdiv (JR.get-field f_offset _motion) (JR.length _track))) (JR.toDouble (JR.length _track))))))
            (begin
            (JR.set-field! f_offset _motion (max 0 (min (JR.length _track) (JR.get-field f_offset _motion))))))
        (set! _high (JR.i32 (- (JR.send (JR.get-field f_points _track) jm_size_0) 1)))
        (set! _low 0)
        (let/ec jbreak (let jloop () (when (> (JR.i32 (- _high _low)) 1)
                (let/ec jcontinue
            (set! _middle (JR.idiv (JR.i32 (+ _high _low)) 2))
            (if (< (vector-ref (JR.send (JR.get-field f_points _track) jm_get_1 _middle) 2) (JR.get-field f_offset _motion))
                (begin
                (set! _low _middle))
                (begin
                (set! _high _middle)))) (jloop))))
        (set! _a (JR.send (JR.get-field f_points _track) jm_get_1 _low))
        (set! _b (JR.send (JR.get-field f_points _track) jm_get_1 _high))
        (set! _t (JR.idiv (- (JR.get-field f_offset _motion) (vector-ref _a 2)) (max 0.000001 (- (vector-ref _b 2) (vector-ref _a 2)))))
        (JR.set-field! f_angle _motion (+ (toDegrees (atan2 (- (vector-ref _b 1) (vector-ref _a 1)) (- (vector-ref _b 0) (vector-ref _a 0)))) (JR.toDouble (if (< (JR.get-field f_speed _motion) 0) 180 0))))
        (when (< (JR.get-field f_angle _motion) 0)
            (begin
            (JR.update! (JR.get-field f_angle _motion) jold (+ jold 360.0))))
        (JR.send (JR.get-field f_gdObject _layer) jm_setX_1 (JR.castIntegral 'INT (JR.round JR.d2i (+ (+ (JR.get-field f_x _motion) (vector-ref _a 0)) (* (- (vector-ref _b 0) (vector-ref _a 0)) _t)))))
        (JR.send (JR.get-field f_gdObject _layer) jm_setY_1 (JR.castIntegral 'INT (JR.round JR.d2i (+ (+ (JR.get-field f_y _motion) (vector-ref _a 1)) (* (- (vector-ref _b 1) (vector-ref _a 1)) _t)))))
        (JR.send _layer jm_updatePosition_0))))))
(define (GDCurvePath.jclassValue) GDCurvePath%)
(JR.registerType "GDCurvePath" GDCurvePath%)

(define (GDCurvePath.jinit_0 this)
    (set-field! f_paths this (HashMap.jnew_0))
    (set-field! f_motions this (WeakHashMap.jnew_0))
  (void))
(define (GDCurvePath.jnew_0)
  (define this (new GDCurvePath% [jclass "GDCurvePath"]))
  (GDCurvePath.jinit_0 this)
  this)

(define GDCurvePath_Track%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDCurvePath_Track")
    (field [f_points JR.null])
    (field [f_length 0.0])
    (field [f_x 0.0])
    (field [f_y 0.0])
    (field [f_cx 0.0])
    (field [f_cy 0.0])
    (define/public (jm_add_2 _x _y)
    (let ()
      (let/ec jreturn
            (when (not (JR.send (JR.get-field f_points this) jm_isEmpty_0))
                (begin
                (JR.update! (JR.get-field f_length this) jold (JR.d2i (+ jold (hypot (- _x (JR.get-field f_x this)) (- _y (JR.get-field f_y this))))))))
            (JR.set-field! f_x this _x)
            (JR.set-field! f_y this _y)
            (JR.send (JR.get-field f_points this) jm_add_1 (JR.typedArray #\D (vector _x _y (JR.toDouble (JR.get-field f_length this))))))))
    (define/public (jm_cubic_6 _a _b _c _d _e _f)
    (let ([_startX JR.null][_startY JR.null][_t JR.null][_u JR.null][_i JR.null])
      (let/ec jreturn
            (set! _startX (JR.get-field f_x this))
            (set! _startY (JR.get-field f_y this))
            (begin
                (set! _i 1)
                (let/ec jbreak (let jloop () (when (<= _i 48)
                    (let/ec jcontinue
                (set! _t (/ (JR.toDouble _i) 48.0))
                (set! _u (- 1.0 _t))
                (JR.send this jm_add_2 (+ (+ (+ (* (* (* _u _u) _u) _startX) (* (* (* (* 3.0 _u) _u) _t) _a)) (* (* (* (* 3.0 _u) _t) _t) _c)) (* (* (* _t _t) _t) _e)) (+ (+ (+ (* (* (* _u _u) _u) _startY) (* (* (* (* 3.0 _u) _u) _t) _b)) (* (* (* (* 3.0 _u) _t) _t) _d)) (* (* (* _t _t) _t) _f))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (JR.set-field! f_cx this _c)
            (JR.set-field! f_cy this _d))))
    (define/public (jm_parse_1 _svg)
    (let ([_index JR.null][_mode JR.null][_values JR.null][_count JR.null][_first JR.null][_start JR.null][_base JR.null])
      (let/ec jreturn
            (set! _index 0)
            (set! _mode (char->integer #\M))
            (set! _values (JR.newTypedArray #\D 0.0 6))
            (set! _count 0)
            (let/ec jbreak (let jloop () (when (< _index (string-length _svg))
                    (let/ec jcontinue
                (set! _first (JR.charAt _svg _index))
                (when (or (Character.jm_isWhitespace_1 _first) (= _first (char->integer #\,)))
                    (begin
                    (set! _index (JR.i32 (+ _index 1)))
                    (jcontinue (void))))
                (when (Character.jm_isLetter_1 _first)
                    (begin
                    (set! _mode _first)
                    (set! _index (JR.i32 (+ _index 1)))
                    (when (or (= _mode (char->integer #\z)) (= _mode (char->integer #\Z)))
                        (begin
                        (JR.send this jm_add_2 (vector-ref (JR.send (JR.get-field f_points this) jm_get_1 0) 0) (vector-ref (JR.send (JR.get-field f_points this) jm_get_1 0) 1))))
                    (jcontinue (void))))
                (set! _start _index)
                (when (or (= _first (char->integer #\-)) (= _first (char->integer #\+)))
                    (begin
                    (set! _index (JR.i32 (+ _index 1)))))
                (let/ec jbreak (let jloop () (when (and (< _index (string-length _svg)) (Character.jm_isDigit_1 (JR.charAt _svg _index)))
                        (let/ec jcontinue
                    (set! _index (JR.i32 (+ _index 1)))) (jloop))))
                (when (and (< _index (string-length _svg)) (eq? (JR.charAt _svg _index) (char->integer #\.)))
                    (begin
                    (set! _index (JR.i32 (+ _index 1)))
                    (let/ec jbreak (let jloop () (when (and (< _index (string-length _svg)) (Character.jm_isDigit_1 (JR.charAt _svg _index)))
                            (let/ec jcontinue
                        (set! _index (JR.i32 (+ _index 1)))) (jloop))))))
                (set! _base (if (Character.jm_isLowerCase_1 _mode) (if (= (remainder _count 2) 0) (JR.get-field f_x this) (JR.get-field f_y this)) (JR.toDouble 0)))
                (vector-set! _values (let ([jvalue _count]) (set! _count (JR.i32 (+ _count 1))) jvalue) (+ _base (Double.jm_parseDouble_1 (JR.substring _svg _start _index))))
                (let ([jswitch (Character.jm_toUpperCase_1 _mode)]) (let/ec jbreak (letrec (
                [jcase1 (lambda () (void)
                    (void) (jcase2))]
                [jcase2 (lambda () (void)
                        (when (= _count 2)
                            (begin
                            (JR.send this jm_add_2 (vector-ref _values 0) (vector-ref _values 1))
                            (set! _count 0)))
                        (jbreak (void)) (jcase3))]
                [jcase3 (lambda () (void)
                        (when (= _count 6)
                            (begin
                            (JR.send this jm_cubic_6 (vector-ref _values 0) (vector-ref _values 1) (vector-ref _values 2) (vector-ref _values 3) (vector-ref _values 4) (vector-ref _values 5))
                            (set! _count 0)))
                        (jbreak (void)) (jcase4))]
                [jcase4 (lambda () (void)
                        (when (= _count 4)
                            (begin
                            (JR.send this jm_cubic_6 (- (* 2.0 (JR.get-field f_x this)) (JR.get-field f_cx this)) (- (* 2.0 (JR.get-field f_y this)) (JR.get-field f_cy this)) (vector-ref _values 0) (vector-ref _values 1) (vector-ref _values 2) (vector-ref _values 3))
                            (set! _count 0)))
                        (jbreak (void)) (jcase5))]
                [jcase5 (lambda () (void)
                        (raise (JR.newException "IllegalArgumentException" (JR.concat "Unsupported SVG command " (JR.charString _mode)))))]) (cond
                [(or (equal? jswitch (char->integer #\M))) (jcase1)]
                [(or (equal? jswitch (char->integer #\L))) (jcase2)]
                [(or (equal? jswitch (char->integer #\C))) (jcase3)]
                [(or (equal? jswitch (char->integer #\S))) (jcase4)] [else (jcase5)]))))) (jloop))))
            (when (or (not (= _count 0)) (= (JR.get-field f_length this) 0))
                (begin
                (raise (JR.newException "IllegalArgumentException" "Incomplete SVG path")))))))))
(define (GDCurvePath_Track.jclassValue) GDCurvePath_Track%)
(JR.registerType "GDCurvePath_Track" GDCurvePath_Track%)

(define (GDCurvePath_Track.jinit_0 this)
        (set-field! f_points this (ArrayList.jnew_0))
        
        
        
        
        
  (void))
(define (GDCurvePath_Track.jnew_0)
  (define this (new GDCurvePath_Track% [jclass "GDCurvePath_Track"]))
  (GDCurvePath_Track.jinit_0 this)
  this)


(define GDCurvePath_Motion%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDCurvePath_Motion")
    (field [f_track JR.null])
    (field [f_x 0.0])
    (field [f_y 0.0])
    (field [f_repeat #f])
    (field [f_speed 0.0])
    (field [f_target 0.0])
    (field [f_acceleration 0.0])
    (field [f_offset 0.0])
    (field [f_angle 0.0])))
(define (GDCurvePath_Motion.jclassValue) GDCurvePath_Motion%)
(JR.registerType "GDCurvePath_Motion" GDCurvePath_Motion%)

(define (GDCurvePath_Motion.jinit_3 this _track _layer _repeat)
        
        
        
        
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_track this _track)
            (JR.set-field! f_x this (JR.i32 (- (JR.send _layer jm_getXP_0) (vector-ref (JR.send (JR.get-field f_points _track) jm_get_1 0) 0))))
            (JR.set-field! f_y this (JR.i32 (- (JR.send _layer jm_getYP_0) (vector-ref (JR.send (JR.get-field f_points _track) jm_get_1 0) 1))))
            (JR.set-field! f_repeat this _repeat))))
(define (GDCurvePath_Motion.jnew_3 _track _layer _repeat)
  (define this (new GDCurvePath_Motion% [jclass "GDCurvePath_Motion"]))
  (GDCurvePath_Motion.jinit_3 this _track _layer _repeat)
  this)




