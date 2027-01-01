# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(defn- GDGameLayer/jstatic_NO_TILE_SURFACES [& args] (JR/call jfile "../../../../org/allbinary/game/layer/GDGameLayer" "jstatic_NO_TILE_SURFACES" args))
(import ../../../../java/lang/Math :as Math)

# Top-down controls integrated in seconds, retaining subpixel motion between frames. 
# Java class GDTopDownMotion
(var jproto nil)
(var jnew_0 nil)
(var jm_reset nil)
(var jm_grid nil)
(var jm_usesGrid nil)
(var jm_velocity nil)
(var jm_angle nil)
(var jm_stoppingCell nil)
(var jm_arrivalVelocity nil)
(var jm_animateDirection nil)
(var jm_active nil)
(var jm_usePixelIsometry nil)
(var jm_needsBounds nil)
(var jm_registerBounds nil)
(var jm_motion nil)
(var jm_movingAround nil)
(var jm_moving nil)
(var jm_remappedControls nil)
(var jm_control nil)
(var jm_useNavigationCollision nil)
(var jm_separate nil)
(var jm_pushOut nil)
(var jm_separateRectangle nil)
(var jm_resolveOverlap nil)
(var jm_ignoreDefaultControls nil)
(var jm_setting nil)
(var jm_configure nil)
(var jm_step nil)
(JR/aliasClass (curenv) "GDTopDownMotion/")
(var Motion/jproto nil)
(var Motion/jnew_0 nil)

# Java member class Motion
(def- jenv_Motion (make-env (curenv)))
(each jform '[
# Java class Motion
(var jproto nil)
(var jnew_0 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Motion" :jname "org.allbinary.game.canvas.Motion" :f_vx 0.0 :f_vy 0.0 :f_remainderX 0.0 :f_remainderY 0.0 :f_remainderAngle 0.0 :f_movementAngle 0.0 :f_speedSetting 0.0 :f_decelerationSetting 0.0 :f_defaultControls 0 :f_controls 0 :f_cellSize 0 :f_offsetX 0 :f_offsetY 0 :f_brakingX false :f_brakingY false :f_pixelIsometric false :f_navigationCollision false :f_targetX 0 :f_targetY 0 :f_barriers nil} jproto))
        
        
        
        
        
        
        (put this :f_speedSetting (JR/i32 (- 1)))
        (put this :f_decelerationSetting (JR/i32 (- 1)))
        (put this :f_defaultControls (JR/i32 (- 1)))
        
        
        
        
        
        
        
        
        
        
        (put this :f_barriers (ArrayList/jnew_0))
    this))


(set jproto @{:java-type "Motion" :java-interfaces [] })

] (eval jform jenv_Motion))
(JR/mergeClass (curenv) jenv_Motion "Motion/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDTopDownMotion" :jname "org.allbinary.game.canvas.GDTopDownMotion" :f_motions nil :f_bounds nil} jproto))
    (put this :f_motions (WeakHashMap/jnew_0))
    (put this :f_bounds (HashMap/jnew_0))
    this))

    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_motions) :jm_clear)
        (JR/invoke (this :f_bounds) :jm_clear)))
    
(set jm_grid (fn jm_grid [this _layer _cellSize _offsetX _offsetY]
        (var _motion (JR/invoke this :jm_motion _layer))
        (set (_motion :f_cellSize) _cellSize)
        (set (_motion :f_offsetX) _offsetX)
        (set (_motion :f_offsetY) _offsetY)))
    
(set jm_usesGrid (fn jm_usesGrid [this _layer]
        (and (JR/invoke (this :f_motions) :jm_containsKey _layer) (> ((JR/invoke (this :f_motions) :jm_get _layer) :f_cellSize) 0))))
    
(set jm_velocity (fn jm_velocity [this _layer _horizontal]
        (var _motion (JR/invoke this :jm_motion _layer))
        (if _horizontal (_motion :f_vx) (_motion :f_vy))))
    
(set jm_angle (fn jm_angle [this _layer]
        ((JR/invoke this :jm_motion _layer) :f_movementAngle)))
    
