#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/util/WeakHashMap.rkt")
(lazy-require ["../../../../org/allbinary/game/layer/GDGameLayer.rkt" (GDGameLayer.jstatic_NO_TILE_SURFACES)])
(provide (all-defined-out))

; Top-down controls integrated in seconds, retaining subpixel motion between frames. 
(define GDTopDownMotion%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDTopDownMotion")
    (field [f_motions JR.null])
    (field [f_bounds JR.null])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_motions this) jm_clear_0)
        (JR.send (JR.get-field f_bounds this) jm_clear_0))))
    (define/public (jm_grid_4 _layer _cellSize _offsetX _offsetY)
    (let ([_motion JR.null])
      (let/ec jreturn
        (set! _motion (JR.send this jm_motion_1 _layer))
        (JR.set-field! f_cellSize _motion _cellSize)
        (JR.set-field! f_offsetX _motion _offsetX)
        (JR.set-field! f_offsetY _motion _offsetY))))
    (define/public (jm_usesGrid_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.send (JR.get-field f_motions this) jm_containsKey_1 _layer) (> (JR.get-field f_cellSize (JR.send (JR.get-field f_motions this) jm_get_1 _layer)) 0))))))
    (define/public (jm_velocity_2 _layer _horizontal)
    (let ([_motion JR.null])
      (let/ec jreturn
        (set! _motion (JR.send this jm_motion_1 _layer))
        (jreturn (if _horizontal (JR.get-field f_vx _motion) (JR.get-field f_vy _motion))))))
    (define/public (jm_angle_1 _layer)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_movementAngle (JR.send this jm_motion_1 _layer))))))
    (define/public (jm_animateDirection_4 _layer _prefix _directions _offset)
    (let ([_body JR.null][_degrees JR.null][_heading JR.null][_animation JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_motion_1 _layer))
        (when (or (< _directions 1) (not (JR.send this jm_moving_1 _layer)))
            (begin
            (jreturn (void))))
        (set! _degrees (- (toDegrees (atan2 (JR.get-field f_vy _body) (JR.get-field f_vx _body))) _offset))
        (set! _heading (floorMod (JR.castIntegral 'INT (JR.round JR.d2l (/ (* _degrees (JR.toDouble _directions)) 360.0))) _directions))
        (set! _animation (JR.send (JR.get-field f_gdObject _layer) jm_getAnimation_1 (JR.concat _prefix (JR.str _heading))))
        (when (JR.send (JR.get-field f_gdObject _layer) jm_setAnimation_1 _animation)
            (begin
            (JR.send _layer jm_resetAnimation_0))))))
    (define/public (jm_active_3 _layer _state _behavior)
    (let ([_body JR.null])
      (let/ec jreturn
        (when (JR.send _state jm_enabled_2 _layer _behavior)
            (begin
            (jreturn #t)))
        (set! _body (JR.send this jm_motion_1 _layer))
        (JR.set-field! f_controls _body 0)
        (JR.set-field! f_vx _body 0.0)
        (JR.set-field! f_vy _body 0.0)
        (JR.set-field! f_remainderX _body 0.0)
        (JR.set-field! f_remainderY _body 0.0)
        (JR.set-field! f_brakingX _body #f)
        (JR.set-field! f_brakingY _body #f)
        (JR.send (JR.get-field f_barriers _body) jm_clear_0)
        (jreturn #f))))
    (define/public (jm_usePixelIsometry_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pixelIsometric (JR.send this jm_motion_1 _layer) #t))))
    (define/public (jm_needsBounds_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_bounds this) jm_isEmpty_0)))))
    (define/public (jm_registerBounds_5 _name _animation _originX _originY _polygons)
    (let ([_rectangles JR.null][_left JR.null][_right JR.null][_top JR.null][_bottom JR.null][_i JR.null][_points JR.null])
      (let/ec jreturn
        (set! _rectangles (ArrayList.jnew_0))
        (let/ec jbreak (JR.forEach _polygons (lambda (_points)
                (let/ec jcontinue
            (when (< (JR.length _points) 6)
                (begin
                (jcontinue (void))))
            (set! _left (vector-ref _points 0))
            (set! _right _left)
            (set! _top (vector-ref _points 1))
            (set! _bottom _top)
            (begin
                (set! _i 2)
                (let/ec jbreak (let jloop () (when (< _i (JR.length _points))
                    (let/ec jcontinue
                (set! _left (min _left (vector-ref _points _i)))
                (set! _right (max _right (vector-ref _points _i)))
                (set! _top (min _top (vector-ref _points (JR.i32 (+ _i 1)))))
                (set! _bottom (max _bottom (vector-ref _points (JR.i32 (+ _i 1))))))
                    (set! _i (JR.i32 (+ _i 2))) (jloop)))))
            (when (and (> _right _left) (> _bottom _top))
                (begin
                (JR.send _rectangles jm_add_1 (JR.typedArray #\I (vector (JR.castIntegral 'INT (floor (- _left _originX))) (JR.castIntegral 'INT (floor (- _top _originY))) (JR.castIntegral 'INT (ceil (- _right _originX))) (JR.castIntegral 'INT (ceil (- _bottom _originY))))))))))))
        (JR.send (JR.get-field f_bounds this) jm_put_2 (JR.concat (JR.concat _name "/") (JR.str _animation)) (JR.send _rectangles jm_toArray_1 (JR.newArray JR.null 0))))))
    (define/public (jm_motion_1 _layer)
    (let ()
      (let/ec jreturn
        (when (not (JR.send (JR.get-field f_motions this) jm_containsKey_1 _layer))
            (begin
            (JR.send (JR.get-field f_motions this) jm_put_2 _layer (GDTopDownMotion_Motion.jnew_0))))
        (jreturn (JR.send (JR.get-field f_motions this) jm_get_1 _layer)))))
    (define/public (jm_movingAround_3 _layer _center _tolerance)
    (let ([_body JR.null][_delta JR.null])
      (let/ec jreturn
        (when (not (JR.send this jm_moving_1 _layer))
            (begin
            (jreturn #f)))
        (set! _body (JR.send this jm_motion_1 _layer))
        (set! _delta (- (toDegrees (atan2 (JR.get-field f_vy _body) (JR.get-field f_vx _body))) _center))
        (jreturn (<= (abs (IEEEremainder _delta 360.0)) _tolerance)))))
    (define/public (jm_moving_1 _layer)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send (JR.get-field f_motions this) jm_get_1 _layer))
        (jreturn (and (not (JR.null? _body)) (or (not (= (JR.get-field f_vx _body) 0)) (not (= (JR.get-field f_vy _body) 0))))))))
    (define/public (jm_remappedControls_7 _layer _state _behavior _up _left _down _right)
    (let ()
      (let/ec jreturn
        (when (not (JR.send _state jm_enabled_2 _layer _behavior))
            (begin
            (jreturn (void))))
        (when (and (not (= (string-length _up) 0)) (JR.send _state jm_held_1 _up))
            (begin
            (JR.send this jm_control_2 _layer "Up")))
        (when (and (not (= (string-length _left) 0)) (JR.send _state jm_held_1 _left))
            (begin
            (JR.send this jm_control_2 _layer "Left")))
        (when (and (not (= (string-length _down) 0)) (JR.send _state jm_held_1 _down))
            (begin
            (JR.send this jm_control_2 _layer "Down")))
        (when (and (not (= (string-length _right) 0)) (JR.send _state jm_held_1 _right))
            (begin
            (JR.send this jm_control_2 _layer "Right"))))))
    (define/public (jm_control_2 _layer _name)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_motion_1 _layer))
        (when (JR.equalsIgnoreCase "Left" _name)
            (begin
            (JR.update! (JR.get-field f_controls _body) jold (bitwise-ior jold 1))))
        (when (JR.equalsIgnoreCase "Right" _name)
            (begin
            (JR.update! (JR.get-field f_controls _body) jold (bitwise-ior jold 2))))
        (when (JR.equalsIgnoreCase "Up" _name)
            (begin
            (JR.update! (JR.get-field f_controls _body) jold (bitwise-ior jold 4))))
        (when (JR.equalsIgnoreCase "Down" _name)
            (begin
            (JR.update! (JR.get-field f_controls _body) jold (bitwise-ior jold 8)))))))
    (define/public (jm_useNavigationCollision_1 _layer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_navigationCollision (JR.send this jm_motion_1 _layer) #t))))
    (define/public (jm_separate_2 _layer _obstacle)
    (let ([_body JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_motion_1 _layer))
        (when (not (JR.send (JR.get-field f_barriers _body) jm_contains_1 _obstacle))
            (begin
            (JR.send (JR.get-field f_barriers _body) jm_add_1 _obstacle)))
        (JR.send this jm_pushOut_3 _layer _obstacle _body))))
    (define/public (jm_pushOut_3 _layer _obstacle _body)
    (let ([_surfaces JR.null][_i JR.null][_key JR.null][_rectangle JR.null])
      (let/ec jreturn
        (set! _surfaces (JR.get-field f_tileSurfaces _obstacle))
        (when (not (eq? _surfaces (GDGameLayer.jstatic_NO_TILE_SURFACES)))
            (begin
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.length _surfaces))
                    (let/ec jcontinue
                (JR.send this jm_separateRectangle_6 _layer _body (JR.i32 (+ (JR.send _obstacle jm_getXP_0) (vector-ref _surfaces _i))) (JR.i32 (+ (JR.send _obstacle jm_getYP_0) (vector-ref _surfaces (JR.i32 (+ _i 1))))) (JR.i32 (+ (JR.send _obstacle jm_getXP_0) (vector-ref _surfaces (JR.i32 (+ _i 2))))) (JR.i32 (+ (JR.send _obstacle jm_getYP_0) (vector-ref _surfaces (JR.i32 (+ _i 3)))))))
                    (set! _i (JR.i32 (+ _i 4))) (jloop)))))
            (jreturn (void))))
        (set! _key (JR.concat (JR.concat (JR.get-field f_name (JR.get-field f_gdObject _obstacle)) "/") (JR.str (JR.get-field f_animation (JR.get-field f_gdObject _obstacle)))))
        (if (JR.send (JR.get-field f_bounds this) jm_containsKey_1 _key)
            (begin
            (let/ec jbreak (JR.forEach (JR.send (JR.get-field f_bounds this) jm_get_1 _key) (lambda (_rectangle)
                    (let/ec jcontinue
                (JR.send this jm_separateRectangle_6 _layer _body (JR.i32 (+ (JR.send _obstacle jm_getXP_0) (vector-ref _rectangle 0))) (JR.i32 (+ (JR.send _obstacle jm_getYP_0) (vector-ref _rectangle 1))) (JR.i32 (+ (JR.send _obstacle jm_getXP_0) (vector-ref _rectangle 2))) (JR.i32 (+ (JR.send _obstacle jm_getYP_0) (vector-ref _rectangle 3)))))))))
            (begin
            (JR.send this jm_separateRectangle_6 _layer _body (JR.send _obstacle jm_getXP_0) (JR.send _obstacle jm_getYP_0) (JR.i32 (+ (JR.send _obstacle jm_getXP_0) (JR.get-field f_width (JR.get-field f_gdObject _obstacle)))) (JR.i32 (+ (JR.send _obstacle jm_getYP_0) (JR.get-field f_height (JR.get-field f_gdObject _obstacle))))))))))
    (define/public (jm_separateRectangle_6 _layer _body _minX _minY _maxX _maxY)
    (let ([_x JR.null][_y JR.null][_key JR.null][_shapes JR.null][_shape JR.null])
      (let/ec jreturn
        (set! _x (JR.send _layer jm_getXP_0))
        (set! _y (JR.send _layer jm_getYP_0))
        (set! _key (JR.concat (JR.concat (JR.get-field f_name (JR.get-field f_gdObject _layer)) "/") (JR.str (JR.get-field f_animation (JR.get-field f_gdObject _layer)))))
        (set! _shapes (JR.send (JR.get-field f_bounds this) jm_get_1 _key))
        (if (not (JR.null? _shapes))
            (begin
            (let/ec jbreak (JR.forEach _shapes (lambda (_shape)
                    (let/ec jcontinue
                (JR.send this jm_resolveOverlap_6 _layer _body (JR.i32 (- (JR.i32 (+ (JR.send _layer jm_getXP_0) (vector-ref _shape 2))) _minX)) (JR.i32 (- (JR.i32 (- _maxX (JR.send _layer jm_getXP_0))) (vector-ref _shape 0))) (JR.i32 (- (JR.i32 (+ (JR.send _layer jm_getYP_0) (vector-ref _shape 3))) _minY)) (JR.i32 (- (JR.i32 (- _maxY (JR.send _layer jm_getYP_0))) (vector-ref _shape 1)))))))))
            (begin
            (JR.send this jm_resolveOverlap_6 _layer _body (JR.i32 (- (JR.i32 (+ _x (JR.get-field f_width (JR.get-field f_gdObject _layer)))) _minX)) (JR.i32 (- _maxX _x)) (JR.i32 (- (JR.i32 (+ _y (JR.get-field f_height (JR.get-field f_gdObject _layer)))) _minY)) (JR.i32 (- _maxY _y))))))))
    (define/public (jm_resolveOverlap_6 _layer _body _left _right _top _bottom)
    (let ([_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _x (JR.send _layer jm_getXP_0))
        (set! _y (JR.send _layer jm_getYP_0))
        (when (or (or (or (<= _left 0) (<= _right 0)) (<= _top 0)) (<= _bottom 0))
            (begin
            (jreturn (void))))
        (if (< (min _left _right) (min _top _bottom))
            (begin
            (JR.send _layer jm_setPosition_3 (JR.i32 (+ _x (if (< _left _right) (JR.i32 (- _left)) _right))) _y (JR.send _layer jm_getZP_0))
            (JR.set-field! f_vx _body 0.0)
            (JR.set-field! f_remainderX _body 0.0))
            (begin
            (JR.send _layer jm_setPosition_3 _x (JR.i32 (+ _y (if (< _top _bottom) (JR.i32 (- _top)) _bottom))) (JR.send _layer jm_getZP_0))
            (JR.set-field! f_vy _body 0.0)
            (JR.set-field! f_remainderY _body 0.0)))
        (JR.send _layer jm_updateGDObject_1 0))))
    (define/public (jm_ignoreDefaultControls_2 _layer _ignore)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_defaultControls (JR.send this jm_motion_1 _layer) (if _ignore 0 1)))))
    (define/public (jm_setting_3 _layer _speed _initial)
    (let ([_motion JR.null][_setting JR.null])
      (let/ec jreturn
        (set! _motion (JR.send this jm_motion_1 _layer))
        (set! _setting (if _speed (JR.get-field f_speedSetting _motion) (JR.get-field f_decelerationSetting _motion)))
        (jreturn (if (< _setting 0.0) _initial _setting)))))
    (define/public (jm_configure_3 _layer _speed _value)
    (let ()
      (let/ec jreturn
        (if _speed
            (begin
            (JR.set-field! f_speedSetting (JR.send this jm_motion_1 _layer) (max 0 _value)))
            (begin
            (JR.set-field! f_decelerationSetting (JR.send this jm_motion_1 _layer) (max 0 _value)))))))
    (define/public (jm_step_12 _layer _state _elapsed _initialControls _diagonals _defaultSpeed _acceleration _defaultDeceleration _rotate _turnRate _offset _movementOffset)
    (let ([_body JR.null][_speed JR.null][_defaults JR.null][_deceleration JR.null][_dt JR.null][_keys JR.null][_x JR.null][_y JR.null][_grid JR.null][_brakeX JR.null][_brakeY JR.null][_active JR.null][_heading JR.null][_goalX JR.null][_goalY JR.null][_difference JR.null][_limit JR.null][_projected JR.null][_dx JR.null][_dy JR.null][_diff JR.null][_change JR.null][_nextX JR.null][_nextY JR.null][_barrier JR.null])
      (let/ec jreturn
        (set! _body (JR.send this jm_motion_1 _layer))
        (set! _speed (if (< (JR.get-field f_speedSetting _body) 0) _defaultSpeed (JR.get-field f_speedSetting _body)))
        (set! _defaults (if (< (JR.get-field f_defaultControls _body) 0) _initialControls (= (JR.get-field f_defaultControls _body) 1)))
        (set! _deceleration (if (< (JR.get-field f_decelerationSetting _body) 0) _defaultDeceleration (JR.get-field f_decelerationSetting _body)))
        (set! _dt (* (max 0 _elapsed) 0.001))
        (set! _keys (JR.get-field f_controls _body))
        (JR.set-field! f_controls _body 0)
        (set! _x (JR.i32 (- (if (or (not (= (bitwise-and _keys 2) 0)) (and _defaults (JR.send _state jm_held_1 "Right"))) 1 0) (if (or (not (= (bitwise-and _keys 1) 0)) (and _defaults (JR.send _state jm_held_1 "Left"))) 1 0))))
        (set! _y (if (and (not _diagonals) (not (= _x 0))) 0 (JR.i32 (- (if (or (not (= (bitwise-and _keys 8) 0)) (and _defaults (JR.send _state jm_held_1 "Down"))) 1 0) (if (or (not (= (bitwise-and _keys 4) 0)) (and _defaults (JR.send _state jm_held_1 "Up"))) 1 0)))))
        (set! _grid (and (> (JR.get-field f_cellSize _body) 0) (= _movementOffset 0.0)))
        (set! _brakeX (and (and _grid (= _x 0)) (> (abs (JR.get-field f_vx _body)) 0.00001)))
        (set! _brakeY (and (and _grid (= _y 0)) (> (abs (JR.get-field f_vy _body)) 0.00001)))
        (when (and _brakeX (not (JR.get-field f_brakingX _body)))
            (begin
            (JR.set-field! f_targetX _body (GDTopDownMotion.jm_stoppingCell_5 (JR.send _layer jm_getXP_0) (JR.get-field f_vx _body) _deceleration (JR.get-field f_cellSize _body) (JR.get-field f_offsetX _body)))))
        (when (and _brakeY (not (JR.get-field f_brakingY _body)))
            (begin
            (JR.set-field! f_targetY _body (GDTopDownMotion.jm_stoppingCell_5 (JR.send _layer jm_getYP_0) (JR.get-field f_vy _body) _deceleration (JR.get-field f_cellSize _body) (JR.get-field f_offsetY _body)))))
        (JR.set-field! f_brakingX _body _brakeX)
        (JR.set-field! f_brakingY _body _brakeY)
        (set! _active (or (not (= _x 0)) (not (= _y 0))))
        (set! _heading (+ (atan2 _y _x) (toRadians _movementOffset)))
        (set! _goalX (if _active (* _speed (cos _heading)) (JR.toDouble 0)))
        (set! _goalY (if _active (* _speed (sin _heading)) (JR.toDouble 0)))
        (set! _difference (hypot (- _goalX (JR.get-field f_vx _body)) (- _goalY (JR.get-field f_vy _body))))
        (set! _limit (* _dt (if _active _acceleration _deceleration)))
        (if (<= _difference _limit)
            (begin
            (JR.set-field! f_vx _body _goalX)
            (JR.set-field! f_vy _body _goalY))
            (begin
            (JR.update! (JR.get-field f_vx _body) jold (+ jold (JR.fdiv (* (- _goalX (JR.get-field f_vx _body)) _limit) _difference)))
            (JR.update! (JR.get-field f_vy _body) jold (+ jold (JR.fdiv (* (- _goalY (JR.get-field f_vy _body)) _limit) _difference)))))
        (when _brakeX
            (begin
            (JR.set-field! f_vx _body (GDTopDownMotion.jm_arrivalVelocity_4 (JR.i32 (- (JR.get-field f_targetX _body) (JR.send _layer jm_getXP_0))) _speed _deceleration _dt))
            (when (not _diagonals)
                (begin
                (JR.set-field! f_vy _body 0.0)))))
        (when _brakeY
            (begin
            (JR.set-field! f_vy _body (GDTopDownMotion.jm_arrivalVelocity_4 (JR.i32 (- (JR.get-field f_targetY _body) (JR.send _layer jm_getYP_0))) _speed _deceleration _dt))
            (when (not _diagonals)
                (begin
                (JR.set-field! f_vx _body 0.0)))))
        (when (not (JR.send this jm_moving_1 _layer))
            (begin
            (JR.send (JR.get-field f_barriers _body) jm_clear_0)
            (jreturn (void))))
        (JR.set-field! f_movementAngle _body (toDegrees (atan2 (JR.get-field f_vy _body) (JR.get-field f_vx _body))))
        (if (JR.get-field f_pixelIsometric _body)
            (begin
            (set! _projected (* (sqrt 0.5) _dt))
            (JR.update! (JR.get-field f_remainderX _body) jold (+ jold (* (- (JR.get-field f_vx _body) (JR.get-field f_vy _body)) _projected)))
            (JR.update! (JR.get-field f_remainderY _body) jold (+ jold (* (* (+ (JR.get-field f_vx _body) (JR.get-field f_vy _body)) _projected) 0.5))))
            (begin
            (JR.update! (JR.get-field f_remainderX _body) jold (+ jold (* (JR.get-field f_vx _body) _dt)))
            (JR.update! (JR.get-field f_remainderY _body) jold (+ jold (* (JR.get-field f_vy _body) _dt)))))
        (set! _dx (JR.castIntegral 'INT (JR.get-field f_remainderX _body)))
        (set! _dy (JR.castIntegral 'INT (JR.get-field f_remainderY _body)))
        (JR.update! (JR.get-field f_remainderX _body) jold (- jold (JR.toDouble _dx)))
        (JR.update! (JR.get-field f_remainderY _body) jold (- jold (JR.toDouble _dy)))
        (when _rotate
            (begin
            (set! _diff (IEEEremainder (- (+ (toDegrees (atan2 (JR.get-field f_vy _body) (JR.get-field f_vx _body))) _offset) (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0))) 360))
            (JR.update! (JR.get-field f_remainderAngle _body) jold (+ jold (max (* (- _turnRate) _dt) (min _diff (* _turnRate _dt)))))
            (set! _change (JR.castIntegral 'INT (JR.get-field f_remainderAngle _body)))
            (JR.update! (JR.get-field f_remainderAngle _body) jold (- jold (JR.toDouble _change)))
            (when (not (= _change 0))
                (begin
                (JR.send (JR.get-field f_gdObject _layer) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.i32 (+ (JR.send (JR.get-field f_gdObject _layer) jm_Angle_0) _change))) _layer)))))
        (when (and _brakeX (= (JR.i32 (+ (JR.send _layer jm_getXP_0) _dx)) (JR.get-field f_targetX _body)))
            (begin
            (JR.set-field! f_vx _body 0.0)
            (JR.set-field! f_remainderX _body 0.0)))
        (when (and _brakeY (= (JR.i32 (+ (JR.send _layer jm_getYP_0) _dy)) (JR.get-field f_targetY _body)))
            (begin
            (JR.set-field! f_vy _body 0.0)
            (JR.set-field! f_remainderY _body 0.0)))
        (set! _nextX (JR.i32 (+ (JR.send _layer jm_getXP_0) _dx)))
        (set! _nextY (JR.i32 (+ (JR.send _layer jm_getYP_0) _dy)))
        (when (and (JR.get-field f_navigationCollision _body) (not (JR.send (JR.get-field f_navigation _state) jm_traversable_2 _nextX _nextY)))
            (begin
            (if (JR.send (JR.get-field f_navigation _state) jm_traversable_2 _nextX (JR.send _layer jm_getYP_0))
                (begin
                (set! _nextY (JR.send _layer jm_getYP_0)))
                (if (JR.send (JR.get-field f_navigation _state) jm_traversable_2 (JR.send _layer jm_getXP_0) _nextY)
                (begin
                (set! _nextX (JR.send _layer jm_getXP_0)))
                (begin
                (set! _nextX (JR.send _layer jm_getXP_0))
                (set! _nextY (JR.send _layer jm_getYP_0)))))))
        (JR.set-field! f_navigationCollision _body #f)
        (JR.send _layer jm_setPosition_3 _nextX _nextY (JR.send _layer jm_getZP_0))
        (JR.send _layer jm_updateGDObject_1 _elapsed)
        (let/ec jbreak (JR.forEach (JR.get-field f_barriers _body) (lambda (_barrier)
                (let/ec jcontinue
            (when (not (JR.send _barrier jm_isDestroyed_0))
                (begin
                (JR.send this jm_pushOut_3 _layer _barrier _body)))))))
        (JR.send (JR.get-field f_barriers _body) jm_clear_0))))))
(define (GDTopDownMotion.jclassValue) GDTopDownMotion%)
(JR.registerType "GDTopDownMotion" GDTopDownMotion%)

(define (GDTopDownMotion.jinit_0 this)
    (set-field! f_motions this (WeakHashMap.jnew_0))
    (set-field! f_bounds this (HashMap.jnew_0))
  (void))
(define (GDTopDownMotion.jnew_0)
  (define this (new GDTopDownMotion% [jclass "GDTopDownMotion"]))
  (GDTopDownMotion.jinit_0 this)
  this)

(define (GDTopDownMotion.jm_stoppingCell_5 _position _speed _deceleration _cellSize _offset)
    (let ([_distance JR.null][_index JR.null])
      (let/ec jreturn
        (set! _distance (if (> _deceleration 0.0) (JR.fdiv (* _speed (abs _speed)) (* 2.0 _deceleration)) 0))
        (set! _index (JR.fdiv (+ (JR.toDouble (JR.i32 (- _position _offset))) _distance) (JR.toDouble _cellSize)))
        (jreturn (JR.i32 (+ _offset (JR.i32 (* _cellSize (JR.castIntegral 'INT (if (< _speed 0.0) (floor _index) (ceil _index)))))))))))

(define (GDTopDownMotion.jm_arrivalVelocity_4 _distance _limit _deceleration _dt)
    (let ([_speed JR.null])
      (let/ec jreturn
        (when (<= _dt 0.0)
            (begin
            (jreturn 0.0)))
        (set! _speed (if (> _deceleration 0.0) (min _limit (sqrt (* (* 2.0 _deceleration) (JR.i32 (abs _distance))))) _limit))
        (jreturn (copySign (min _speed (JR.fdiv (JR.i32 (abs _distance)) _dt)) _distance)))))

(define GDTopDownMotion_Motion%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDTopDownMotion_Motion")
    (field [f_vx 0.0])
    (field [f_vy 0.0])
    (field [f_remainderX 0.0])
    (field [f_remainderY 0.0])
    (field [f_remainderAngle 0.0])
    (field [f_movementAngle 0.0])
    (field [f_speedSetting 0.0])
    (field [f_decelerationSetting 0.0])
    (field [f_defaultControls 0])
    (field [f_controls 0])
    (field [f_cellSize 0])
    (field [f_offsetX 0])
    (field [f_offsetY 0])
    (field [f_brakingX #f])
    (field [f_brakingY #f])
    (field [f_pixelIsometric #f])
    (field [f_navigationCollision #f])
    (field [f_targetX 0])
    (field [f_targetY 0])
    (field [f_barriers JR.null])))
(define (GDTopDownMotion_Motion.jclassValue) GDTopDownMotion_Motion%)
(JR.registerType "GDTopDownMotion_Motion" GDTopDownMotion_Motion%)

(define (GDTopDownMotion_Motion.jinit_0 this)
        
        
        
        
        
        
        (set-field! f_speedSetting this (JR.toDouble (JR.i32 (- 1))))
        (set-field! f_decelerationSetting this (JR.toDouble (JR.i32 (- 1))))
        (set-field! f_defaultControls this (JR.i32 (- 1)))
        
        
        
        
        
        
        
        
        
        
        (set-field! f_barriers this (ArrayList.jnew_0))
  (void))
(define (GDTopDownMotion_Motion.jnew_0)
  (define this (new GDTopDownMotion_Motion% [jclass "GDTopDownMotion_Motion"]))
  (GDTopDownMotion_Motion.jinit_0 this)
  this)




