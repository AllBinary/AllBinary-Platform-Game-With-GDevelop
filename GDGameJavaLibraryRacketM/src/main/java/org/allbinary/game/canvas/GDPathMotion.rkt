#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class (only-in racket/class [this janonThis]) racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/Collections.rkt"
  "../../../../java/util/PriorityQueue.rkt"
  "../../../../java/util/WeakHashMap.rkt"
  "../../../../java/lang/Double.rkt"
  "../../../../java/lang/Comparable.rkt")
(provide (all-defined-out))

; Cell paths with rectangular obstacle costs, in layer coordinates. 
(define GDPathMotion%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPathMotion")
    (field [f_provider JR.null])
    (field [f_obstacles JR.null])
    (field [f_speedLimits JR.null])
    (field [f_grids JR.null])
    (field [f_routes JR.null])
    (field [f_navigationCells JR.null])
    (field [f_originX 0])
    (field [f_originY 0])
    (field [f_columns 0])
    (field [f_rows 0])
    (field [f_cellWidth 0])
    (field [f_cellHeight 0])
    (field [f_navigationObstacles JR.null])
    (define/public (jm_movingAround_3 _layer _angle _tolerance)
    (let ([_route JR.null])
      (let/ec jreturn
        (set! _route (JR.send (JR.get-field f_routes this) jm_get_1 _layer))
        (jreturn (and (and (not (JR.null? _route)) (> (JR.get-field f_speed _route) 0)) (<= (abs (IEEEremainder (- (JR.get-field f_heading _route) _angle) 360)) _tolerance))))))
    (define/public (jm_speed_1 _layer)
    (let ([_route JR.null])
      (let/ec jreturn
        (set! _route (JR.send (JR.get-field f_routes this) jm_get_1 _layer))
        (jreturn (if (JR.null? _route) 0.0 (JR.get-field f_speed _route))))))
    (define/public (jm_found_1 _layer)
    (let ([_route JR.null])
      (let/ec jreturn
        (set! _route (JR.send (JR.get-field f_routes this) jm_get_1 _layer))
        (jreturn (and (and (and (not (JR.null? _route)) (not (JR.get-field f_pending _route))) (not (JR.get-field f_failedRefresh _route))) (not (JR.send (JR.get-field f_points _route) jm_isEmpty_0)))))))
    (define/public (jm_paint_4 _layer _graphics _x _y)
    (let ([_route JR.null][_previous JR.null][_startX JR.null][_startY JR.null][_node JR.null][_nextX JR.null][_nextY JR.null][_index JR.null])
      (let/ec jreturn
        (set! _route (JR.send (JR.get-field f_routes this) jm_get_1 _layer))
        (when (or (JR.null? _route) (JR.get-field f_pending _route))
            (begin
            (jreturn (void))))
        (set! _previous (JR.send _graphics jm_getColor_0))
        (JR.send _graphics jm_setColor_1 #x4a4a4a)
        (set! _startX (JR.i32 (+ _x (JR.idiv (JR.get-field f_width (JR.get-field f_gdObject _layer)) 2))))
        (set! _startY (JR.i32 (+ _y (JR.idiv (JR.get-field f_height (JR.get-field f_gdObject _layer)) 2))))
        (begin
            (set! _index (JR.get-field f_next _route))
            (let/ec jbreak (let jloop () (when (< _index (JR.send (JR.get-field f_points _route) jm_size_0))
                (let/ec jcontinue
            (set! _node (JR.send (JR.get-field f_points _route) jm_get_1 _index))
            (set! _nextX (JR.i32 (+ (JR.i32 (- (JR.i32 (+ _x (vector-ref _node 0))) (JR.send (JR.get-field f_gdObject _layer) jm_X_0))) (JR.idiv (JR.get-field f_width (JR.get-field f_gdObject _layer)) 2))))
            (set! _nextY (JR.i32 (+ (JR.i32 (- (JR.i32 (+ _y (vector-ref _node 1))) (JR.send (JR.get-field f_gdObject _layer) jm_Y_0))) (JR.idiv (JR.get-field f_height (JR.get-field f_gdObject _layer)) 2))))
            (JR.send _graphics jm_drawLine_4 _startX _startY _nextX _nextY)
            (JR.send _graphics jm_drawLine_4 _startX (JR.i32 (+ _startY 1)) _nextX (JR.i32 (+ _nextY 1)))
            (set! _startX _nextX)
            (set! _startY _nextY))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send _graphics jm_setColor_1 _previous))))
    (define/public (jm_limit_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_speedLimits this) jm_getOrDefault_2 _layer 0.0)))))
    (define/public (jm_setSpeedLimit_2 _layer _limit)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_speedLimits this) jm_put_2 _layer (max 0 _limit)))))
    (define/public (jm_containsObstacle_1 _obstacle)
    (let ()
      (let/ec jreturn
        (jreturn (and (not (= (string-length (JR.get-field f_navigationCells this)) 0)) (JR.contains (JR.get-field f_navigationObstacles this) (JR.concat (JR.concat "|" (JR.get-field f_name (JR.get-field f_gdObject _obstacle))) "|")))))))
    (define/public (jm_traversable_2 _x _y)
    (let ()
      (let/ec jreturn
        (jreturn (> (JR.send this jm_cost_4 _x _y 0 0) 0.0)))))
    (define/public (jm_setNavigation_8 _cells _x _y _width _height _cellWidth _cellHeight _obstacles)
    (let ()
      (let/ec jreturn
        (when (and (and (and (and (and (and (and (= (JR.get-field f_columns this) _width) (= (JR.get-field f_rows this) _height)) (= (JR.get-field f_originX this) _x)) (= (JR.get-field f_originY this) _y)) (= (JR.get-field f_cellWidth this) _cellWidth)) (= (JR.get-field f_cellHeight this) _cellHeight)) (equal? (JR.get-field f_navigationCells this) _cells)) (equal? (JR.get-field f_navigationObstacles this) _obstacles))
            (begin
            (jreturn (void))))
        (when (or (or (not (= (string-length _cells) (JR.i32 (* _width _height)))) (< _cellWidth 1)) (< _cellHeight 1))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Invalid scene navigation dimensions"))))
        (JR.set-field! f_provider this (JR.send (GDPathMotion.jstatic_factory) jm_bake_3 _cells _width _height))
        (JR.set-field! f_navigationCells this _cells)
        (JR.set-field! f_navigationObstacles this _obstacles)
        (JR.set-field! f_originX this _x)
        (JR.set-field! f_originY this _y)
        (JR.set-field! f_columns this _width)
        (JR.set-field! f_rows this _height)
        (JR.set-field! f_cellWidth this _cellWidth)
        (JR.set-field! f_cellHeight this _cellHeight))))
    (define/public (jm_distanceSquared_1 _layer)
    (let ([_route JR.null][_dx JR.null][_dy JR.null])
      (let/ec jreturn
        (set! _route (JR.send (JR.get-field f_routes this) jm_get_1 _layer))
        (when (JR.null? _route)
            (begin
            (jreturn 0)))
        (set! _dx (JR.i32 (- (JR.send (JR.get-field f_gdObject _layer) jm_X_0) (JR.get-field f_targetX _route))))
        (set! _dy (JR.i32 (- (JR.send (JR.get-field f_gdObject _layer) jm_Y_0) (JR.get-field f_targetY _route))))
        (jreturn (JR.castIntegral 'INT (+ (* _dx _dx) (* _dy _dy)))))))
    (define/public (jm_moving_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send this jm_found_1 _layer) (> (JR.send this jm_speed_1 _layer) 0.0))))))
    (define/public (jm_reached_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (not (JR.send (JR.get-field f_routes this) jm_containsKey_1 _layer))))))
    (define/public (jm_stepNavigation_12 _layer _state _behavior _elapsed _speed _acceleration _rotate _rotation _offset _prefix _directions _directionOffset)
    (let ([_width JR.null][_height JR.null][_route JR.null][_angle JR.null][_direction JR.null][_animation JR.null])
      (let/ec jreturn
        (when (not (JR.send _state jm_enabled_2 _layer _behavior))
            (begin
            (JR.send (JR.get-field f_routes this) jm_remove_1 _layer)
            (jreturn (void))))
        (set! _width (max 1 (JR.get-field f_cellWidth this)))
        (set! _height (max 1 (JR.get-field f_cellHeight this)))
        (JR.send this jm_step_13 _layer _elapsed _width _height #t _speed _acceleration _rotate _rotation _offset 0 (JR.get-field f_originX this) (JR.get-field f_originY this))
        (when (or (or (not (JR.send this jm_moving_1 _layer)) (<= _directions 0)) (= (string-length _prefix) 0))
            (begin
            (jreturn (void))))
        (set! _route (JR.send (JR.get-field f_routes this) jm_get_1 _layer))
        (set! _angle (- (JR.get-field f_heading _route) _directionOffset))
        (set! _direction (floorMod (JR.castIntegral 'INT (JR.round JR.d2l (/ (* _angle (JR.toDouble _directions)) 360.0))) _directions))
        (set! _animation (JR.send (JR.get-field f_gdObject _layer) jm_getAnimation_1 (JR.concat _prefix (JR.str _direction))))
        (when (JR.send (JR.get-field f_gdObject _layer) jm_setAnimation_1 _animation)
            (begin
            (JR.send _layer jm_resetAnimation_0))))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_provider this (GDPathMotion.jstatic_GRID))
        (JR.set-field! f_navigationCells this "")
        (JR.send (JR.get-field f_obstacles this) jm_clear_0)
        (JR.send (JR.get-field f_speedLimits this) jm_clear_0)
        (JR.send (JR.get-field f_grids this) jm_clear_0)
        (JR.send (JR.get-field f_routes this) jm_clear_0))))
    (define/public (jm_beginFrame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_obstacles this) jm_clear_0))))
    (define/public (jm_obstacles_3 _objects _blocked _cost)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_obstacles this) jm_add_1 (GDPathMotion_Obstacle.jnew_2 _objects (if _blocked (JR.i32 (- 1)) (max 1 _cost)))))))
    (define/public (jm_destination_3 _layer _x _y)
    (let ([_previous JR.null][_route JR.null][_grid JR.null])
      (let/ec jreturn
        (set! _previous (JR.send (JR.get-field f_routes this) jm_get_1 _layer))
        (when (and (and (not (JR.null? _previous)) (= (JR.get-field f_targetX _previous) _x)) (= (JR.get-field f_targetY _previous) _y))
            (begin
            (JR.set-field! f_failedRefresh _previous #f)
            (jreturn (void))))
        (set! _route (GDPathMotion_Route.jnew_3 (JR.get-field f_gdObject _layer) _x _y))
        (when (and (and (not (JR.null? _previous)) (eq? (JR.round JR.d2i (JR.get-field f_x _previous)) (JR.send (JR.get-field f_gdObject _layer) jm_X_0))) (eq? (JR.round JR.d2i (JR.get-field f_y _previous)) (JR.send (JR.get-field f_gdObject _layer) jm_Y_0)))
            (begin
            (JR.set-field! f_x _route (JR.get-field f_x _previous))
            (JR.set-field! f_y _route (JR.get-field f_y _previous))
            (JR.set-field! f_speed _route (JR.get-field f_speed _previous))
            (JR.set-field! f_angle _route (JR.get-field f_angle _previous))
            (JR.set-field! f_heading _route (JR.get-field f_heading _previous))))
        (JR.send (JR.get-field f_routes this) jm_put_2 _layer _route)
        (set! _grid (JR.send (JR.get-field f_grids this) jm_get_1 _layer))
        (when (not (JR.null? _grid))
            (begin
            (JR.send this jm_plan_8 _route _layer (vector-ref _grid 0) (vector-ref _grid 1) (not (= (vector-ref _grid 2) 0)) (vector-ref _grid 3) (vector-ref _grid 4) (vector-ref _grid 5))
            (when (and (and (and (and (JR.send (JR.get-field f_points _route) jm_isEmpty_0) (not (JR.null? _previous))) (< (JR.get-field f_next _previous) (JR.send (JR.get-field f_points _previous) jm_size_0))) (eq? (JR.round JR.d2i (JR.get-field f_x _previous)) (JR.send (JR.get-field f_gdObject _layer) jm_X_0))) (eq? (JR.round JR.d2i (JR.get-field f_y _previous)) (JR.send (JR.get-field f_gdObject _layer) jm_Y_0)))
                (begin
                (JR.set-field! f_failedRefresh _previous #t)
                (JR.send (JR.get-field f_routes this) jm_put_2 _layer _previous))))))))
    (define/public (jm_cellCost_6 _costs _index _x _y _borderX _borderY)
    (let ()
      (let/ec jreturn
        (when (= (vector-ref _costs _index) 0.0)
            (begin
            (vector-set! _costs _index (JR.send this jm_cost_4 _x _y _borderX _borderY))))
        (jreturn (vector-ref _costs _index)))))
    (define/public (jm_cost_4 _x _y _borderX _borderY)
    (let ([_col JR.null][_row JR.null][_rate JR.null][_obstacle JR.null][_obj JR.null][_i JR.null][_set JR.null])
      (let/ec jreturn
        (when (not (= (string-length (JR.get-field f_navigationCells this)) 0))
            (begin
            (set! _col (floorDiv (JR.i32 (- _x (JR.get-field f_originX this))) (JR.get-field f_cellWidth this)))
            (set! _row (floorDiv (JR.i32 (- _y (JR.get-field f_originY this))) (JR.get-field f_cellHeight this)))
            (when (or (or (or (< _col 0) (< _row 0)) (>= _col (JR.get-field f_columns this))) (>= _row (JR.get-field f_rows this)))
                (begin
                (jreturn (JR.toDouble (JR.i32 (- 1))))))
            (jreturn (JR.toDouble (if (eq? (JR.charAt (JR.get-field f_navigationCells this) (JR.i32 (+ (JR.i32 (* _row (JR.get-field f_columns this))) _col))) (char->integer #\1)) (JR.i32 (- 1)) 1)))))
        (set! _rate 1.0)
        (let/ec jbreak (JR.forEach (JR.get-field f_obstacles this) (lambda (_set)
                (let/ec jcontinue
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_objects _set) jm_size_0))
                    (let/ec jcontinue
                (set! _obstacle (JR.send (JR.get-field f_objects _set) jm_get_1 _i))
                (when (JR.send _obstacle jm_isDestroyed_0)
                    (begin
                    (jcontinue (void))))
                (set! _obj (JR.get-field f_gdObject _obstacle))
                (when (and (and (and (>= _x (JR.i32 (- (JR.send _obj jm_X_0) _borderX))) (< _x (JR.i32 (+ (JR.i32 (+ (JR.send _obj jm_X_0) (JR.get-field f_width _obj))) _borderX)))) (>= _y (JR.i32 (- (JR.send _obj jm_Y_0) _borderY)))) (< _y (JR.i32 (+ (JR.i32 (+ (JR.send _obj jm_Y_0) (JR.get-field f_height _obj))) _borderY))))
                    (begin
                    (when (< (JR.get-field f_cost _set) 0)
                        (begin
                        (jreturn (JR.toDouble (JR.i32 (- 1))))))
                    (set! _rate (max _rate (JR.get-field f_cost _set))))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))))
        (jreturn _rate))))
    (define/public (jm_plan_8 _route _layer _width _height _diagonal _border _offsetX _offsetY)
    (let ([_obj JR.null][_halfWidth JR.null][_halfHeight JR.null][_borderX JR.null][_borderY JR.null][_sx JR.null][_sy JR.null][_tx JR.null][_ty JR.null][_left JR.null][_top JR.null][_cols JR.null][_rows JR.null][_size JR.null][_start JR.null][_end JR.null][_distances JR.null][_costs JR.null][_parent JR.null][_visited JR.null][_queue JR.null][_id JR.null][_x JR.null][_y JR.null][_next JR.null][_px JR.null][_py JR.null][_cost JR.null][_d JR.null][_dx JR.null][_dy JR.null][_v JR.null])
      (let/ec jreturn
        (JR.set-field! f_pending _route #f)
        (set! _obj (JR.get-field f_gdObject _layer))
        (when (not (eq? (JR.get-field f_provider this) (GDPathMotion.jstatic_GRID)))
            (begin
            (JR.send this jm_findRoute_5 (JR.send _obj jm_X_0) (JR.send _obj jm_Y_0) (JR.get-field f_targetX _route) (JR.get-field f_targetY _route) (JR.get-field f_points _route))
            (jreturn (void))))
        (set! _halfWidth (if (or (JR.send _layer jm_hasPathOrigin_0) (not (= (string-length (JR.get-field f_navigationCells this)) 0))) 0 (JR.idiv (JR.get-field f_width _obj) 2)))
        (set! _halfHeight (if (or (JR.send _layer jm_hasPathOrigin_0) (not (= (string-length (JR.get-field f_navigationCells this)) 0))) 0 (JR.idiv (JR.get-field f_height _obj) 2)))
        (set! _borderX (JR.i32 (+ _halfWidth _border)))
        (set! _borderY (JR.i32 (+ _halfHeight _border)))
        (set! _sx (floorDiv (JR.i32 (- (JR.i32 (+ (JR.send _obj jm_X_0) _halfWidth)) _offsetX)) _width))
        (set! _sy (floorDiv (JR.i32 (- (JR.i32 (+ (JR.send _obj jm_Y_0) _halfHeight)) _offsetY)) _height))
        (set! _tx (floorDiv (JR.i32 (- (JR.i32 (+ (JR.get-field f_targetX _route) _halfWidth)) _offsetX)) _width))
        (set! _ty (floorDiv (JR.i32 (- (JR.i32 (+ (JR.get-field f_targetY _route) _halfHeight)) _offsetY)) _height))
        (when (and (or (not (= _sx _tx)) (not (= _sy _ty))) (< (JR.send this jm_cost_4 (JR.i32 (+ (JR.i32 (+ _offsetX (JR.i32 (* _tx _width)))) (JR.idiv _width 2))) (JR.i32 (+ (JR.i32 (+ _offsetY (JR.i32 (* _ty _height)))) (JR.idiv _height 2))) _borderX _borderY) 0.0))
            (begin
            (jreturn (void))))
        (set! _left (JR.i32 (- (min _sx _tx) 32)))
        (set! _top (JR.i32 (- (min _sy _ty) 32)))
        (set! _cols (JR.i32 (+ (JR.i32 (abs (JR.i32 (- _tx _sx)))) 65)))
        (set! _rows (JR.i32 (+ (JR.i32 (abs (JR.i32 (- _ty _sy)))) 65)))
        (when (or (or (< _cols 1) (< _rows 1)) (> (JR.i64 (* (JR.castIntegral 'LONG _cols) _rows)) 1000000))
            (begin
            (jreturn (void))))
        (set! _size (JR.i32 (* _cols _rows)))
        (set! _start (JR.i32 (- (JR.i32 (+ (JR.i32 (* (JR.i32 (- _sy _top)) _cols)) _sx)) _left)))
        (set! _end (JR.i32 (- (JR.i32 (+ (JR.i32 (* (JR.i32 (- _ty _top)) _cols)) _tx)) _left)))
        (set! _distances (JR.newTypedArray #\D 0.0 _size))
        (set! _costs (JR.newTypedArray #\D 0.0 _size))
        (set! _parent (JR.newTypedArray #\I 0 _size))
        (set! _visited (JR.newTypedArray #\Z #f _size))
        (set! _queue (PriorityQueue.jnew_0))
        (JR.send _queue jm_add_1 (GDPathMotion_Node.jnew_2 _start 0))
        (let/ec jbreak (let jloop () (when (not (JR.send _queue jm_isEmpty_0))
                (let/ec jcontinue
            (set! _id (JR.get-field f_id (JR.send _queue jm_remove_0)))
            (when (vector-ref _visited _id)
                (begin
                (jcontinue (void))))
            (vector-set! _visited _id #t)
            (when (= _id _end)
                (begin
                (jbreak (void))))
            (set! _x (JR.irem _id _cols))
            (set! _y (JR.idiv _id _cols))
            (begin
                (set! _dy (JR.i32 (- 1)))
                (let/ec jbreak (let jloop () (when (<= _dy 1)
                    (let/ec jcontinue
                (begin
                    (set! _dx (JR.i32 (- 1)))
                    (let/ec jbreak (let jloop () (when (<= _dx 1)
                        (let/ec jcontinue
                    (when (or (or (or (or (and (not _diagonal) (not (= (JR.i32 (* _dx _dy)) 0))) (< (JR.i32 (+ _x _dx)) 0)) (>= (JR.i32 (+ _x _dx)) _cols)) (< (JR.i32 (+ _y _dy)) 0)) (>= (JR.i32 (+ _y _dy)) _rows))
                        (begin
                        (jcontinue (void))))
                    (set! _next (JR.i32 (+ (JR.i32 (+ _id _dx)) (JR.i32 (* _dy _cols)))))
                    (when (vector-ref _visited _next)
                        (begin
                        (jcontinue (void))))
                    (set! _px (JR.i32 (+ (JR.i32 (+ _offsetX (JR.i32 (* (JR.i32 (+ (JR.i32 (+ _x _dx)) _left)) _width)))) (JR.idiv _width 2))))
                    (set! _py (JR.i32 (+ (JR.i32 (+ _offsetY (JR.i32 (* (JR.i32 (+ (JR.i32 (+ _y _dy)) _top)) _height)))) (JR.idiv _height 2))))
                    (set! _cost (JR.send this jm_cellCost_6 _costs _next _px _py _borderX _borderY))
                    (when (or (< _cost 0.0) (and (not (= (JR.i32 (* _dx _dy)) 0)) (or (< (JR.send this jm_cellCost_6 _costs (JR.i32 (- _next _dx)) (JR.i32 (- _px (JR.i32 (* _dx _width)))) _py _borderX _borderY) 0.0) (< (JR.send this jm_cellCost_6 _costs (JR.i32 (- _next (JR.i32 (* _dy _cols)))) _px (JR.i32 (- _py (JR.i32 (* _dy _height)))) _borderX _borderY) 0.0))))
                        (begin
                        (jcontinue (void))))
                    (set! _d (+ (vector-ref _distances _id) (* (hypot (JR.i32 (* _dx _width)) (JR.i32 (* _dy _height))) _cost)))
                    (when (and (not (= (vector-ref _distances _next) 0.0)) (<= (vector-ref _distances _next) _d))
                        (begin
                        (jcontinue (void))))
                    (vector-set! _distances _next _d)
                    (vector-set! _parent _next _id)
                    (JR.send _queue jm_add_1 (GDPathMotion_Node.jnew_2 _next (+ _d (hypot (JR.i32 (* (JR.i32 (- (JR.i32 (- (JR.i32 (- _tx _x)) _dx)) _left)) _width)) (JR.i32 (* (JR.i32 (- (JR.i32 (- (JR.i32 (- _ty _y)) _dy)) _top)) _height)))))))
                        (set! _dx (JR.i32 (+ _dx 1))) (jloop))))))
                    (set! _dy (JR.i32 (+ _dy 1))) (jloop)))))) (jloop))))
        (when (not (vector-ref _visited _end))
            (begin
            (jreturn (void))))
        (JR.send (JR.get-field f_points _route) jm_add_1 (JR.typedArray #\I (vector (JR.get-field f_targetX _route) (JR.get-field f_targetY _route))))
        (when (not (= _end _start))
            (begin
            (begin
                (set! _v (vector-ref _parent _end))
                (let/ec jbreak (let jloop () (when (not (= _v _start))
                    (let/ec jcontinue
                (JR.send (JR.get-field f_points _route) jm_add_1 (JR.typedArray #\I (vector (JR.i32 (- (JR.i32 (+ (JR.i32 (+ _offsetX (JR.i32 (* (JR.i32 (+ (JR.irem _v _cols) _left)) _width)))) (JR.idiv _width 2))) _halfWidth)) (JR.i32 (- (JR.i32 (+ (JR.i32 (+ _offsetY (JR.i32 (* (JR.i32 (+ (JR.idiv _v _cols) _top)) _height)))) (JR.idiv _height 2))) _halfHeight))))))
                    (set! _v (vector-ref _parent _v)) (jloop)))))))
        (Collections.jm_reverse_1 (JR.get-field f_points _route)))))
    (define/public (jm_findRoute_5 _x _y _tx _ty _points)
    (let ([_path JR.null][_i JR.null])
      (let/ec jreturn
        (when (or (not (JR.send this jm_traversable_2 _x _y)) (not (JR.send this jm_traversable_2 _tx _ty)))
            (begin
            (jreturn (void))))
        (set! _path (JR.send (JR.get-field f_provider this) jm_findPath_4 (+ (floorDiv (JR.i32 (- _x (JR.get-field f_originX this))) (JR.get-field f_cellWidth this)) (JR.f32 0.5)) (+ (floorDiv (JR.i32 (- _y (JR.get-field f_originY this))) (JR.get-field f_cellHeight this)) (JR.f32 0.5)) (+ (floorDiv (JR.i32 (- _tx (JR.get-field f_originX this))) (JR.get-field f_cellWidth this)) (JR.f32 0.5)) (+ (floorDiv (JR.i32 (- _ty (JR.get-field f_originY this))) (JR.get-field f_cellHeight this)) (JR.f32 0.5))))
        (when (= (JR.length _path) 0)
            (begin
            (jreturn (void))))
        (begin
            (set! _i 3)
            (let/ec jbreak (let jloop () (when (< _i (JR.i32 (- (JR.length _path) 3)))
                (let/ec jcontinue
            (JR.send _points jm_add_1 (JR.typedArray #\I (vector (JR.i32 (+ (JR.get-field f_originX this) (JR.round JR.d2i (JR.f32 (* (vector-ref _path _i) (JR.f32 (JR.get-field f_cellWidth this))))))) (JR.i32 (+ (JR.get-field f_originY this) (JR.round JR.d2i (JR.f32 (* (vector-ref _path (JR.i32 (+ _i 1))) (JR.f32 (JR.get-field f_cellHeight this)))))))))))
                (set! _i (JR.i32 (+ _i 3))) (jloop)))))
        (JR.send _points jm_add_1 (JR.typedArray #\I (vector _tx _ty))))))
    (define/public (jm_step_13 _layer _milliseconds _cellWidth _cellHeight _diagonal _speed _acceleration _rotate _rotationSpeed _offset _border _offsetX _offsetY)
    (let ([_route JR.null][_obj JR.null][_seconds JR.null][_limitSpeed JR.null][_remaining JR.null][_point JR.null][_dx JR.null][_dy JR.null][_distance JR.null][_turn JR.null][_limit JR.null])
      (let/ec jreturn
        (set! _route (JR.send (JR.get-field f_routes this) jm_get_1 _layer))
        (when (not (JR.send (JR.get-field f_grids this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_grids this) jm_put_2 _layer (JR.typedArray #\I (vector (max 1 _cellWidth) (max 1 _cellHeight) (if _diagonal 1 0) _border _offsetX _offsetY)))))
        (when (or (JR.null? _route) (<= _milliseconds 0))
            (begin
            (jreturn (void))))
        (set! _obj (JR.get-field f_gdObject _layer))
        (when (JR.get-field f_pending _route)
            (begin
            (JR.send this jm_plan_8 _route _layer (max 1 _cellWidth) (max 1 _cellHeight) _diagonal _border _offsetX _offsetY)))
        (set! _seconds (* (JR.toDouble _milliseconds) 0.001))
        (set! _limitSpeed (JR.send (JR.get-field f_speedLimits this) jm_getOrDefault_2 _layer _speed))
        (JR.set-field! f_speed _route (if (> _acceleration 0.0) (min _limitSpeed (+ (JR.get-field f_speed _route) (* _acceleration _seconds))) _limitSpeed))
        (set! _remaining (* (JR.get-field f_speed _route) _seconds))
        (let/ec jbreak (let jloop () (when (and (< (JR.get-field f_next _route) (JR.send (JR.get-field f_points _route) jm_size_0)) (> _remaining 0.0))
                (let/ec jcontinue
            (set! _point (JR.send (JR.get-field f_points _route) jm_get_1 (JR.get-field f_next _route)))
            (set! _dx (- (vector-ref _point 0) (JR.get-field f_x _route)))
            (set! _dy (- (vector-ref _point 1) (JR.get-field f_y _route)))
            (set! _distance (hypot _dx _dy))
            (when (> _distance 0.0)
                (begin
                (JR.set-field! f_heading _route (toDegrees (atan2 _dy _dx)))))
            (when (and _rotate (> _distance 0.0))
                (begin
                (set! _turn (IEEEremainder (- (+ (JR.get-field f_heading _route) _offset) (JR.get-field f_angle _route)) 360))
                (set! _limit (* _rotationSpeed _seconds))
                (JR.update! (JR.get-field f_angle _route) jold (+ jold (max (- _limit) (min _turn _limit))))
                (JR.send _obj jm_setAngle_2 (JR.castIntegral 'SHORT (JR.round JR.d2i (JR.get-field f_angle _route))) _layer)))
            (if (<= _distance _remaining)
                (begin
                (JR.set-field! f_x _route (JR.toDouble (vector-ref _point 0)))
                (JR.set-field! f_y _route (JR.toDouble (vector-ref _point 1)))
                (set! _remaining (- _remaining _distance))
                (JR.update! (JR.get-field f_next _route) jold (JR.i32 (+ jold 1))))
                (begin
                (JR.update! (JR.get-field f_x _route) jold (+ jold (JR.fdiv (* _dx _remaining) _distance)))
                (JR.update! (JR.get-field f_y _route) jold (+ jold (JR.fdiv (* _dy _remaining) _distance)))
                (jbreak (void))))) (jloop))))
        (when (not (JR.send (JR.get-field f_points _route) jm_isEmpty_0))
            (begin
            (JR.send _obj jm_setX_1 (JR.castIntegral 'INT (JR.round JR.d2i (JR.get-field f_x _route))))
            (JR.send _obj jm_setY_1 (JR.castIntegral 'INT (JR.round JR.d2i (JR.get-field f_y _route))))
            (JR.send _layer jm_updatePosition_0)))
        (when (>= (JR.get-field f_next _route) (JR.send (JR.get-field f_points _route) jm_size_0))
            (begin
            (JR.send (JR.get-field f_routes this) jm_remove_1 _layer))))))))
(define (GDPathMotion.jclassValue) GDPathMotion%)
(JR.registerType "GDPathMotion" GDPathMotion%)

(define GDPathMotion.jcell_GRID 'jnone)
(define (GDPathMotion.jstatic_GRID)
  (when (eq? GDPathMotion.jcell_GRID 'jnone) (set! GDPathMotion.jcell_GRID (let* (
      [janon_m1 (lambda (janonSelf _x _y _tx _ty) (let ([this janonSelf])
    (let ()
      (let/ec jreturn
            (jreturn (JR.newTypedArray #\F 0.0 0))))))]
      [janon (new (class GDPathMotion_Navigation% (super-new)
        (define/override (jm_findPath_4 _x _y _tx _ty) (janon_m1 janonThis _x _y _tx _ty))) [jclass "GDPathMotion_Navigation"])])
    janon)))
  GDPathMotion.jcell_GRID)
(define (GDPathMotion.jsetstatic_GRID value) (set! GDPathMotion.jcell_GRID value))

(define GDPathMotion.jcell_factory 'jnone)
(define (GDPathMotion.jstatic_factory)
  (when (eq? GDPathMotion.jcell_factory 'jnone) (set! GDPathMotion.jcell_factory (let* (
      [janon_m1 (lambda (janonSelf _cells _columns _rows) (let ([this janonSelf])
    (let ()
      (let/ec jreturn
            (jreturn (GDPathMotion.jstatic_GRID))))))]
      [janon (new (class GDPathMotion_NavigationFactory% (super-new)
        (define/override (jm_bake_3 _cells _columns _rows) (janon_m1 janonThis _cells _columns _rows))) [jclass "GDPathMotion_NavigationFactory"])])
    janon)))
  GDPathMotion.jcell_factory)
(define (GDPathMotion.jsetstatic_factory value) (set! GDPathMotion.jcell_factory value))

(define GDPathMotion.jcell_EMPTY 'jnone)
(define (GDPathMotion.jstatic_EMPTY)
  (when (eq? GDPathMotion.jcell_EMPTY 'jnone) (set! GDPathMotion.jcell_EMPTY (GDPathMotion.jnew_0)))
  GDPathMotion.jcell_EMPTY)
(define (GDPathMotion.jsetstatic_EMPTY value) (set! GDPathMotion.jcell_EMPTY value))

(define (GDPathMotion.jinit_0 this)
    (set-field! f_provider this (GDPathMotion.jstatic_GRID))
    (set-field! f_obstacles this (ArrayList.jnew_0))
    (set-field! f_speedLimits this (WeakHashMap.jnew_0))
    (set-field! f_grids this (WeakHashMap.jnew_0))
    (set-field! f_routes this (WeakHashMap.jnew_0))
    (set-field! f_navigationCells this "")
    
    
    
    
    
    
    (set-field! f_navigationObstacles this "")
  (void))
(define (GDPathMotion.jnew_0)
  (define this (new GDPathMotion% [jclass "GDPathMotion"]))
  (GDPathMotion.jinit_0 this)
  this)

(define (GDPathMotion.jm_registerNavigation_1 _factory)
    (let ()
      (let/ec jreturn
        (set! GDPathMotion.jcell_factory _factory))))

; Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
(define GDPathMotion_Navigation%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPathMotion_Navigation")
    (define/public (jm_findPath_4 _startX _startY _endX _endY)
      (raise (JR.newException "AbstractMethodError" "findPath")))))
(define (GDPathMotion_Navigation.jclassValue) GDPathMotion_Navigation%)
(JR.registerType "GDPathMotion_Navigation" GDPathMotion_Navigation%)

(define (GDPathMotion_Navigation.jinit_0 this)
  (void))
(define (GDPathMotion_Navigation.jnew_0)
  (define this (new GDPathMotion_Navigation% [jclass "GDPathMotion_Navigation"]))
  (GDPathMotion_Navigation.jinit_0 this)
  this)


(define GDPathMotion_NavigationFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPathMotion_NavigationFactory")
    (define/public (jm_bake_3 _cells _columns _rows)
      (raise (JR.newException "AbstractMethodError" "bake")))))
(define (GDPathMotion_NavigationFactory.jclassValue) GDPathMotion_NavigationFactory%)
(JR.registerType "GDPathMotion_NavigationFactory" GDPathMotion_NavigationFactory%)

(define (GDPathMotion_NavigationFactory.jinit_0 this)
  (void))
(define (GDPathMotion_NavigationFactory.jnew_0)
  (define this (new GDPathMotion_NavigationFactory% [jclass "GDPathMotion_NavigationFactory"]))
  (GDPathMotion_NavigationFactory.jinit_0 this)
  this)


(define GDPathMotion_Obstacle%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPathMotion_Obstacle")
    (field [f_objects JR.null])
    (field [f_cost 0.0])))
(define (GDPathMotion_Obstacle.jclassValue) GDPathMotion_Obstacle%)
(JR.registerType "GDPathMotion_Obstacle" GDPathMotion_Obstacle%)

(define (GDPathMotion_Obstacle.jinit_2 this _objects _cost)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_objects this _objects)
            (JR.set-field! f_cost this _cost))))
(define (GDPathMotion_Obstacle.jnew_2 _objects _cost)
  (define this (new GDPathMotion_Obstacle% [jclass "GDPathMotion_Obstacle"]))
  (GDPathMotion_Obstacle.jinit_2 this _objects _cost)
  this)


(define GDPathMotion_Node%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPathMotion_Node")
    (field [f_id 0])
    (field [f_score 0.0])
    (define/public (jm_compareTo_1 _other)
    (let ()
      (let/ec jreturn
            (jreturn (Double.jm_compare_2 (JR.get-field f_score this) (JR.get-field f_score _other))))))))
(define (GDPathMotion_Node.jclassValue) GDPathMotion_Node%)
(JR.registerType "GDPathMotion_Node" GDPathMotion_Node%)

(define (GDPathMotion_Node.jinit_2 this _id _score)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_id this _id)
            (JR.set-field! f_score this _score))))
(define (GDPathMotion_Node.jnew_2 _id _score)
  (define this (new GDPathMotion_Node% [jclass "GDPathMotion_Node"]))
  (GDPathMotion_Node.jinit_2 this _id _score)
  this)


(define GDPathMotion_Route%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDPathMotion_Route")
    (field [f_points JR.null])
    (field [f_x 0.0])
    (field [f_y 0.0])
    (field [f_speed 0.0])
    (field [f_angle 0.0])
    (field [f_heading 0.0])
    (field [f_targetX 0])
    (field [f_targetY 0])
    (field [f_next 0])
    (field [f_pending #f])
    (field [f_failedRefresh #f])))
(define (GDPathMotion_Route.jclassValue) GDPathMotion_Route%)
(JR.registerType "GDPathMotion_Route" GDPathMotion_Route%)

(define (GDPathMotion_Route.jinit_3 this _anyType _x _y)
        (set-field! f_points this (ArrayList.jnew_0))
        
        
        
        
        
        
        
        
        (set-field! f_pending this #t)
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_x this (JR.toDouble (JR.send _anyType jm_X_0)))
            (JR.set-field! f_y this (JR.toDouble (JR.send _anyType jm_Y_0)))
            (JR.set-field! f_angle this (JR.toDouble (JR.send _anyType jm_Angle_0)))
            (JR.set-field! f_targetX this _x)
            (JR.set-field! f_targetY this _y))))
(define (GDPathMotion_Route.jnew_3 _anyType _x _y)
  (define this (new GDPathMotion_Route% [jclass "GDPathMotion_Route"]))
  (GDPathMotion_Route.jinit_3 this _anyType _x _y)
  this)