(set jm_stoppingCell (fn jm_stoppingCell [_position _speed _deceleration _cellSize _offset]
        (var _distance (if (> _deceleration 0) (/ (* _speed (math/abs _speed)) (* 2 _deceleration)) 0))
        (var _index (/ (+ (JR/i32 (- _position _offset)) _distance) _cellSize))
        (JR/i32 (+ _offset (JR/imul _cellSize (JR/d2i (if (< _speed 0) (math/floor _index) (math/ceil _index))))))))
    
(set jm_arrivalVelocity (fn jm_arrivalVelocity [_distance _limit _deceleration _dt]
        (if (<= _dt 0)
            (do
            (break 0)))
        (var _speed (if (> _deceleration 0) (min _limit (math/sqrt (* (* 2 _deceleration) (JR/i32 (math/abs _distance))))) _limit))
        (break (JR/math_copySign (min _speed (/ (JR/i32 (math/abs _distance)) _dt)) _distance))))
    
(set jm_animateDirection (fn jm_animateDirection [this _layer _prefix _directions _offset]
        (var _body (JR/invoke this :jm_motion _layer))
        (if (or (< _directions 1) (not (JR/invoke this :jm_moving _layer)))
            (do
            (break)))
        (var _degrees (- (* (math/atan2 (_body :f_vy) (_body :f_vx)) (/ 180 math/pi)) _offset))
        (var _heading (JR/math_floorMod (JR/l2i (JR/javaRound (/ (* _degrees _directions) 360.0) false)) _directions))
        (var _animation (JR/invoke (_layer :f_gdObject) :jm_getAnimation (string (JR/str _prefix) (JR/str _heading))))
        (if (JR/invoke (_layer :f_gdObject) :jm_setAnimation _animation)
            (do
            (JR/invoke _layer :jm_resetAnimation)))))
    
(set jm_active (fn jm_active [this _layer _state _behavior]
        (if (JR/invoke _state :jm_enabled _layer _behavior)
            (do
            (break true)))
        (var _body (JR/invoke this :jm_motion _layer))
        (set (_body :f_controls) 0)
        (set (_body :f_vx) 0)
        (set (_body :f_vy) 0)
        (set (_body :f_remainderX) 0)
        (set (_body :f_remainderY) 0)
        (set (_body :f_brakingX) false)
        (set (_body :f_brakingY) false)
        (JR/invoke (_body :f_barriers) :jm_clear)
        (break false)))
    
(set jm_usePixelIsometry (fn jm_usePixelIsometry [this _layer]
        (set ((JR/invoke this :jm_motion _layer) :f_pixelIsometric) true)))
    
(set jm_needsBounds (fn jm_needsBounds [this]
        (JR/invoke (this :f_bounds) :jm_isEmpty)))
    
(set jm_registerBounds (fn jm_registerBounds [this _name _animation _originX _originY _polygons]
        (var _rectangles (ArrayList/jnew_0))
        (do (def jeach (JR/iterableValues _polygons)) (var jindex 0)
            (while (< jindex (length jeach)) (var _points (jeach jindex)) (++ jindex)
                (while true
            (if (< (length _points) 6)
                (do
                (break)))
            (var _left (_points 0))
            (var _right _left)
            (var _top (_points 1))
            (var _bottom _top)
            (do
                (var _i 2)
                (while (< (let [jv _i] jv) (length _points))
                    (do
                (set _left (min _left (_points _i)))
                (set _right (max _right (_points _i)))
                (set _top (min _top (_points (JR/i32 (+ _i 1)))))
                (set _bottom (max _bottom (_points (JR/i32 (+ _i 1))))))
                    (do (set _i (JR/i32 (+ _i 2))))))
            (if (and (> _right _left) (> _bottom _top))
                (do
                (JR/invoke _rectangles :jm_add @[(JR/d2i (math/floor (- _left _originX))) (JR/d2i (math/floor (- _top _originY))) (JR/d2i (math/ceil (- _right _originX))) (JR/d2i (math/ceil (- _bottom _originY)))]))) (break))))
        (JR/invoke (this :f_bounds) :jm_put (string (string (JR/str _name) "/") (JR/str _animation)) (JR/invoke _rectangles :jm_toArray (array/new-filled 0 nil)))))
    
(set jm_motion (fn jm_motion [this _layer]
        (if (not (JR/invoke (this :f_motions) :jm_containsKey _layer))
            (do
            (JR/invoke (this :f_motions) :jm_put _layer (Motion/jnew_0))))
        (JR/invoke (this :f_motions) :jm_get _layer)))
    
