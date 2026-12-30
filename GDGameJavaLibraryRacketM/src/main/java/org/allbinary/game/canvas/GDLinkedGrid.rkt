#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/IdentityHashMap.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Boolean.rkt")
(lazy-require ["./GDInstruction.rkt" (GDInstruction.jm_link_2)])
(provide (all-defined-out))

; LinkTools searches expand from the targets through the caller's eligible objects. 
(define GDLinkedGrid%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDLinkedGrid")))
(define (GDLinkedGrid.jclassValue) GDLinkedGrid%)
(JR.registerType "GDLinkedGrid" GDLinkedGrid%)

(define GDLinkedGrid.jcell_DISTANCE 'jnone)
(define (GDLinkedGrid.jstatic_DISTANCE)
  (when (eq? GDLinkedGrid.jcell_DISTANCE 'jnone) (set! GDLinkedGrid.jcell_DISTANCE "__linkTools.weightSum"))
  GDLinkedGrid.jcell_DISTANCE)
(define (GDLinkedGrid.jsetstatic_DISTANCE value) (set! GDLinkedGrid.jcell_DISTANCE value))

(define (GDLinkedGrid.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GDLinkedGrid.jnew_0)
  (define this (new GDLinkedGrid% [jclass "GDLinkedGrid"]))
  (GDLinkedGrid.jinit_0 this)
  this)

(define (GDLinkedGrid.jm_enqueue_2 _open _node)
    (let ([_left JR.null][_right JR.null][_middle JR.null][_current JR.null])
      (let/ec jreturn
        (set! _left 0)
        (set! _right (JR.send _open jm_size_0))
        (let/ec jbreak (let jloop () (when (< _left _right)
                (let/ec jcontinue
            (set! _middle (JR.idiv (JR.i32 (+ _left _right)) 2))
            (set! _current (JR.send _open jm_get_1 _middle))
            (if (or (< (JR.get-field f_cost _current) (JR.get-field f_cost _node)) (and (= (JR.get-field f_cost _current) (JR.get-field f_cost _node)) (< (JR.get-field f_depth _current) (JR.get-field f_depth _node))))
                (begin
                (set! _right _middle))
                (begin
                (set! _left (JR.i32 (+ _middle 1)))))) (jloop))))
        (JR.send _open jm_add_2 _left _node))))

(define (GDLinkedGrid.jm_pathAction_2 _data _operation)
    (let ([_terrain JR.null][_destinations JR.null][_result JR.null][_actor JR.null][_motion JR.null])
      (let/ec jreturn
        (JR.send _data jm_collect_2 (JR.send _data jm_p_1 0) (JR.get-field f_selection _data))
        (set! _terrain (ArrayList.jnew_0))
        (set! _destinations (ArrayList.jnew_0))
        (when (equal? _operation "MoveTo")
            (begin
            (JR.send _data jm_collect_2 (JR.send _data jm_p_1 2) _terrain)
            (JR.send _data jm_collect_2 (JR.send _data jm_p_1 3) _destinations)))
        (set! _result #f)
        (begin
            (JR.set-field! f_selected _data 0)
            (let/ec jbreak (let jloop () (when (< (JR.get-field f_selected _data) (JR.send (JR.get-field f_selection _data) jm_size_0))
                (let/ec jcontinue
            (set! _actor (JR.send (JR.get-field f_selection _data) jm_get_1 (JR.get-field f_selected _data)))
            (when (JR.send _actor jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (when (equal? _operation "MoveTo")
                (begin
                (set! _motion (GDLinkedGrid_Motion.jnew_0))
                (if (JR.send _motion jm_route_5 _data _actor _terrain _destinations (JR.send _data jm_text_1 (JR.send _data jm_p_1 4)))
                    (begin
                    (JR.send (JR.get-field f_linkMotion (JR.get-field f_state _data)) jm_put_2 _actor _motion)
                    (set! _result #t))
                    (begin
                    (JR.send (JR.get-field f_linkMotion (JR.get-field f_state _data)) jm_remove_1 _actor)))
                (jcontinue (void))))
            (set! _motion (JR.send (JR.get-field f_linkMotion (JR.get-field f_state _data)) jm_get_1 _actor))
            (when (JR.null? _motion)
                (begin
                (jcontinue (void))))
            (if (equal? _operation "ForgetPath")
                (begin
                (JR.send (JR.get-field f_linkMotion (JR.get-field f_state _data)) jm_remove_1 _actor)
                (set! _result #t))
                (when (or (or (and (equal? _operation "HasReachedNode") (JR.get-field f_atNode _motion)) (and (equal? _operation "HasReachedDestination") (JR.send _motion jm_arrived_0))) (and (equal? _operation "IsMoving") (JR.send _motion jm_moving_0)))
                (begin
                (set! _result #t)))))
                (JR.update! (JR.get-field f_selected _data) jold (JR.i32 (+ jold 1))) (jloop)))))
        (jreturn _result))))

(define (GDLinkedGrid.jm_reach_3 _data _node _weighted)
    (let ([_matches JR.null][_candidates JR.null][_layer JR.null][_available JR.null][_targets JR.null][_initial JR.null][_limit JR.null][_costClass JR.null][_maxDepth JR.null][_skipFirst JR.null][_path JR.null][_open JR.null][_start JR.null][_target JR.null][_found JR.null][_current JR.null][_links JR.null][_next JR.null][_terrain JR.null][_cost JR.null][_sum JR.null][_i JR.null])
      (let/ec jreturn
        (set! _matches (JR.send (JR.get-field f_state _data) jm_picks_1 _node))
        (JR.send _matches jm_reset_0)
        (set! _candidates (ArrayList.jnew_0))
        (JR.send _data jm_collectScene_2 (JR.send _data jm_p_1 1) _candidates)
        (let/ec jbreak (JR.forEach _candidates (lambda (_layer)
                (let/ec jcontinue
            (JR.send _matches jm_consider_1 _layer)))))
        (JR.send _data jm_collect_2 (JR.send _data jm_p_1 1) _candidates)
        (set! _available (IdentityHashMap.jnew_0))
        (let/ec jbreak (JR.forEach _candidates (lambda (_layer)
                (let/ec jcontinue
            (when (not (JR.send _layer jm_isDestroyed_0))
                (begin
                (JR.send _available jm_put_2 _layer #t)))))))
        (set! _targets (ArrayList.jnew_0))
        (JR.send _data jm_collect_2 (JR.send _data jm_p_1 2) _targets)
        (when (or (JR.send _targets jm_isEmpty_0) (JR.send _available jm_isEmpty_0))
            (begin
            (jreturn #f)))
        (set! _initial (if _weighted (JR.send _data jm_text_1 (JR.send _data jm_p_1 3)) ""))
        (set! _limit (JR.send _data jm_n_1 (if _weighted 4 3)))
        (set! _costClass (JR.send _data jm_text_1 (JR.send _data jm_p_1 (if _weighted 5 4))))
        (set! _maxDepth (if _weighted (JR.send _data jm_n_1 6) (JR.toDouble (Integer.jstatic_MAX_VALUE))))
        (set! _skipFirst (and _weighted (or (JR.equalsIgnoreCase "yes" (JR.send _data jm_p_1 7)) (JR.equalsIgnoreCase "true" (JR.send _data jm_p_1 7)))))
        (set! _path (JR.concat "linktools_Cost." _costClass))
        (set! _open (ArrayList.jnew_0))
        (let/ec jbreak (JR.forEach _targets (lambda (_target)
                (let/ec jcontinue
            (when (JR.send _target jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _start (if (= (string-length _initial) 0) (JR.toDouble 0) (JR.send _data jm_numericVariable_2 (JR.get-field f_gdObject _target) _initial)))
            (JR.send (JR.get-field f_variables _data) jm_set_3 (JR.get-field f_gdObject _target) (GDLinkedGrid.jstatic_DISTANCE) _start)
            (GDLinkedGrid.jm_enqueue_2 _open (GDLinkedGrid_Node.jnew_3 _target _start 0))))))
        (set! _found #f)
        (let/ec jbreak (let jloop () (when (not (JR.send _open jm_isEmpty_0))
                (let/ec jcontinue
            (set! _current (JR.send _open jm_remove_1 (JR.i32 (- (JR.send _open jm_size_0) 1))))
            (when (>= (JR.get-field f_depth _current) _maxDepth)
                (begin
                (jcontinue (void))))
            (set! _links (JR.get-field f_linkedGDGameLayerList (JR.get-field f_layer _current)))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send _links jm_size_0))
                    (let/ec jcontinue
                (set! _next (JR.send _links jm_get_1 _i))
                (when (not (JR.send _available jm_containsKey_1 _next))
                    (begin
                    (jcontinue (void))))
                (when (and (not (= (string-length _costClass) 0)) (not (JR.send (JR.get-field f_variables _data) jm_has_2 (JR.get-field f_gdObject _next) _path)))
                    (begin
                    (jcontinue (void))))
                (set! _terrain (if (= (string-length _costClass) 0) (JR.toDouble 1) (JR.send _data jm_numericVariable_2 (JR.get-field f_gdObject _next) _path)))
                (set! _cost (if (or (= _terrain 0.0) _weighted) _terrain (JR.toDouble 1)))
                (when (> (+ (JR.get-field f_cost _current) _cost) _limit)
                    (begin
                    (jcontinue (void))))
                (set! _sum (if (and _skipFirst (= (JR.get-field f_depth _current) 0)) (JR.get-field f_cost _current) (+ (JR.get-field f_cost _current) _cost)))
                (JR.send _available jm_remove_1 _next)
                (JR.send _matches jm_include_1 _next)
                (set! _found #t)
                (JR.send (JR.get-field f_variables _data) jm_set_3 (JR.get-field f_gdObject _next) (GDLinkedGrid.jstatic_DISTANCE) _sum)
                (GDLinkedGrid.jm_enqueue_2 _open (GDLinkedGrid_Node.jnew_3 _next _sum (JR.i32 (+ (JR.get-field f_depth _current) 1)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))) (jloop))))
        (jreturn _found))))

(define (GDLinkedGrid.jm_snap_1 _data)
    (let ([_width JR.null][_height JR.null][_offsetX JR.null][_offsetY JR.null][_x JR.null][_y JR.null][_col JR.null][_row JR.null][_dx JR.null][_dy JR.null][_layer JR.null])
      (let/ec jreturn
        (set! _width (JR.send _data jm_n_1 2))
        (set! _height (JR.send _data jm_n_1 3))
        (when (not (and (> _width 0.0) (> _height 0.0)))
            (begin
            (jreturn #f)))
        (set! _offsetX (JR.send _data jm_n_1 4))
        (set! _offsetY (JR.send _data jm_n_1 5))
        (JR.send _data jm_collect_2 (JR.send _data jm_p_1 1) (JR.get-field f_selection _data))
        (let/ec jbreak (JR.forEach (JR.get-field f_selection _data) (lambda (_layer)
                (let/ec jcontinue
            (when (JR.send _layer jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _x (JR.fdiv (- (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_X_0)) _offsetX) _width))
            (set! _y (JR.fdiv (- (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_Y_0)) _offsetY) _height))
            (set! _col (JR.round JR.d2l (* 2.0 _x)))
            (set! _row (JR.round JR.d2l (* 2.0 _y)))
            (when (not (= (remainder (JR.i64 (+ _col _row)) 2) 0))
                (begin
                (set! _dx (- _x (* (JR.toDouble _col) 0.5)))
                (set! _dy (- _y (* (JR.toDouble _row) 0.5)))
                (if (> (abs _dx) (abs _dy))
                    (begin
                    (set! _col (JR.i64 (+ _col (if (> _dx 0.0) 1 (JR.i32 (- 1)))))))
                    (begin
                    (set! _row (JR.i64 (+ _row (if (> _dy 0.0) 1 (JR.i32 (- 1))))))))))
            (JR.send _layer jm_setPosition_3 (JR.castIntegral 'INT (JR.round JR.d2l (+ _offsetX (* (* (JR.toDouble _col) 0.5) _width)))) (JR.castIntegral 'INT (JR.round JR.d2l (+ _offsetY (* (* (JR.toDouble _row) 0.5) _height)))) (JR.send _layer jm_getZP_0))
            (JR.send _layer jm_updateGDObject_1 0)))))
        (jreturn #t))))

(define (GDLinkedGrid.jm_linkIsometric_1 _data)
    (let ([_width JR.null][_height JR.null][_diagonal JR.null][_neighbors JR.null][_x JR.null][_y JR.null][_neighbor JR.null][_source JR.null])
      (let/ec jreturn
        (set! _width (JR.send _data jm_n_1 3))
        (set! _height (JR.send _data jm_n_1 4))
        (when (not (and (> _width 0.0) (> _height 0.0)))
            (begin
            (jreturn #f)))
        (set! _diagonal (or (JR.equalsIgnoreCase "yes" (JR.send _data jm_p_1 5)) (JR.equalsIgnoreCase "true" (JR.send _data jm_p_1 5))))
        (set! _neighbors (ArrayList.jnew_0))
        (JR.send _data jm_collect_2 (JR.send _data jm_p_1 1) (JR.get-field f_selection _data))
        (JR.send _data jm_collect_2 (JR.send _data jm_p_1 2) _neighbors)
        (let/ec jbreak (JR.forEach (JR.get-field f_selection _data) (lambda (_source)
                (let/ec jcontinue
            (when (JR.send _source jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (let/ec jbreak (JR.forEach _neighbors (lambda (_neighbor)
                    (let/ec jcontinue
                (when (or (eq? _source _neighbor) (JR.send _neighbor jm_isDestroyed_0))
                    (begin
                    (jcontinue (void))))
                (set! _x (JR.i32 (abs (JR.i32 (- (JR.send (JR.get-field f_gdObject _source) jm_X_0) (JR.send (JR.get-field f_gdObject _neighbor) jm_X_0))))))
                (set! _y (JR.i32 (abs (JR.i32 (- (JR.send (JR.get-field f_gdObject _source) jm_Y_0) (JR.send (JR.get-field f_gdObject _neighbor) jm_Y_0))))))
                (when (or (GDLinkedGrid.jm_inCell_4 (- _x (* _width 0.5)) (- _y (* _height 0.5)) _width _height) (and _diagonal (or (GDLinkedGrid.jm_inCell_4 (- _x _width) _y _width _height) (GDLinkedGrid.jm_inCell_4 _x (- _y _height) _width _height))))
                    (begin
                    (GDInstruction.jm_link_2 _source _neighbor)))))))))))
        (jreturn #t))))

(define (GDLinkedGrid.jm_inCell_4 _x _y _width _height)
    (let ()
      (let/ec jreturn
        (jreturn (< (JR.i32 (+ (JR.fdiv (abs _x) _width) (JR.fdiv (abs _y) _height))) 0.5)))))

(define GDLinkedGrid_Node%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDLinkedGrid_Node")
    (field [f_layer JR.null])
    (field [f_cost 0.0])
    (field [f_depth 0])))
(define (GDLinkedGrid_Node.jclassValue) GDLinkedGrid_Node%)
(JR.registerType "GDLinkedGrid_Node" GDLinkedGrid_Node%)

(define (GDLinkedGrid_Node.jinit_3 this _layer _cost _depth)
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_layer this _layer)
            (JR.set-field! f_cost this _cost)
            (JR.set-field! f_depth this _depth))))
(define (GDLinkedGrid_Node.jnew_3 _layer _cost _depth)
  (define this (new GDLinkedGrid_Node% [jclass "GDLinkedGrid_Node"]))
  (GDLinkedGrid_Node.jinit_3 this _layer _cost _depth)
  this)


(define GDLinkedGrid_Motion%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDLinkedGrid_Motion")
    (field [f_path JR.null])
    (field [f_next 0])
    (field [f_x 0.0])
    (field [f_y 0.0])
    (field [f_speed 0.0])
    (field [f_atNode #f])
    (define/public (jm_moving_0)
    (let ()
      (let/ec jreturn
            (jreturn (< (JR.get-field f_next this) (JR.send (JR.get-field f_path this) jm_size_0))))))
    (define/public (jm_arrived_0)
    (let ()
      (let/ec jreturn
            (jreturn (and (JR.get-field f_atNode this) (not (JR.send this jm_moving_0)))))))
    (define/public (jm_route_5 _data _actor _terrain _destinations _costClass)
    (let ([_toward JR.null][_available JR.null][_cell JR.null][_open JR.null][_destination JR.null][_field JR.null][_current JR.null][_linked JR.null][_adjacent JR.null][_weight JR.null][_i JR.null][_step JR.null])
      (let/ec jreturn
            (JR.send (JR.get-field f_path this) jm_clear_0)
            (JR.set-field! f_next this 0)
            (JR.set-field! f_atNode this #f)
            (JR.set-field! f_speed this 0.0)
            (JR.set-field! f_x this (JR.toDouble (JR.send (JR.get-field f_gdObject _actor) jm_X_0)))
            (JR.set-field! f_y this (JR.toDouble (JR.send (JR.get-field f_gdObject _actor) jm_Y_0)))
            (set! _toward (IdentityHashMap.jnew_0))
            (set! _available (IdentityHashMap.jnew_0))
            (let/ec jbreak (JR.forEach _terrain (lambda (_cell)
                    (let/ec jcontinue
                (when (not (JR.send _cell jm_isDestroyed_0))
                    (begin
                    (JR.send _available jm_put_2 _cell #t)))))))
            (set! _open (ArrayList.jnew_0))
            (let/ec jbreak (JR.forEach _destinations (lambda (_destination)
                    (let/ec jcontinue
                (when (not (JR.send _destination jm_isDestroyed_0))
                    (begin
                    (JR.send _open jm_add_1 (GDLinkedGrid_Node.jnew_3 _destination 0 0))
                    (JR.send _available jm_remove_1 _destination)))))))
            (set! _field (JR.concat "linktools_Cost." _costClass))
            (let/ec jbreak (let jloop () (when (and (not (JR.send _open jm_isEmpty_0)) (not (JR.send _toward jm_containsKey_1 _actor)))
                    (let/ec jcontinue
                (set! _current (JR.send _open jm_remove_1 (JR.i32 (- (JR.send _open jm_size_0) 1))))
                (set! _linked (JR.get-field f_linkedGDGameLayerList (JR.get-field f_layer _current)))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.send _linked jm_size_0))
                        (let/ec jcontinue
                    (set! _adjacent (JR.send _linked jm_get_1 _i))
                    (when (eq? _adjacent _actor)
                        (begin
                        (JR.send _toward jm_put_2 _actor (JR.get-field f_layer _current))
                        (jbreak (void))))
                    (when (JR.null? (JR.send _available jm_remove_1 _adjacent))
                        (begin
                        (jcontinue (void))))
                    (when (and (not (= (string-length _costClass) 0)) (not (JR.send (JR.get-field f_variables _data) jm_has_2 (JR.get-field f_gdObject _adjacent) _field)))
                        (begin
                        (jcontinue (void))))
                    (set! _weight (if (= (string-length _costClass) 0) (JR.toDouble 1) (JR.send _data jm_numericVariable_2 (JR.get-field f_gdObject _adjacent) _field)))
                    (JR.send _toward jm_put_2 _adjacent (JR.get-field f_layer _current))
                    (GDLinkedGrid.jm_enqueue_2 _open (GDLinkedGrid_Node.jnew_3 _adjacent (+ (JR.get-field f_cost _current) _weight) (JR.i32 (+ (JR.get-field f_depth _current) 1)))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))) (jloop))))
            (set! _step _actor)
            (let/ec jbreak (let jloop () (when (JR.send _toward jm_containsKey_1 _step)
                    (let/ec jcontinue
                (set! _destination (JR.send _toward jm_get_1 _step))
                (when (or (not (= (JR.send (JR.get-field f_gdObject _destination) jm_X_0) (JR.send (JR.get-field f_gdObject _step) jm_X_0))) (not (= (JR.send (JR.get-field f_gdObject _destination) jm_Y_0) (JR.send (JR.get-field f_gdObject _step) jm_Y_0))))
                    (begin
                    (JR.send (JR.get-field f_path this) jm_add_1 (JR.typedArray #\I (vector (JR.send (JR.get-field f_gdObject _destination) jm_X_0) (JR.send (JR.get-field f_gdObject _destination) jm_Y_0))))))
                (set! _step _destination)) (jloop))))
            (jreturn (JR.send this jm_moving_0)))))
    (define/public (jm_step_7 _actor _millis _acceleration _maximum _rotate _rotationSpeed _offset)
    (let ([_dt JR.null][_target JR.null][_dx JR.null][_dy JR.null][_remaining JR.null][_travel JR.null][_heading JR.null][_angle JR.null][_turn JR.null][_maxTurn JR.null])
      (let/ec jreturn
            (when (not (JR.send this jm_moving_0))
                (begin
                (jreturn (void))))
            (set! _dt (/ (JR.toDouble _millis) 1000.0))
            (JR.set-field! f_speed this (min _maximum (+ (JR.get-field f_speed this) (* _acceleration _dt))))
            (set! _target (JR.send (JR.get-field f_path this) jm_get_1 (JR.get-field f_next this)))
            (set! _dx (- (JR.toDouble (vector-ref _target 0)) (JR.get-field f_x this)))
            (set! _dy (- (JR.toDouble (vector-ref _target 1)) (JR.get-field f_y this)))
            (set! _remaining (hypot _dx _dy))
            (set! _travel (* (JR.get-field f_speed this) _dt))
            (JR.set-field! f_atNode this (<= _remaining _travel))
            (if (JR.get-field f_atNode this)
                (begin
                (JR.set-field! f_x this (JR.toDouble (vector-ref _target 0)))
                (JR.set-field! f_y this (JR.toDouble (vector-ref _target 1)))
                (JR.update! (JR.get-field f_next this) jold (JR.i32 (+ jold 1)))
                (when (not (JR.send this jm_moving_0))
                    (begin
                    (JR.set-field! f_speed this 0.0))))
                (begin
                (JR.update! (JR.get-field f_x this) jold (+ jold (JR.fdiv (* _dx _travel) _remaining)))
                (JR.update! (JR.get-field f_y this) jold (+ jold (JR.fdiv (* _dy _travel) _remaining)))))
            (when _rotate
                (begin
                (set! _heading (+ (toDegrees (atan2 _dy _dx)) _offset))
                (set! _angle (JR.toDouble (JR.send (JR.get-field f_gdObject _actor) jm_Angle_0)))
                (set! _turn (IEEEremainder (- _heading _angle) 360))
                (set! _maxTurn (* _rotationSpeed _dt))
                (JR.send (JR.get-field f_gdObject _actor) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.round JR.d2i (+ _angle (max (- _maxTurn) (min _maxTurn _turn))))) _actor)))
            (JR.send _actor jm_setPosition_3 (JR.castIntegral 'INT (JR.round JR.d2l (JR.get-field f_x this))) (JR.castIntegral 'INT (JR.round JR.d2l (JR.get-field f_y this))) (JR.send _actor jm_getZP_0))
            (JR.send _actor jm_updateGDObject_1 0))))))
(define (GDLinkedGrid_Motion.jclassValue) GDLinkedGrid_Motion%)
(JR.registerType "GDLinkedGrid_Motion" GDLinkedGrid_Motion%)

(define (GDLinkedGrid_Motion.jinit_0 this)
        (set-field! f_path this (ArrayList.jnew_0))
        
        
        
        
        
  (void))
(define (GDLinkedGrid_Motion.jnew_0)
  (define this (new GDLinkedGrid_Motion% [jclass "GDLinkedGrid_Motion"]))
  (GDLinkedGrid_Motion.jinit_0 this)
  this)




