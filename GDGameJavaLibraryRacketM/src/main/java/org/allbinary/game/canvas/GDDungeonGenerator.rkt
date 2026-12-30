#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/Random.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../org/allbinary/game/layout/GDObject.rkt" (GDObject.jstatic_NO_SHARED_FRAME)])
(lazy-require ["./GDInstructionOperands.rkt" (GDInstructionOperands.jm_unquote_1)])
(provide (all-defined-out))

; Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
(define GDDungeonGenerator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDDungeonGenerator")
    (field [f_random JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_tiles JR.null])
    (field [f_rooms JR.null])
    (field [f_steps 0])
    (field [f_restarts 0])
    (define/public (jm_range_2 _min _max)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (+ _min (JR.send (JR.get-field f_random this) jm_nextInt_1 (max 1 (JR.i32 (+ (JR.i32 (- _max _min)) 1))))))))))
    (define/public (jm_free_4 _x _y _w _h)
    (let ([_col JR.null][_row JR.null])
      (let/ec jreturn
        (begin
            (set! _row (JR.i32 (- _y 1)))
            (let/ec jbreak (let jloop () (when (<= _row (JR.i32 (+ _y _h)))
                (let/ec jcontinue
            (begin
                (set! _col (JR.i32 (- _x 1)))
                (let/ec jbreak (let jloop () (when (<= _col (JR.i32 (+ _x _w)))
                    (let/ec jcontinue
                (when (not (= (vector-ref (JR.get-field f_tiles this) (JR.i32 (+ (JR.i32 (* _row (JR.get-field f_width this))) _col))) 0))
                    (begin
                    (jreturn #f))))
                    (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                (set! _row (JR.i32 (+ _row 1))) (jloop)))))
        (jreturn #t))))
    (define/public (jm_rooms_9 _count _minW _maxW _minH _maxH _attempts _thickness _loop _extra)
    (let ([_w JR.null][_h JR.null][_x JR.null][_y JR.null][_col JR.null][_row JR.null][_attempt JR.null][_size JR.null][_i JR.null][_start JR.null])
      (let/ec jreturn
        (when (or (> _minW (JR.i32 (- (JR.get-field f_width this) 2))) (> _minH (JR.i32 (- (JR.get-field f_height this) 2))))
            (begin
            (jreturn (void))))
        (begin
            (set! _attempt 0)
            (let/ec jbreak (let jloop () (when (and (< _attempt _attempts) (< (JR.send (JR.get-field f_rooms this) jm_size_0) _count))
                (let/ec jcontinue
            (set! _w (JR.send this jm_range_2 (max 1 _minW) (min (JR.i32 (- (JR.get-field f_width this) 2)) _maxW)))
            (set! _h (JR.send this jm_range_2 (max 1 _minH) (min (JR.i32 (- (JR.get-field f_height this) 2)) _maxH)))
            (set! _x (JR.send this jm_range_2 1 (JR.i32 (- (JR.i32 (- (JR.get-field f_width this) _w)) 1))))
            (set! _y (JR.send this jm_range_2 1 (JR.i32 (- (JR.i32 (- (JR.get-field f_height this) _h)) 1))))
            (when (not (JR.send this jm_free_4 _x _y _w _h))
                (begin
                (jcontinue (void))))
            (JR.send (JR.get-field f_rooms this) jm_add_1 (JR.typedArray #\I (vector _x _y _w _h)))
            (begin
                (set! _row _y)
                (let/ec jbreak (let jloop () (when (< _row (JR.i32 (+ _y _h)))
                    (let/ec jcontinue
                (begin
                    (set! _col _x)
                    (let/ec jbreak (let jloop () (when (< _col (JR.i32 (+ _x _w)))
                        (let/ec jcontinue
                    (vector-set! (JR.get-field f_tiles this) (JR.i32 (+ (JR.i32 (* _row (JR.get-field f_width this))) _col)) (JR.send (JR.get-field f_rooms this) jm_size_0)))
                        (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                    (set! _row (JR.i32 (+ _row 1))) (jloop))))))
                (set! _attempt (JR.i32 (+ _attempt 1))) (jloop)))))
        (set! _size (JR.send (JR.get-field f_rooms this) jm_size_0))
        (when (< _size 2)
            (begin
            (jreturn (void))))
        (begin
            (set! _i 1)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (JR.send this jm_join_3 (JR.i32 (- _i 1)) _i _thickness))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (when (and _loop (> _size 2))
            (begin
            (JR.send this jm_join_3 (JR.i32 (- _size 1)) 0 _thickness)))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _extra)
                (let/ec jcontinue
            (set! _start (JR.send (JR.get-field f_random this) jm_nextInt_1 _size))
            (JR.send this jm_join_3 _start (JR.irem (JR.i32 (+ _start (JR.send this jm_range_2 1 (JR.i32 (- _size 1))))) _size) _thickness))
                (set! _i (JR.i32 (+ _i 1))) (jloop))))))))
    (define/public (jm_join_3 _from _to _thickness)
    (let ([_a JR.null][_b JR.null][_x JR.null][_y JR.null][_targetX JR.null][_targetY JR.null][_horizontal JR.null][_size JR.null][_cell JR.null][_col JR.null][_row JR.null])
      (let/ec jreturn
        (set! _a (JR.send (JR.get-field f_rooms this) jm_get_1 _from))
        (set! _b (JR.send (JR.get-field f_rooms this) jm_get_1 _to))
        (set! _x (JR.i32 (+ (vector-ref _a 0) (JR.idiv (vector-ref _a 2) 2))))
        (set! _y (JR.i32 (+ (vector-ref _a 1) (JR.idiv (vector-ref _a 3) 2))))
        (set! _targetX (JR.i32 (+ (vector-ref _b 0) (JR.idiv (vector-ref _b 2) 2))))
        (set! _targetY (JR.i32 (+ (vector-ref _b 1) (JR.idiv (vector-ref _b 3) 2))))
        (set! _horizontal (JR.send (JR.get-field f_random this) jm_nextBoolean_0))
        (set! _size (max 1 (min _thickness (min (JR.get-field f_width this) (JR.get-field f_height this)))))
        (let/ec jbreak (let jloop () (when (or (not (= _x _targetX)) (not (= _y _targetY)))
                (let/ec jcontinue
            (if (and (not (= _x _targetX)) (or _horizontal (= _y _targetY)))
                (begin
                (set! _x (JR.i32 (+ _x (if (< _x _targetX) 1 (JR.i32 (- 1)))))))
                (begin
                (set! _y (JR.i32 (+ _y (if (< _y _targetY) 1 (JR.i32 (- 1))))))))
            (begin
                (set! _row (max 1 (JR.i32 (- _y (JR.idiv _size 2)))))
                (let/ec jbreak (let jloop () (when (< _row (min (JR.i32 (- (JR.get-field f_height this) 1)) (JR.i32 (+ _y (JR.idiv (JR.i32 (+ _size 1)) 2)))))
                    (let/ec jcontinue
                (begin
                    (set! _col (max 1 (JR.i32 (- _x (JR.idiv _size 2)))))
                    (let/ec jbreak (let jloop () (when (< _col (min (JR.i32 (- (JR.get-field f_width this) 1)) (JR.i32 (+ _x (JR.idiv (JR.i32 (+ _size 1)) 2)))))
                        (let/ec jcontinue
                    (set! _cell (JR.i32 (+ (JR.i32 (* _row (JR.get-field f_width this))) _col)))
                    (when (= (vector-ref (JR.get-field f_tiles this) _cell) 0)
                        (begin
                        (vector-set! (JR.get-field f_tiles this) _cell (GDDungeonGenerator.jstatic_CORRIDOR)))))
                        (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                    (set! _row (JR.i32 (+ _row 1))) (jloop)))))
            (JR.update! (JR.get-field f_steps this) jold (JR.i32 (+ jold 1)))) (jloop)))))))
    (define/public (jm_cave_3 _fraction _brush _border)
    (let ([_margin JR.null][_target JR.null][_frontier JR.null][_queued JR.null][_center JR.null][_head JR.null][_active JR.null][_carved JR.null][_retraced JR.null][_directions JR.null][_size JR.null][_index JR.null][_previous JR.null][_x JR.null][_y JR.null][_cell JR.null][_next JR.null][_nx JR.null][_ny JR.null][_delta JR.null][_col JR.null][_row JR.null])
      (let/ec jreturn
        (set! _margin (max 1 _border))
        (when (> _margin (JR.idiv (JR.i32 (- (min (JR.get-field f_width this) (JR.get-field f_height this)) 1)) 2))
            (begin
            (jreturn (void))))
        (set! _target (min (JR.i32 (* (JR.i32 (- (JR.get-field f_width this) (JR.i32 (* 2 _margin)))) (JR.i32 (- (JR.get-field f_height this) (JR.i32 (* 2 _margin)))))) (JR.castIntegral 'INT (JR.round JR.d2i (JR.i32 (* (min 1 _fraction) (JR.length (JR.get-field f_tiles this))))))))
        (set! _frontier (JR.newTypedArray #\I 0 (JR.length (JR.get-field f_tiles this))))
        (set! _queued (JR.newTypedArray #\Z #f (JR.length (JR.get-field f_tiles this))))
        (set! _center (JR.i32 (+ (JR.i32 (* (JR.idiv (JR.get-field f_height this) 2) (JR.get-field f_width this))) (JR.idiv (JR.get-field f_width this) 2))))
        (set! _head _center)
        (vector-set! _frontier 0 _head)
        (vector-set! _queued _head #t)
        (set! _active 1)
        (set! _carved 0)
        (set! _retraced 0)
        (set! _directions (JR.typedArray #\I (vector 1 (JR.i32 (- 1)) (JR.get-field f_width this) (JR.i32 (- (JR.get-field f_width this))))))
        (set! _size (max 1 (min _brush (min (JR.get-field f_width this) (JR.get-field f_height this)))))
        (let/ec jbreak (let jloop () (when (and (< _carved _target) (> _active 0))
                (let/ec jcontinue
            (when (>= _retraced (JR.i32 (* _size 4)))
                (begin
                (set! _index (JR.send (JR.get-field f_random this) jm_nextInt_1 _active))
                (set! _head (vector-ref _frontier _index))
                (vector-set! _frontier _index (vector-ref _frontier (let ([jvalue (JR.i32 (- _active 1))]) (set! _active jvalue) jvalue)))
                (when (not (= (vector-ref (JR.get-field f_tiles this) _head) 0))
                    (begin
                    (jcontinue (void))))
                (JR.update! (JR.get-field f_restarts this) jold (JR.i32 (+ jold 1)))))
            (set! _previous _carved)
            (set! _x (JR.irem _head (JR.get-field f_width this)))
            (set! _y (JR.idiv _head (JR.get-field f_width this)))
            (begin
                (set! _row (max _margin (JR.i32 (- _y (JR.idiv _size 2)))))
                (let/ec jbreak (let jloop () (when (< _row (min (JR.i32 (- (JR.get-field f_height this) _margin)) (JR.i32 (+ _y (JR.idiv (JR.i32 (+ _size 1)) 2)))))
                    (let/ec jcontinue
                (begin
                    (set! _col (max _margin (JR.i32 (- _x (JR.idiv _size 2)))))
                    (let/ec jbreak (let jloop () (when (< _col (min (JR.i32 (- (JR.get-field f_width this) _margin)) (JR.i32 (+ _x (JR.idiv (JR.i32 (+ _size 1)) 2)))))
                        (let/ec jcontinue
                    (set! _cell (JR.i32 (+ (JR.i32 (* _row (JR.get-field f_width this))) _col)))
                    (when (not (= (vector-ref (JR.get-field f_tiles this) _cell) 0))
                        (begin
                        (jcontinue (void))))
                    (vector-set! (JR.get-field f_tiles this) _cell (GDDungeonGenerator.jstatic_FLOOR))
                    (set! _carved (JR.i32 (+ _carved 1)))
                    (let/ec jbreak (JR.forEach _directions (lambda (_delta)
                            (let/ec jcontinue
                        (set! _next (JR.i32 (+ _cell _delta)))
                        (set! _nx (JR.irem _next (JR.get-field f_width this)))
                        (set! _ny (JR.idiv _next (JR.get-field f_width this)))
                        (when (and (and (and (and (and (not (vector-ref _queued _next)) (= (vector-ref (JR.get-field f_tiles this) _next) 0)) (>= _nx _margin)) (< _nx (JR.i32 (- (JR.get-field f_width this) _margin)))) (>= _ny _margin)) (< _ny (JR.i32 (- (JR.get-field f_height this) _margin))))
                            (begin
                            (vector-set! _frontier (let ([jvalue _active]) (set! _active (JR.i32 (+ _active 1))) jvalue) _next)
                            (vector-set! _queued _next #t))))))))
                        (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                    (set! _row (JR.i32 (+ _row 1))) (jloop)))))
            (JR.update! (JR.get-field f_steps this) jold (JR.i32 (+ jold 1)))
            (set! _retraced (if (= _previous _carved) (JR.i32 (+ _retraced 1)) 0))
            (set! _next (JR.i32 (+ _head (vector-ref _directions (JR.send (JR.get-field f_random this) jm_nextInt_1 4)))))
            (if (or (or (or (< (JR.irem _next (JR.get-field f_width this)) _margin) (>= (JR.irem _next (JR.get-field f_width this)) (JR.i32 (- (JR.get-field f_width this) _margin)))) (< (JR.idiv _next (JR.get-field f_width this)) _margin)) (>= (JR.idiv _next (JR.get-field f_width this)) (JR.i32 (- (JR.get-field f_height this) _margin))))
                (begin
                (set! _head _center)
                (JR.update! (JR.get-field f_restarts this) jold (JR.i32 (+ jold 1))))
                (begin
                (set! _head _next)))) (jloop)))))))
    (define/public (jm_neighbors_1 _cell)
    (let ([_count JR.null][_x JR.null][_y JR.null][_adjacent JR.null][_dx JR.null][_dy JR.null])
      (let/ec jreturn
        (set! _count 0)
        (begin
            (set! _dy (JR.i32 (- 1)))
            (let/ec jbreak (let jloop () (when (<= _dy 1)
                (let/ec jcontinue
            (begin
                (set! _dx (JR.i32 (- 1)))
                (let/ec jbreak (let jloop () (when (<= _dx 1)
                    (let/ec jcontinue
                (set! _x (JR.i32 (+ (JR.irem _cell (JR.get-field f_width this)) _dx)))
                (set! _y (JR.i32 (+ (JR.idiv _cell (JR.get-field f_width this)) _dy)))
                (when (or (or (or (or (and (= _dx 0) (= _dy 0)) (< _x 0)) (< _y 0)) (>= _x (JR.get-field f_width this))) (>= _y (JR.get-field f_height this)))
                    (begin
                    (jcontinue (void))))
                (set! _adjacent (vector-ref (JR.get-field f_tiles this) (JR.i32 (+ (JR.i32 (* _y (JR.get-field f_width this))) _x))))
                (when (not (= _adjacent 0))
                    (begin
                    (set! _count (JR.i32 (+ _count 1))))))
                    (set! _dx (JR.i32 (+ _dx 1))) (jloop))))))
                (set! _dy (JR.i32 (+ _dy 1))) (jloop)))))
        (jreturn _count))))
    (define/public (jm_entrance_1 _cell)
    (let ()
      (let/ec jreturn
        (jreturn (and (= (vector-ref (JR.get-field f_tiles this) _cell) (GDDungeonGenerator.jstatic_CORRIDOR)) (or (or (or (> (vector-ref (JR.get-field f_tiles this) (JR.i32 (- _cell 1))) 0) (> (vector-ref (JR.get-field f_tiles this) (JR.i32 (+ _cell 1))) 0)) (> (vector-ref (JR.get-field f_tiles this) (JR.i32 (- _cell (JR.get-field f_width this)))) 0)) (> (vector-ref (JR.get-field f_tiles this) (JR.i32 (+ _cell (JR.get-field f_width this)))) 0)))))))))
(define (GDDungeonGenerator.jclassValue) GDDungeonGenerator%)
(JR.registerType "GDDungeonGenerator" GDDungeonGenerator%)

(define GDDungeonGenerator.jcell_CORRIDOR 'jnone)
(define (GDDungeonGenerator.jstatic_CORRIDOR)
  (when (eq? GDDungeonGenerator.jcell_CORRIDOR 'jnone) (set! GDDungeonGenerator.jcell_CORRIDOR (JR.i32 (- 1))))
  GDDungeonGenerator.jcell_CORRIDOR)
(define (GDDungeonGenerator.jsetstatic_CORRIDOR value) (set! GDDungeonGenerator.jcell_CORRIDOR value))

(define GDDungeonGenerator.jcell_FLOOR 'jnone)
(define (GDDungeonGenerator.jstatic_FLOOR)
  (when (eq? GDDungeonGenerator.jcell_FLOOR 'jnone) (set! GDDungeonGenerator.jcell_FLOOR (JR.i32 (- 2))))
  GDDungeonGenerator.jcell_FLOOR)
(define (GDDungeonGenerator.jsetstatic_FLOOR value) (set! GDDungeonGenerator.jcell_FLOOR value))

(define GDDungeonGenerator.jcell_MAX_CELLS 'jnone)
(define (GDDungeonGenerator.jstatic_MAX_CELLS)
  (when (eq? GDDungeonGenerator.jcell_MAX_CELLS 'jnone) (set! GDDungeonGenerator.jcell_MAX_CELLS 65536))
  GDDungeonGenerator.jcell_MAX_CELLS)
(define (GDDungeonGenerator.jsetstatic_MAX_CELLS value) (set! GDDungeonGenerator.jcell_MAX_CELLS value))

(define (GDDungeonGenerator.jinit_3 this _width _height _random)
    
    
    
    
    (set-field! f_rooms this (ArrayList.jnew_0))
    
    
    (let ()
      (let/ec jreturn
        (when (or (or (< _width 3) (< _height 3)) (> _width (JR.idiv (GDDungeonGenerator.jstatic_MAX_CELLS) _height)))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Invalid dungeon grid"))))
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_tiles this (JR.newTypedArray #\I 0 (JR.i32 (* _width _height))))
        (JR.set-field! f_random this _random))))
(define (GDDungeonGenerator.jnew_3 _width _height _random)
  (define this (new GDDungeonGenerator% [jclass "GDDungeonGenerator"]))
  (GDDungeonGenerator.jinit_3 this _width _height _random)
  this)

(define (GDDungeonGenerator.jm_enabled_1 _value)
    (let ()
      (let/ec jreturn
        (jreturn (or (or (JR.equalsIgnoreCase "yes" _value) (JR.equalsIgnoreCase "true" _value)) (equal? "1" _value))))))

(define (GDDungeonGenerator.jm_generate_4 _call _cave _objects _images)
    (let ([_tile JR.null][_width JR.null][_height JR.null][_map JR.null][_layer JR.null][_clear JR.null][_floor JR.null][_wall JR.null][_state JR.null][_preview JR.null][_bounds JR.null][_room JR.null][_i JR.null][_kind JR.null][_name JR.null][_item JR.null][_cell JR.null])
      (let/ec jreturn
        (set! _tile (JR.castIntegral 'INT (JR.send _call jm_n_1 1)))
        (set! _width (JR.castIntegral 'INT (JR.send _call jm_n_1 2)))
        (set! _height (JR.castIntegral 'INT (JR.send _call jm_n_1 3)))
        (when (or (or (or (or (<= _tile 0) (< _width 3)) (< _height 3)) (> _width (JR.idiv (GDDungeonGenerator.jstatic_MAX_CELLS) _height))) (> _tile (JR.idiv (Integer.jstatic_MAX_VALUE) (max _width _height))))
            (begin
            (jreturn #f)))
        (set! _map (GDDungeonGenerator.jnew_3 _width _height (JR.get-field f_instanceRandom (JR.get-field f_state _call))))
        (set! _layer (GDInstructionOperands.jm_unquote_1 (JR.send _call jm_p_1 (if _cave 6 8))))
        (set! _clear (GDDungeonGenerator.jm_enabled_1 (JR.send _call jm_p_1 (if _cave 11 19))))
        (set! _floor (JR.send _call jm_p_1 5))
        (set! _wall (JR.send _call jm_p_1 (if _cave 12 20)))
        (when (or (not (JR.send _objects jm_containsKey_1 _floor)) (and (not _cave) (not (JR.send _objects jm_containsKey_1 (JR.send _call jm_p_1 6)))))
            (begin
            (jreturn #f)))
        (if _cave
            (begin
            (JR.send _map jm_cave_3 (JR.send _call jm_n_1 8) (JR.castIntegral 'INT (JR.send _call jm_n_1 9)) (JR.castIntegral 'INT (JR.send _call jm_n_1 10))))
            (begin
            (JR.send _map jm_rooms_9 (JR.castIntegral 'INT (JR.send _call jm_n_1 7)) (JR.castIntegral 'INT (JR.send _call jm_n_1 9)) (JR.castIntegral 'INT (JR.send _call jm_n_1 10)) (JR.castIntegral 'INT (JR.send _call jm_n_1 11)) (JR.castIntegral 'INT (JR.send _call jm_n_1 12)) (JR.castIntegral 'INT (JR.send _call jm_n_1 15)) (JR.castIntegral 'INT (JR.send _call jm_n_1 17)) (GDDungeonGenerator.jm_enabled_1 (JR.send _call jm_p_1 16)) (JR.castIntegral 'INT (JR.send _call jm_n_1 18)))))
        (JR.send (JR.get-field f_variables _call) jm_set_3 (JR.get-field f_scene _call) "__DungeonGenerator.StepsTaken" (JR.get-field f_steps _map))
        (JR.send (JR.get-field f_variables _call) jm_set_3 (JR.get-field f_scene _call) "__DungeonGenerator.WalkerRestarts" (JR.get-field f_restarts _map))
        (set! _state (JR.get-field f_state _call))
        (when (JR.send (JR.get-field f_dungeonLayers _state) jm_add_1 _layer)
            (begin
            (JR.send _state jm_centerWorldView_3 _layer (JR.idiv (JR.i32 (- (JR.i32 (* _width _tile)) (JR.send (JR.get-field f_util _call) jm_SceneWindowWidth_0))) 2) (JR.idiv (JR.i32 (- (JR.i32 (* _height _tile)) (JR.send (JR.get-field f_util _call) jm_SceneWindowHeight_0))) 2))
            (set! _preview (JR.send _call jm_numericVariable_2 (JR.get-field f_scene _call) "ZoomTarget"))
            (when (> _preview 0.0)
                (begin
                (JR.send _state jm_setCameraZoom_2 _layer _preview)))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_rooms _map) jm_size_0))
                (let/ec jcontinue
            (set! _bounds (JR.send (JR.get-field f_rooms _map) jm_get_1 _i))
            (set! _room (GDDungeonGenerator.jm_place_8 _state (JR.send _objects jm_get_1 _floor) (JR.send _images jm_get_1 _floor) _layer (JR.i32 (* _tile (vector-ref _bounds 0))) (JR.i32 (* _tile (vector-ref _bounds 1))) (JR.i32 (* _tile (vector-ref _bounds 2))) (JR.i32 (* _tile (vector-ref _bounds 3)))))
            (JR.send (JR.get-field f_variables _state) jm_set_3 (JR.get-field f_gdObject _room) "__DungeonGenerator.RoomID" (JR.i32 (+ _i 1)))
            (JR.send (JR.get-field f_variables _state) jm_set_3 (JR.get-field f_gdObject _room) "__DungeonGenerator.RoomWidth" (vector-ref _bounds 2))
            (JR.send (JR.get-field f_variables _state) jm_set_3 (JR.get-field f_gdObject _room) "__DungeonGenerator.RoomHeight" (vector-ref _bounds 3))
            (JR.send (JR.get-field f_variables _state) jm_set_3 (JR.get-field f_gdObject _room) "__DungeonGenerator.Visited" #t))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (begin
            (set! _cell 0)
            (let/ec jbreak (let jloop () (when (< _cell (JR.length (JR.get-field f_tiles _map)))
                (let/ec jcontinue
            (set! _kind (vector-ref (JR.get-field f_tiles _map) _cell))
            (when (> _kind 0)
                (begin
                (jcontinue (void))))
            (set! _name JR.null)
            (if (= _kind (GDDungeonGenerator.jstatic_FLOOR))
                (begin
                (set! _name _floor))
                (if (= _kind (GDDungeonGenerator.jstatic_CORRIDOR))
                (begin
                (set! _name (JR.send _call jm_p_1 6)))
                (if (and (JR.send _objects jm_containsKey_1 _wall) (not (= (JR.send _map jm_neighbors_1 _cell) 0)))
                (begin
                (set! _name _wall))
                (if (and (not _clear) (JR.send _objects jm_containsKey_1 (JR.send _call jm_p_1 4)))
                (begin
                (set! _name (JR.send _call jm_p_1 4)))
                (begin
                (jcontinue (void)))))))
            (set! _item (GDDungeonGenerator.jm_place_8 _state (JR.send _objects jm_get_1 _name) (JR.send _images jm_get_1 _name) _layer (JR.i32 (* _tile (JR.irem _cell _width))) (JR.i32 (* _tile (JR.idiv _cell _width))) _tile _tile))
            (if (= _kind (GDDungeonGenerator.jstatic_CORRIDOR))
                (begin
                (JR.send (JR.get-field f_variables _state) jm_set_3 (JR.get-field f_gdObject _item) "__DungeonGenerator.IsRoomEntrance" (if (JR.send _map jm_entrance_1 _cell) 1 0)))
                (when (and (= _kind (GDDungeonGenerator.jstatic_FLOOR)) (GDDungeonGenerator.jm_enabled_1 (JR.send _call jm_p_1 13)))
                (begin
                (JR.send (JR.get-field f_variables _state) jm_set_3 (JR.get-field f_gdObject _item) "__DungeonGenerator.Neighbors" (JR.send _map jm_neighbors_1 _cell))))))
                (set! _cell (JR.i32 (+ _cell 1))) (jloop)))))
        (jreturn #t))))

(define (GDDungeonGenerator.jm_place_8 _state _factory _image _layer _x _y _width _height)
    (let ([_item JR.null])
      (let/ec jreturn
        (set! _item (JR.send _factory jm_createSized_7 _state _x _y _layer _width _height (if (= (string-length _image) 0) (GDObject.jstatic_NO_SHARED_FRAME) (JR.send _state jm_worldImage_1 _image))))
        (JR.send _item jm_setTextGeometry_2 _width _height)
        (JR.set-field! f_viewZoom _item (JR.send _state jm_cameraZoom_1 _layer))
        (JR.set-field! f_viewOriginX _item (JR.send _state jm_cameraLeft_1 _layer))
        (JR.set-field! f_viewOriginY _item (JR.send _state jm_cameraTop_1 _layer))
        (jreturn _item))))