(set jm_movingAround (fn jm_movingAround [this _layer _center _tolerance]
        (if (not (JR/invoke this :jm_moving _layer))
            (do
            (break false)))
        (var _body (JR/invoke this :jm_motion _layer))
        (var _delta (- (* (math/atan2 (_body :f_vy) (_body :f_vx)) (/ 180 math/pi)) _center))
        (break (<= (math/abs (JR/math_IEEEremainder _delta 360.0)) _tolerance))))
    
(set jm_moving (fn jm_moving [this _layer]
        (var _body (JR/invoke (this :f_motions) :jm_get _layer))
        (and (not (nil? _body)) (or (not= (_body :f_vx) 0) (not= (_body :f_vy) 0)))))
    
(set jm_remappedControls (fn jm_remappedControls [this _layer _state _behavior _up _left _down _right]
        (if (not (JR/invoke _state :jm_enabled _layer _behavior))
            (do
            (break)))
        (if (and (not (= _up "")) (JR/invoke _state :jm_held _up))
            (do
            (JR/invoke this :jm_control _layer "Up")))
        (if (and (not (= _left "")) (JR/invoke _state :jm_held _left))
            (do
            (JR/invoke this :jm_control _layer "Left")))
        (if (and (not (= _down "")) (JR/invoke _state :jm_held _down))
            (do
            (JR/invoke this :jm_control _layer "Down")))
        (if (and (not (= _right "")) (JR/invoke _state :jm_held _right))
            (do
            (JR/invoke this :jm_control _layer "Right")))))
    
(set jm_control (fn jm_control [this _layer _name]
        (var _body (JR/invoke this :jm_motion _layer))
        (if (JR/equalsIgnoreCase "Left" _name)
            (do
            (set (_body :f_controls) (JR/bitOr (_body :f_controls) 1))))
        (if (JR/equalsIgnoreCase "Right" _name)
            (do
            (set (_body :f_controls) (JR/bitOr (_body :f_controls) 2))))
        (if (JR/equalsIgnoreCase "Up" _name)
            (do
            (set (_body :f_controls) (JR/bitOr (_body :f_controls) 4))))
        (if (JR/equalsIgnoreCase "Down" _name)
            (do
            (set (_body :f_controls) (JR/bitOr (_body :f_controls) 8))))))
    
(set jm_useNavigationCollision (fn jm_useNavigationCollision [this _layer]
        (set ((JR/invoke this :jm_motion _layer) :f_navigationCollision) true)))
    
(set jm_separate (fn jm_separate [this _layer _obstacle]
        (var _body (JR/invoke this :jm_motion _layer))
        (if (not (JR/invoke (_body :f_barriers) :jm_contains _obstacle))
            (do
            (JR/invoke (_body :f_barriers) :jm_add _obstacle)))
        (JR/invoke this :jm_pushOut _layer _obstacle _body)))
    
(set jm_pushOut (fn jm_pushOut [this _layer _obstacle _body]
    (label jreturn
        (var _surfaces (_obstacle :f_tileSurfaces))
        (if (not= _surfaces (GDGameLayer/jstatic_NO_TILE_SURFACES))
            (do
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (length _surfaces))
                    (do
                (JR/invoke this :jm_separateRectangle _layer _body (JR/i32 (+ (JR/invoke _obstacle :jm_getXP) (_surfaces _i))) (JR/i32 (+ (JR/invoke _obstacle :jm_getYP) (_surfaces (JR/i32 (+ _i 1))))) (JR/i32 (+ (JR/invoke _obstacle :jm_getXP) (_surfaces (JR/i32 (+ _i 2))))) (JR/i32 (+ (JR/invoke _obstacle :jm_getYP) (_surfaces (JR/i32 (+ _i 3)))))))
                    (do (set _i (JR/i32 (+ _i 4))))))
            (return jreturn)))
        (var _key (string (string (JR/str ((_obstacle :f_gdObject) :f_name)) "/") (JR/str ((_obstacle :f_gdObject) :f_animation))))
        (if (JR/invoke (this :f_bounds) :jm_containsKey _key)
            (do
            (do (def jeach (JR/iterableValues (JR/invoke (this :f_bounds) :jm_get _key))) (var jindex 0)
                (while (< jindex (length jeach)) (var _rectangle (jeach jindex)) (++ jindex)
                    (do
                (JR/invoke this :jm_separateRectangle _layer _body (JR/i32 (+ (JR/invoke _obstacle :jm_getXP) (_rectangle 0))) (JR/i32 (+ (JR/invoke _obstacle :jm_getYP) (_rectangle 1))) (JR/i32 (+ (JR/invoke _obstacle :jm_getXP) (_rectangle 2))) (JR/i32 (+ (JR/invoke _obstacle :jm_getYP) (_rectangle 3))))))))
            (do
            (JR/invoke this :jm_separateRectangle _layer _body (JR/invoke _obstacle :jm_getXP) (JR/invoke _obstacle :jm_getYP) (JR/i32 (+ (JR/invoke _obstacle :jm_getXP) ((_obstacle :f_gdObject) :f_width))) (JR/i32 (+ (JR/invoke _obstacle :jm_getYP) ((_obstacle :f_gdObject) :f_height)))))))))
    
(set jm_separateRectangle (fn jm_separateRectangle [this _layer _body _minX _minY _maxX _maxY]
        (var _x (JR/invoke _layer :jm_getXP))
        (var _y (JR/invoke _layer :jm_getYP))
        (var _key (string (string (JR/str ((_layer :f_gdObject) :f_name)) "/") (JR/str ((_layer :f_gdObject) :f_animation))))
        (var _shapes (JR/invoke (this :f_bounds) :jm_get _key))
        (if (not (nil? _shapes))
            (do
            (do (def jeach (JR/iterableValues _shapes)) (var jindex 0)
                (while (< jindex (length jeach)) (var _shape (jeach jindex)) (++ jindex)
                    (do
                (JR/invoke this :jm_resolveOverlap _layer _body (JR/i32 (- (JR/i32 (+ (JR/invoke _layer :jm_getXP) (_shape 2))) _minX)) (JR/i32 (- (JR/i32 (- _maxX (JR/invoke _layer :jm_getXP))) (_shape 0))) (JR/i32 (- (JR/i32 (+ (JR/invoke _layer :jm_getYP) (_shape 3))) _minY)) (JR/i32 (- (JR/i32 (- _maxY (JR/invoke _layer :jm_getYP))) (_shape 1))))))))
            (do
            (JR/invoke this :jm_resolveOverlap _layer _body (JR/i32 (- (JR/i32 (+ _x ((_layer :f_gdObject) :f_width))) _minX)) (JR/i32 (- _maxX _x)) (JR/i32 (- (JR/i32 (+ _y ((_layer :f_gdObject) :f_height))) _minY)) (JR/i32 (- _maxY _y)))))))
    
(set jm_resolveOverlap (fn jm_resolveOverlap [this _layer _body _left _right _top _bottom]
        (var _x (JR/invoke _layer :jm_getXP))
        (var _y (JR/invoke _layer :jm_getYP))
        (if (or (or (or (<= _left 0) (<= _right 0)) (<= _top 0)) (<= _bottom 0))
            (do
            (break)))
        (if (< (min _left _right) (min _top _bottom))
            (do
            (JR/invoke _layer :jm_setPosition (JR/i32 (+ _x (if (< _left _right) (JR/i32 (- _left)) _right))) _y (JR/invoke _layer :jm_getZP))
            (set (_body :f_vx) 0)
            (set (_body :f_remainderX) 0))
            (do
            (JR/invoke _layer :jm_setPosition _x (JR/i32 (+ _y (if (< _top _bottom) (JR/i32 (- _top)) _bottom))) (JR/invoke _layer :jm_getZP))
            (set (_body :f_vy) 0)
            (set (_body :f_remainderY) 0)))
        (JR/invoke _layer :jm_updateGDObject 0)))
    
(set jm_ignoreDefaultControls (fn jm_ignoreDefaultControls [this _layer _ignore]
        (set ((JR/invoke this :jm_motion _layer) :f_defaultControls) (if _ignore 0 1))))
    
(set jm_setting (fn jm_setting [this _layer _speed _initial]
        (var _motion (JR/invoke this :jm_motion _layer))
        (var _setting (if _speed (_motion :f_speedSetting) (_motion :f_decelerationSetting)))
        (if (< _setting 0) _initial _setting)))
    
(set jm_configure (fn jm_configure [this _layer _speed _value]
        (if _speed
            (do
            (set ((JR/invoke this :jm_motion _layer) :f_speedSetting) (max 0 _value)))
            (do
            (set ((JR/invoke this :jm_motion _layer) :f_decelerationSetting) (max 0 _value))))))
    
(set jm_step (fn jm_step [this _layer _state _elapsed _initialControls _diagonals _defaultSpeed _acceleration _defaultDeceleration _rotate _turnRate _offset _movementOffset]
    (label jreturn
        (var _body (JR/invoke this :jm_motion _layer))
        (var _speed (if (< (_body :f_speedSetting) 0) _defaultSpeed (_body :f_speedSetting)))
        (var _defaults (if (< (_body :f_defaultControls) 0) _initialControls (= (_body :f_defaultControls) 1)))
        (var _deceleration (if (< (_body :f_decelerationSetting) 0) _defaultDeceleration (_body :f_decelerationSetting)))
        (var _dt (* (JR/l2d (max 0 _elapsed)) 0.001))
        (var _keys (_body :f_controls))
        (set (_body :f_controls) 0)
        (var _x (JR/i32 (- (if (or (not= (JR/bitAnd _keys 2) 0) (and _defaults (JR/invoke _state :jm_held "Right"))) 1 0) (if (or (not= (JR/bitAnd _keys 1) 0) (and _defaults (JR/invoke _state :jm_held "Left"))) 1 0))))
        (var _y (if (and (not _diagonals) (not= _x 0)) 0 (JR/i32 (- (if (or (not= (JR/bitAnd _keys 8) 0) (and _defaults (JR/invoke _state :jm_held "Down"))) 1 0) (if (or (not= (JR/bitAnd _keys 4) 0) (and _defaults (JR/invoke _state :jm_held "Up"))) 1 0)))))
        (var _grid (and (> (_body :f_cellSize) 0) (= _movementOffset 0)))
        (var _brakeX (and (and _grid (= _x 0)) (> (math/abs (_body :f_vx)) 0.00001)))
        (var _brakeY (and (and _grid (= _y 0)) (> (math/abs (_body :f_vy)) 0.00001)))
        (if (and _brakeX (not (_body :f_brakingX)))
            (do
            (set (_body :f_targetX) (jm_stoppingCell (JR/invoke _layer :jm_getXP) (_body :f_vx) _deceleration (_body :f_cellSize) (_body :f_offsetX)))))
        (if (and _brakeY (not (_body :f_brakingY)))
            (do
            (set (_body :f_targetY) (jm_stoppingCell (JR/invoke _layer :jm_getYP) (_body :f_vy) _deceleration (_body :f_cellSize) (_body :f_offsetY)))))
        (set (_body :f_brakingX) _brakeX)
        (set (_body :f_brakingY) _brakeY)
        (var _active (or (not= _x 0) (not= _y 0)))
        (var _heading (+ (math/atan2 _y _x) (* _movementOffset (/ math/pi 180))))
        (var _goalX (if _active (* _speed (math/cos _heading)) 0))
        (var _goalY (if _active (* _speed (math/sin _heading)) 0))
        (var _difference (JR/math_hypot (- _goalX (_body :f_vx)) (- _goalY (_body :f_vy))))
        (var _limit (* _dt (if _active _acceleration _deceleration)))
        (if (<= _difference _limit)
            (do
            (set (_body :f_vx) _goalX)
            (set (_body :f_vy) _goalY))
            (do
            (set (_body :f_vx) (+ (_body :f_vx) (/ (* (- _goalX (_body :f_vx)) _limit) _difference)))
            (set (_body :f_vy) (+ (_body :f_vy) (/ (* (- _goalY (_body :f_vy)) _limit) _difference)))))
        (if _brakeX
            (do
            (set (_body :f_vx) (jm_arrivalVelocity (JR/i32 (- (_body :f_targetX) (JR/invoke _layer :jm_getXP))) _speed _deceleration _dt))
            (if (not _diagonals)
                (do
                (set (_body :f_vy) 0)))))
        (if _brakeY
            (do
            (set (_body :f_vy) (jm_arrivalVelocity (JR/i32 (- (_body :f_targetY) (JR/invoke _layer :jm_getYP))) _speed _deceleration _dt))
            (if (not _diagonals)
                (do
                (set (_body :f_vx) 0)))))
        (if (not (JR/invoke this :jm_moving _layer))
            (do
            (JR/invoke (_body :f_barriers) :jm_clear)
            (return jreturn)))
        (set (_body :f_movementAngle) (* (math/atan2 (_body :f_vy) (_body :f_vx)) (/ 180 math/pi)))
        (if (_body :f_pixelIsometric)
            (do
            (var _projected (* (math/sqrt 0.5) _dt))
            (set (_body :f_remainderX) (+ (_body :f_remainderX) (* (- (_body :f_vx) (_body :f_vy)) _projected)))
            (set (_body :f_remainderY) (+ (_body :f_remainderY) (* (* (+ (_body :f_vx) (_body :f_vy)) _projected) 0.5))))
            (do
            (set (_body :f_remainderX) (+ (_body :f_remainderX) (* (_body :f_vx) _dt)))
            (set (_body :f_remainderY) (+ (_body :f_remainderY) (* (_body :f_vy) _dt)))))
        (var _dx (JR/d2i (_body :f_remainderX)))
        (var _dy (JR/d2i (_body :f_remainderY)))
        (set (_body :f_remainderX) (- (_body :f_remainderX) _dx))
        (set (_body :f_remainderY) (- (_body :f_remainderY) _dy))
        (if _rotate
            (do
            (var _diff (JR/math_IEEEremainder (- (+ (* (math/atan2 (_body :f_vy) (_body :f_vx)) (/ 180 math/pi)) _offset) (JR/invoke (_layer :f_gdObject) :jm_Angle)) 360))
            (set (_body :f_remainderAngle) (+ (_body :f_remainderAngle) (max (* (- _turnRate) _dt) (min _diff (* _turnRate _dt)))))
            (var _change (JR/d2i (_body :f_remainderAngle)))
            (set (_body :f_remainderAngle) (- (_body :f_remainderAngle) _change))
            (if (not= _change 0)
                (do
                (JR/invoke (_layer :f_gdObject) :jm_setAngle (JR/i16 (JR/i32 (+ (JR/invoke (_layer :f_gdObject) :jm_Angle) _change))) _layer)))))
        (if (and _brakeX (= (JR/i32 (+ (JR/invoke _layer :jm_getXP) _dx)) (_body :f_targetX)))
            (do
            (set (_body :f_vx) 0)
            (set (_body :f_remainderX) 0)))
        (if (and _brakeY (= (JR/i32 (+ (JR/invoke _layer :jm_getYP) _dy)) (_body :f_targetY)))
            (do
            (set (_body :f_vy) 0)
            (set (_body :f_remainderY) 0)))
        (var _nextX (JR/i32 (+ (JR/invoke _layer :jm_getXP) _dx)))
        (var _nextY (JR/i32 (+ (JR/invoke _layer :jm_getYP) _dy)))
        (if (and (_body :f_navigationCollision) (not (JR/invoke (_state :f_navigation) :jm_traversable _nextX _nextY)))
            (do
            (if (JR/invoke (_state :f_navigation) :jm_traversable _nextX (JR/invoke _layer :jm_getYP))
                (do
                (set _nextY (JR/invoke _layer :jm_getYP)))
                (if (JR/invoke (_state :f_navigation) :jm_traversable (JR/invoke _layer :jm_getXP) _nextY)
                (do
                (set _nextX (JR/invoke _layer :jm_getXP)))
                (do
                (set _nextX (JR/invoke _layer :jm_getXP))
                (set _nextY (JR/invoke _layer :jm_getYP)))))))
        (set (_body :f_navigationCollision) false)
        (JR/invoke _layer :jm_setPosition _nextX _nextY (JR/invoke _layer :jm_getZP))
        (JR/invoke _layer :jm_updateGDObject _elapsed)
        (do (def jeach (JR/iterableValues (_body :f_barriers))) (var jindex 0)
            (while (< jindex (length jeach)) (var _barrier (jeach jindex)) (++ jindex)
                (do
            (if (not (JR/invoke _barrier :jm_isDestroyed))
                (do
                (JR/invoke this :jm_pushOut _layer _barrier _body))))))
        (JR/invoke (_body :f_barriers) :jm_clear))))

(set jproto @{:java-type "GDTopDownMotion" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_grid jm_grid :types_jm_grid_4 ["Any" "GDGameLayer" "INT" "INT" "INT" ]  :jm_grid_4 jm_grid :jm_usesGrid jm_usesGrid :types_jm_usesGrid_1 ["Any" "GDGameLayer" ]  :jm_usesGrid_1 jm_usesGrid :jm_velocity jm_velocity :types_jm_velocity_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_velocity_2 jm_velocity :jm_angle jm_angle :types_jm_angle_1 ["Any" "GDGameLayer" ]  :jm_angle_1 jm_angle :jm_animateDirection jm_animateDirection :types_jm_animateDirection_4 ["Any" "GDGameLayer" "String" "INT" "DOUBLE" ]  :jm_animateDirection_4 jm_animateDirection :jm_active jm_active :types_jm_active_3 ["Any" "GDGameLayer" "GDInstructionState" "String" ]  :jm_active_3 jm_active :jm_usePixelIsometry jm_usePixelIsometry :types_jm_usePixelIsometry_1 ["Any" "GDGameLayer" ]  :jm_usePixelIsometry_1 jm_usePixelIsometry :jm_needsBounds jm_needsBounds :jm_needsBounds_0 jm_needsBounds :jm_registerBounds jm_registerBounds :types_jm_registerBounds_5 ["Any" "String" "INT" "DOUBLE" "DOUBLE" "[" ]  :jm_registerBounds_5 jm_registerBounds :jm_motion jm_motion :types_jm_motion_1 ["Any" "GDGameLayer" ]  :jm_motion_1 jm_motion :jm_movingAround jm_movingAround :types_jm_movingAround_3 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" ]  :jm_movingAround_3 jm_movingAround :jm_moving jm_moving :types_jm_moving_1 ["Any" "GDGameLayer" ]  :jm_moving_1 jm_moving :jm_remappedControls jm_remappedControls :types_jm_remappedControls_7 ["Any" "GDGameLayer" "GDInstructionState" "String" "String" "String" "String" "String" ]  :jm_remappedControls_7 jm_remappedControls :jm_control jm_control :types_jm_control_2 ["Any" "GDGameLayer" "String" ]  :jm_control_2 jm_control :jm_useNavigationCollision jm_useNavigationCollision :types_jm_useNavigationCollision_1 ["Any" "GDGameLayer" ]  :jm_useNavigationCollision_1 jm_useNavigationCollision :jm_separate jm_separate :types_jm_separate_2 ["Any" "GDGameLayer" "GDGameLayer" ]  :jm_separate_2 jm_separate :jm_pushOut jm_pushOut :types_jm_pushOut_3 ["Any" "GDGameLayer" "GDGameLayer" "Motion" ]  :jm_pushOut_3 jm_pushOut :jm_separateRectangle jm_separateRectangle :types_jm_separateRectangle_6 ["Any" "GDGameLayer" "Motion" "INT" "INT" "INT" "INT" ]  :jm_separateRectangle_6 jm_separateRectangle :jm_resolveOverlap jm_resolveOverlap :types_jm_resolveOverlap_6 ["Any" "GDGameLayer" "Motion" "INT" "INT" "INT" "INT" ]  :jm_resolveOverlap_6 jm_resolveOverlap :jm_ignoreDefaultControls jm_ignoreDefaultControls :types_jm_ignoreDefaultControls_2 ["Any" "GDGameLayer" "BOOLEAN" ]  :jm_ignoreDefaultControls_2 jm_ignoreDefaultControls :jm_setting jm_setting :types_jm_setting_3 ["Any" "GDGameLayer" "BOOLEAN" "DOUBLE" ]  :jm_setting_3 jm_setting :jm_configure jm_configure :types_jm_configure_3 ["Any" "GDGameLayer" "BOOLEAN" "DOUBLE" ]  :jm_configure_3 jm_configure :jm_step jm_step :types_jm_step_12 ["Any" "GDGameLayer" "GDInstructionState" "LONG" "BOOLEAN" "BOOLEAN" "DOUBLE" "DOUBLE" "DOUBLE" "BOOLEAN" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_step_12 jm_step})


