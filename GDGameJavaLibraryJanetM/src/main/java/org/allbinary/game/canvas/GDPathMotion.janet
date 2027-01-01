# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/Collections :as Collections)
(import ../../../../java/util/PriorityQueue :as PriorityQueue)
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)

# Cell paths with rectangular obstacle costs, in layer coordinates. 
# Java class GDPathMotion
(var jproto nil)
(var jcell_GRID :jnone)
(var jstatic_GRID nil)
(var jsetstatic_GRID nil)
(var jcell_factory :jnone)
(var jstatic_factory nil)
(var jsetstatic_factory nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jm_registerNavigation nil)
(var jm_movingAround nil)
(var jm_speed nil)
(var jm_found nil)
(var jm_paint nil)
(var jm_limit nil)
(var jm_setSpeedLimit nil)
(var jm_containsObstacle nil)
(var jm_traversable nil)
(var jm_setNavigation nil)
(var jm_distanceSquared nil)
(var jm_moving nil)
(var jm_reached nil)
(var jm_stepNavigation nil)
(var jm_clear nil)
(var jm_beginFrame nil)
(var jm_obstacles nil)
(var jm_destination nil)
(var jm_cellCost nil)
(var jm_cost nil)
(var jm_plan nil)
(var jm_findRoute nil)
(var jm_step nil)
(JR/aliasClass (curenv) "GDPathMotion/")
(var Navigation/jproto nil)
(var Navigation/jnew_0 nil)
(var Navigation/jm_findPath_4 nil)
(var NavigationFactory/jproto nil)
(var NavigationFactory/jnew_0 nil)
(var NavigationFactory/jm_bake_3 nil)
(var GridNavigation/jproto nil)
(var GridNavigation/jnew_0 nil)
(var GridNavigation/jm_findPath_4 nil)
(var GridNavigationFactory/jproto nil)
(var GridNavigationFactory/jnew_0 nil)
(var GridNavigationFactory/jm_bake_3 nil)
(var Obstacle/jproto nil)
(var Obstacle/jnew_2 nil)
(var Node/jproto nil)
(var Node/jnew_2 nil)
(var Node/jm_compareTo nil)
(var Route/jproto nil)
(var Route/jnew_3 nil)

# Java member class Navigation
(def- jenv_Navigation (make-env (curenv)))
(each jform '[
# Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
# Java class Navigation
(var jproto nil)
(var jnew_0 nil)
(var jm_findPath_4 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Navigation" :jname "org.allbinary.game.canvas.Navigation" :java-outer (dyn :java-outer)} jproto))
    this))

        
(set jm_findPath_4 (fn jm_findPath_4 [this _startX _startY _endX _endY]
    (error (JR/newException "AbstractMethodError" "findPath"))))

(set jproto @{:java-type "Navigation" :java-interfaces [] :jm_findPath_4 jm_findPath_4})

] (eval jform jenv_Navigation))
(JR/mergeClass (curenv) jenv_Navigation "Navigation/")

# Java member class NavigationFactory
(def- jenv_NavigationFactory (make-env (curenv)))
(each jform '[
# Java class NavigationFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_bake_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NavigationFactory" :jname "org.allbinary.game.canvas.NavigationFactory" :java-outer (dyn :java-outer)} jproto))
    this))

        
(set jm_bake_3 (fn jm_bake_3 [this _cells _columns _rows]
    (error (JR/newException "AbstractMethodError" "bake"))))

(set jproto @{:java-type "NavigationFactory" :java-interfaces [] :jm_bake_3 jm_bake_3 :types_jm_bake_3 ["Any" "String" "INT" "INT" ] })

] (eval jform jenv_NavigationFactory))
(JR/mergeClass (curenv) jenv_NavigationFactory "NavigationFactory/")

# Java member class GridNavigation
(def- jenv_GridNavigation (make-env (curenv)))
(each jform '[
# No mesh provider: the cells are searched here. 
# Java class GridNavigation
(var jproto nil)
(var jnew_0 nil)
(var jm_findPath_4 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GridNavigation" :jname "org.allbinary.game.canvas.GridNavigation"} jproto))
    this))

        
(set jm_findPath_4 (fn jm_findPath_4 [this _startX _startY _endX _endY]
            (JR/tagArray "F" (array/new-filled 0 0.0))))

(set jproto @{:java-type "GridNavigation" :java-interfaces ["Navigation" ] :jm_findPath_4 jm_findPath_4})

] (eval jform jenv_GridNavigation))
(JR/mergeClass (curenv) jenv_GridNavigation "GridNavigation/")

# Java member class GridNavigationFactory
(def- jenv_GridNavigationFactory (make-env (curenv)))
(each jform '[
# Java class GridNavigationFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_bake_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GridNavigationFactory" :jname "org.allbinary.game.canvas.GridNavigationFactory"} jproto))
    this))

        
(set jm_bake_3 (fn jm_bake_3 [this _cells _columns _rows]
            (GDPathMotion/jstatic_GRID)))

(set jproto @{:java-type "GridNavigationFactory" :java-interfaces ["NavigationFactory" ] :jm_bake_3 jm_bake_3 :types_jm_bake_3 ["Any" "String" "INT" "INT" ] })

] (eval jform jenv_GridNavigationFactory))
(JR/mergeClass (curenv) jenv_GridNavigationFactory "GridNavigationFactory/")

# Java member class Obstacle
(def- jenv_Obstacle (make-env (curenv)))
(each jform '[
# Java class Obstacle
(var jproto nil)
(var jnew_2 nil)

        
(set jnew_2 (fn jnew_2 [_objects _cost]
    (var this (JR/constructorTable @{:jclass "Obstacle" :jname "org.allbinary.game.canvas.Obstacle" :f_objects nil :f_cost 0.0} jproto))
        
        
            (set (this :f_objects) _objects)
            (set (this :f_cost) _cost)
    this))

(set jproto @{:java-type "Obstacle" :java-interfaces [] })

] (eval jform jenv_Obstacle))
(JR/mergeClass (curenv) jenv_Obstacle "Obstacle/")

# Java member class Node
(def- jenv_Node (make-env (curenv)))
(each jform '[
# Java class Node
(var jproto nil)
(var jnew_2 nil)
(var jm_compareTo nil)

        
(set jnew_2 (fn jnew_2 [_id _score]
    (var this (JR/constructorTable @{:jclass "Node" :jname "org.allbinary.game.canvas.Node" :f_id 0 :f_score 0.0} jproto))
        
        
            (set (this :f_id) _id)
            (set (this :f_score) _score)
    this))
        
(set jm_compareTo (fn jm_compareTo [this _other]
            (Double/jm_compare (this :f_score) (_other :f_score))))

(set jproto @{:java-type "Node" :java-interfaces ["Comparable" ] :jm_compareTo jm_compareTo :types_jm_compareTo_1 ["Any" "Node" ]  :jm_compareTo_1 jm_compareTo})

] (eval jform jenv_Node))
(JR/mergeClass (curenv) jenv_Node "Node/")

# Java member class Route
(def- jenv_Route (make-env (curenv)))
(each jform '[
# Java class Route
(var jproto nil)
(var jnew_3 nil)

        
(set jnew_3 (fn jnew_3 [_anyType _x _y]
    (var this (JR/constructorTable @{:jclass "Route" :jname "org.allbinary.game.canvas.Route" :f_points nil :f_x 0.0 :f_y 0.0 :f_speed 0.0 :f_angle 0.0 :f_heading 0.0 :f_targetX 0 :f_targetY 0 :f_next 0 :f_pending false :f_failedRefresh false} jproto))
        (put this :f_points (ArrayList/jnew_0))
        
        
        
        
        
        
        
        
        (put this :f_pending true)
        
            (set (this :f_x) (JR/invoke _anyType :jm_X))
            (set (this :f_y) (JR/invoke _anyType :jm_Y))
            (set (this :f_angle) (JR/invoke _anyType :jm_Angle))
            (set (this :f_targetX) _x)
            (set (this :f_targetY) _y)
    this))

(set jproto @{:java-type "Route" :java-interfaces [] })

] (eval jform jenv_Route))
(JR/mergeClass (curenv) jenv_Route "Route/")

(set jstatic_GRID (fn jstatic_GRID []
  (when (= jcell_GRID :jnone) (set jcell_GRID (GridNavigation/jnew_0)))
  jcell_GRID))
(set jsetstatic_GRID (fn jsetstatic_GRID [value] (set jcell_GRID value)))

(set jstatic_factory (fn jstatic_factory []
  (when (= jcell_factory :jnone) (set jcell_factory (GridNavigationFactory/jnew_0)))
  jcell_factory))
(set jsetstatic_factory (fn jsetstatic_factory [value] (set jcell_factory value)))

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPathMotion" :jname "org.allbinary.game.canvas.GDPathMotion" :f_provider nil :f_obstacles nil :f_speedLimits nil :f_grids nil :f_routes nil :f_navigationCells nil :f_originX 0 :f_originY 0 :f_columns 0 :f_rows 0 :f_cellWidth 0 :f_cellHeight 0 :f_navigationObstacles nil} jproto))
    (put this :f_provider (jstatic_GRID))
    (put this :f_obstacles (ArrayList/jnew_0))
    (put this :f_speedLimits (WeakHashMap/jnew_0))
    (put this :f_grids (WeakHashMap/jnew_0))
    (put this :f_routes (WeakHashMap/jnew_0))
    (put this :f_navigationCells "")
    
    
    
    
    
    
    (put this :f_navigationObstacles "")
    this))

    
(set jm_registerNavigation (fn jm_registerNavigation [_factory]
        (set jcell_factory _factory)))
    
(set jm_movingAround (fn jm_movingAround [this _layer _angle _tolerance]
        (var _route (JR/invoke (this :f_routes) :jm_get _layer))
        (and (and (not (nil? _route)) (> (_route :f_speed) 0)) (<= (math/abs (JR/math_IEEEremainder (- (_route :f_heading) _angle) 360)) _tolerance))))
    
(set jm_speed (fn jm_speed [this _layer]
        (var _route (JR/invoke (this :f_routes) :jm_get _layer))
        (if (nil? _route) 0.0 (_route :f_speed))))
    
(set jm_found (fn jm_found [this _layer]
        (var _route (JR/invoke (this :f_routes) :jm_get _layer))
        (and (and (and (not (nil? _route)) (not (_route :f_pending))) (not (_route :f_failedRefresh))) (not (JR/invoke (_route :f_points) :jm_isEmpty)))))
    
(set jm_paint (fn jm_paint [this _layer _graphics _x _y]
    (label jreturn
        (var _route (JR/invoke (this :f_routes) :jm_get _layer))
        (if (or (nil? _route) (_route :f_pending))
            (do
            (return jreturn)))
        (var _previous (JR/invoke _graphics :jm_getColor))
        (JR/invoke _graphics :jm_setColor 0x4a4a4a)
        (var _startX (JR/i32 (+ _x (JR/idiv ((_layer :f_gdObject) :f_width) 2))))
        (var _startY (JR/i32 (+ _y (JR/idiv ((_layer :f_gdObject) :f_height) 2))))
        (do
            (var _index (_route :f_next))
            (while (< (let [jv _index] jv) (JR/invoke (_route :f_points) :jm_size))
                (do
            (var _node (JR/invoke (_route :f_points) :jm_get _index))
            (var _nextX (JR/i32 (+ (JR/i32 (- (JR/i32 (+ _x (_node 0))) (JR/invoke (_layer :f_gdObject) :jm_X))) (JR/idiv ((_layer :f_gdObject) :f_width) 2))))
            (var _nextY (JR/i32 (+ (JR/i32 (- (JR/i32 (+ _y (_node 1))) (JR/invoke (_layer :f_gdObject) :jm_Y))) (JR/idiv ((_layer :f_gdObject) :f_height) 2))))
            (JR/invoke _graphics :jm_drawLine _startX _startY _nextX _nextY)
            (JR/invoke _graphics :jm_drawLine _startX (JR/i32 (+ _startY 1)) _nextX (JR/i32 (+ _nextY 1)))
            (set _startX _nextX)
            (set _startY _nextY))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _graphics :jm_setColor _previous))))
    
(set jm_limit (fn jm_limit [this _layer]
        (JR/invoke (this :f_speedLimits) :jm_getOrDefault _layer 0.0)))
    
(set jm_setSpeedLimit (fn jm_setSpeedLimit [this _layer _limit]
        (JR/invoke (this :f_speedLimits) :jm_put _layer (max 0 _limit))))
    
(set jm_containsObstacle (fn jm_containsObstacle [this _obstacle]
        (and (not (= (this :f_navigationCells) "")) (JR/contains (this :f_navigationObstacles) (string (string "|" (JR/str ((_obstacle :f_gdObject) :f_name))) "|")))))
    
(set jm_traversable (fn jm_traversable [this _x _y]
        (> (JR/invoke this :jm_cost _x _y 0 0) 0)))
    
(set jm_setNavigation (fn jm_setNavigation [this _cells _x _y _width _height _cellWidth _cellHeight _obstacles]
        (if (and (and (and (and (and (and (and (= (this :f_columns) _width) (= (this :f_rows) _height)) (= (this :f_originX) _x)) (= (this :f_originY) _y)) (= (this :f_cellWidth) _cellWidth)) (= (this :f_cellHeight) _cellHeight)) (= (this :f_navigationCells) _cells)) (= (this :f_navigationObstacles) _obstacles))
            (do
            (break)))
        (if (or (or (not= (length _cells) (JR/imul _width _height)) (< _cellWidth 1)) (< _cellHeight 1))
            (do
            (error (JR/newException "IllegalArgumentException" "Invalid scene navigation dimensions"))))
        (set (this :f_provider) (JR/invoke (jstatic_factory) :jm_bake _cells _width _height))
        (set (this :f_navigationCells) _cells)
        (set (this :f_navigationObstacles) _obstacles)
        (set (this :f_originX) _x)
        (set (this :f_originY) _y)
        (set (this :f_columns) _width)
        (set (this :f_rows) _height)
        (set (this :f_cellWidth) _cellWidth)
        (set (this :f_cellHeight) _cellHeight)))
    
(set jm_distanceSquared (fn jm_distanceSquared [this _layer]
        (var _route (JR/invoke (this :f_routes) :jm_get _layer))
        (if (nil? _route)
            (do
            (break 0)))
        (var _dx (JR/i32 (- (JR/invoke (_layer :f_gdObject) :jm_X) (_route :f_targetX))))
        (var _dy (JR/i32 (- (JR/invoke (_layer :f_gdObject) :jm_Y) (_route :f_targetY))))
        (break (JR/d2i (+ (* _dx _dx) (* _dy _dy))))))
    
(set jm_moving (fn jm_moving [this _layer]
        (and (JR/invoke this :jm_found _layer) (> (JR/invoke this :jm_speed _layer) 0))))
    
(set jm_reached (fn jm_reached [this _layer]
        (not (JR/invoke (this :f_routes) :jm_containsKey _layer))))
    
(set jm_stepNavigation (fn jm_stepNavigation [this _layer _state _behavior _elapsed _speed _acceleration _rotate _rotation _offset _prefix _directions _directionOffset]
        (if (not (JR/invoke _state :jm_enabled _layer _behavior))
            (do
            (JR/invoke (this :f_routes) :jm_remove _layer)
            (break)))
        (var _width (max 1 (this :f_cellWidth)))
        (var _height (max 1 (this :f_cellHeight)))
        (JR/invoke this :jm_step _layer _elapsed _width _height true _speed _acceleration _rotate _rotation _offset 0 (this :f_originX) (this :f_originY))
        (if (or (or (not (JR/invoke this :jm_moving _layer)) (<= _directions 0)) (= _prefix ""))
            (do
            (break)))
        (var _route (JR/invoke (this :f_routes) :jm_get _layer))
        (var _angle (- (_route :f_heading) _directionOffset))
        (var _direction (JR/math_floorMod (JR/l2i (JR/javaRound (/ (* _angle _directions) 360.0) false)) _directions))
        (var _animation (JR/invoke (_layer :f_gdObject) :jm_getAnimation (string (JR/str _prefix) (JR/str _direction))))
        (if (JR/invoke (_layer :f_gdObject) :jm_setAnimation _animation)
            (do
            (JR/invoke _layer :jm_resetAnimation)))))
    
(set jm_clear (fn jm_clear [this]
        (set (this :f_provider) (jstatic_GRID))
        (set (this :f_navigationCells) "")
        (JR/invoke (this :f_obstacles) :jm_clear)
        (JR/invoke (this :f_speedLimits) :jm_clear)
        (JR/invoke (this :f_grids) :jm_clear)
        (JR/invoke (this :f_routes) :jm_clear)))
    
(set jm_beginFrame (fn jm_beginFrame [this]
        (JR/invoke (this :f_obstacles) :jm_clear)))
    
(set jm_obstacles (fn jm_obstacles [this _objects _blocked _cost]
        (JR/invoke (this :f_obstacles) :jm_add (Obstacle/jnew_2 _objects (if _blocked (JR/i32 (- 1)) (max 1 _cost))))))
    
(set jm_destination (fn jm_destination [this _layer _x _y]
        (var _previous (JR/invoke (this :f_routes) :jm_get _layer))
        (if (and (and (not (nil? _previous)) (= (_previous :f_targetX) _x)) (= (_previous :f_targetY) _y))
            (do
            (set (_previous :f_failedRefresh) false)
            (break)))
        (var _route (Route/jnew_3 (_layer :f_gdObject) _x _y))
        (if (and (and (not (nil? _previous)) (= (JR/javaRound (_previous :f_x) false) (JR/invoke (_layer :f_gdObject) :jm_X))) (= (JR/javaRound (_previous :f_y) false) (JR/invoke (_layer :f_gdObject) :jm_Y)))
            (do
            (set (_route :f_x) (_previous :f_x))
            (set (_route :f_y) (_previous :f_y))
            (set (_route :f_speed) (_previous :f_speed))
            (set (_route :f_angle) (_previous :f_angle))
            (set (_route :f_heading) (_previous :f_heading))))
        (JR/invoke (this :f_routes) :jm_put _layer _route)
        (var _grid (JR/invoke (this :f_grids) :jm_get _layer))
        (if (not (nil? _grid))
            (do
            (JR/invoke this :jm_plan _route _layer (_grid 0) (_grid 1) (not= (_grid 2) 0) (_grid 3) (_grid 4) (_grid 5))
            (if (and (and (and (and (JR/invoke (_route :f_points) :jm_isEmpty) (not (nil? _previous))) (< (_previous :f_next) (JR/invoke (_previous :f_points) :jm_size))) (= (JR/javaRound (_previous :f_x) false) (JR/invoke (_layer :f_gdObject) :jm_X))) (= (JR/javaRound (_previous :f_y) false) (JR/invoke (_layer :f_gdObject) :jm_Y)))
                (do
                (set (_previous :f_failedRefresh) true)
                (JR/invoke (this :f_routes) :jm_put _layer _previous)))))))
    
(set jm_cellCost (fn jm_cellCost [this _costs _index _x _y _borderX _borderY]
        (if (= (_costs _index) 0)
            (do
            (set (_costs _index) (JR/invoke this :jm_cost _x _y _borderX _borderY))))
        (_costs _index)))
    
(set jm_cost (fn jm_cost [this _x _y _borderX _borderY]
    (label jreturn
        (if (not (= (this :f_navigationCells) ""))
            (do
            (var _col (JR/math_floorDiv (JR/i32 (- _x (this :f_originX))) (this :f_cellWidth)))
            (var _row (JR/math_floorDiv (JR/i32 (- _y (this :f_originY))) (this :f_cellHeight)))
            (if (or (or (or (< _col 0) (< _row 0)) (>= _col (this :f_columns))) (>= _row (this :f_rows)))
                (do
                (return jreturn (JR/i32 (- 1)))))
            (return jreturn (if (= (get (this :f_navigationCells) (JR/i32 (+ (JR/imul _row (this :f_columns)) _col))) (get "1" 0)) (JR/i32 (- 1)) 1))))
        (var _rate 1)
        (do (def jeach (JR/iterableValues (this :f_obstacles))) (var jindex 0)
            (while (< jindex (length jeach)) (var _set (jeach jindex)) (++ jindex)
                (do
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (JR/invoke (_set :f_objects) :jm_size))
                    (while true
                (var _obstacle (JR/invoke (_set :f_objects) :jm_get _i))
                (if (JR/invoke _obstacle :jm_isDestroyed)
                    (do
                    (break)))
                (var _obj (_obstacle :f_gdObject))
                (if (and (and (and (>= _x (JR/i32 (- (JR/invoke _obj :jm_X) _borderX))) (< _x (JR/i32 (+ (JR/i32 (+ (JR/invoke _obj :jm_X) (_obj :f_width))) _borderX)))) (>= _y (JR/i32 (- (JR/invoke _obj :jm_Y) _borderY)))) (< _y (JR/i32 (+ (JR/i32 (+ (JR/invoke _obj :jm_Y) (_obj :f_height))) _borderY))))
                    (do
                    (if (< (_set :f_cost) 0)
                        (do
                        (return jreturn (JR/i32 (- 1)))))
                    (set _rate (max _rate (_set :f_cost))))) (break))
                    (do (set _i (JR/i32 (+ _i 1)))))))))
        (return jreturn _rate))))
    
(set jm_plan (fn jm_plan [this _route _layer _width _height _diagonal _border _offsetX _offsetY]
    (label jreturn
        (set (_route :f_pending) false)
        (var _obj (_layer :f_gdObject))
        (if (not= (this :f_provider) (jstatic_GRID))
            (do
            (JR/invoke this :jm_findRoute (JR/invoke _obj :jm_X) (JR/invoke _obj :jm_Y) (_route :f_targetX) (_route :f_targetY) (_route :f_points))
            (return jreturn)))
        (var _halfWidth (if (or (JR/invoke _layer :jm_hasPathOrigin) (not (= (this :f_navigationCells) ""))) 0 (JR/idiv (_obj :f_width) 2)))
        (var _halfHeight (if (or (JR/invoke _layer :jm_hasPathOrigin) (not (= (this :f_navigationCells) ""))) 0 (JR/idiv (_obj :f_height) 2)))
        (var _borderX (JR/i32 (+ _halfWidth _border)))
        (var _borderY (JR/i32 (+ _halfHeight _border)))
        (var _sx (JR/math_floorDiv (JR/i32 (- (JR/i32 (+ (JR/invoke _obj :jm_X) _halfWidth)) _offsetX)) _width))
        (var _sy (JR/math_floorDiv (JR/i32 (- (JR/i32 (+ (JR/invoke _obj :jm_Y) _halfHeight)) _offsetY)) _height))
        (var _tx (JR/math_floorDiv (JR/i32 (- (JR/i32 (+ (_route :f_targetX) _halfWidth)) _offsetX)) _width))
        (var _ty (JR/math_floorDiv (JR/i32 (- (JR/i32 (+ (_route :f_targetY) _halfHeight)) _offsetY)) _height))
        (if (and (or (not= _sx _tx) (not= _sy _ty)) (< (JR/invoke this :jm_cost (JR/i32 (+ (JR/i32 (+ _offsetX (JR/imul _tx _width))) (JR/idiv _width 2))) (JR/i32 (+ (JR/i32 (+ _offsetY (JR/imul _ty _height))) (JR/idiv _height 2))) _borderX _borderY) 0))
            (do
            (return jreturn)))
        (var _left (JR/i32 (- (min _sx _tx) 32)))
        (var _top (JR/i32 (- (min _sy _ty) 32)))
        (var _cols (JR/i32 (+ (JR/i32 (math/abs (JR/i32 (- _tx _sx)))) 65)))
        (var _rows (JR/i32 (+ (JR/i32 (math/abs (JR/i32 (- _ty _sy)))) 65)))
        (if (or (or (< _cols 1) (< _rows 1)) (JR/lgt (JR/lmul _cols _rows) 1000000))
            (do
            (return jreturn)))
        (var _size (JR/imul _cols _rows))
        (var _start (JR/i32 (- (JR/i32 (+ (JR/imul (JR/i32 (- _sy _top)) _cols) _sx)) _left)))
        (var _end (JR/i32 (- (JR/i32 (+ (JR/imul (JR/i32 (- _ty _top)) _cols) _tx)) _left)))
        (var _distances (JR/tagArray "D" (array/new-filled _size 0.0)))
        (var _costs (JR/tagArray "D" (array/new-filled _size 0.0)))
        (var _parent (JR/tagArray "I" (array/new-filled _size 0)))
        (var _visited (JR/tagArray "Z" (array/new-filled _size false)))
        (var _queue (PriorityQueue/jnew_0))
        (JR/invoke _queue :jm_add (Node/jnew_2 _start 0))
        (do
            (var jbreak false)
            (while (and (not jbreak) (not (JR/invoke _queue :jm_isEmpty)))
                (while true
            (var _id ((JR/invoke _queue :jm_remove) :f_id))
            (if (_visited _id)
                (do
                (break)))
            (set (_visited _id) true)
            (if (= _id _end)
                (do
                (do (set jbreak true) (break))))
            (var _x (JR/irem _id _cols))
            (var _y (JR/idiv _id _cols))
            (do
                (var _dy (JR/i32 (- 1)))
                (while (<= (let [jv _dy] jv) 1)
                    (do
                (do
                    (var _dx (JR/i32 (- 1)))
                    (while (<= (let [jv _dx] jv) 1)
                        (while true
                    (if (or (or (or (or (and (not _diagonal) (not= (JR/imul _dx _dy) 0)) (< (JR/i32 (+ _x _dx)) 0)) (>= (JR/i32 (+ _x _dx)) _cols)) (< (JR/i32 (+ _y _dy)) 0)) (>= (JR/i32 (+ _y _dy)) _rows))
                        (do
                        (break)))
                    (var _next (JR/i32 (+ (JR/i32 (+ _id _dx)) (JR/imul _dy _cols))))
                    (if (_visited _next)
                        (do
                        (break)))
                    (var _px (JR/i32 (+ (JR/i32 (+ _offsetX (JR/imul (JR/i32 (+ (JR/i32 (+ _x _dx)) _left)) _width))) (JR/idiv _width 2))))
                    (var _py (JR/i32 (+ (JR/i32 (+ _offsetY (JR/imul (JR/i32 (+ (JR/i32 (+ _y _dy)) _top)) _height))) (JR/idiv _height 2))))
                    (var _cost (JR/invoke this :jm_cellCost _costs _next _px _py _borderX _borderY))
                    (if (or (< _cost 0) (and (not= (JR/imul _dx _dy) 0) (or (< (JR/invoke this :jm_cellCost _costs (JR/i32 (- _next _dx)) (JR/i32 (- _px (JR/imul _dx _width))) _py _borderX _borderY) 0) (< (JR/invoke this :jm_cellCost _costs (JR/i32 (- _next (JR/imul _dy _cols))) _px (JR/i32 (- _py (JR/imul _dy _height))) _borderX _borderY) 0))))
                        (do
                        (break)))
                    (var _d (+ (_distances _id) (* (JR/math_hypot (JR/imul _dx _width) (JR/imul _dy _height)) _cost)))
                    (if (and (not= (_distances _next) 0) (<= (_distances _next) _d))
                        (do
                        (break)))
                    (set (_distances _next) _d)
                    (set (_parent _next) _id)
                    (JR/invoke _queue :jm_add (Node/jnew_2 _next (+ _d (JR/math_hypot (JR/imul (JR/i32 (- (JR/i32 (- (JR/i32 (- _tx _x)) _dx)) _left)) _width) (JR/imul (JR/i32 (- (JR/i32 (- (JR/i32 (- _ty _y)) _dy)) _top)) _height))))) (break))
                        (do (set _dx (JR/i32 (+ _dx 1)))))))
                    (do (set _dy (JR/i32 (+ _dy 1)))))) (break))))
        (if (not (_visited _end))
            (do
            (return jreturn)))
        (JR/invoke (_route :f_points) :jm_add @[(_route :f_targetX) (_route :f_targetY)])
        (if (not= _end _start)
            (do
            (do
                (var _v (_parent _end))
                (while (not= (let [jv _v] jv) _start)
                    (do
                (JR/invoke (_route :f_points) :jm_add @[(JR/i32 (- (JR/i32 (+ (JR/i32 (+ _offsetX (JR/imul (JR/i32 (+ (JR/irem _v _cols) _left)) _width))) (JR/idiv _width 2))) _halfWidth)) (JR/i32 (- (JR/i32 (+ (JR/i32 (+ _offsetY (JR/imul (JR/i32 (+ (JR/idiv _v _cols) _top)) _height))) (JR/idiv _height 2))) _halfHeight))]))
                    (do (set _v (_parent (let [jv _v] jv))))))))
        (Collections/jm_reverse (_route :f_points)))))
    
(set jm_findRoute (fn jm_findRoute [this _x _y _tx _ty _points]
    (label jreturn
        (if (or (not (JR/invoke this :jm_traversable _x _y)) (not (JR/invoke this :jm_traversable _tx _ty)))
            (do
            (return jreturn)))
        (var _path (JR/invoke (this :f_provider) :jm_findPath (JR/add (JR/math_floorDiv (JR/i32 (- _x (this :f_originX))) (this :f_cellWidth)) 0.5 false) (JR/add (JR/math_floorDiv (JR/i32 (- _y (this :f_originY))) (this :f_cellHeight)) 0.5 false) (JR/add (JR/math_floorDiv (JR/i32 (- _tx (this :f_originX))) (this :f_cellWidth)) 0.5 false) (JR/add (JR/math_floorDiv (JR/i32 (- _ty (this :f_originY))) (this :f_cellHeight)) 0.5 false)))
        (if (= (length _path) 0)
            (do
            (return jreturn)))
        (do
            (var _i 3)
            (while (< (let [jv _i] jv) (JR/i32 (- (length _path) 3)))
                (do
            (JR/invoke _points :jm_add @[(JR/i32 (+ (this :f_originX) (JR/javaRound (* (_path _i) (this :f_cellWidth)) true))) (JR/i32 (+ (this :f_originY) (JR/javaRound (* (_path (JR/i32 (+ _i 1))) (this :f_cellHeight)) true)))]))
                (do (set _i (JR/i32 (+ _i 3))))))
        (JR/invoke _points :jm_add @[_tx _ty]))))
    
(set jm_step (fn jm_step [this _layer _milliseconds _cellWidth _cellHeight _diagonal _speed _acceleration _rotate _rotationSpeed _offset _border _offsetX _offsetY]
    (label jreturn
        (var _route (JR/invoke (this :f_routes) :jm_get _layer))
        (if (not (JR/invoke (this :f_grids) :jm_containsKey _layer))
            (do
            (JR/invoke (this :f_grids) :jm_put _layer @[(max 1 _cellWidth) (max 1 _cellHeight) (if _diagonal 1 0) _border _offsetX _offsetY])))
        (if (or (nil? _route) (JR/lle _milliseconds 0))
            (do
            (return jreturn)))
        (var _obj (_layer :f_gdObject))
        (if (_route :f_pending)
            (do
            (JR/invoke this :jm_plan _route _layer (max 1 _cellWidth) (max 1 _cellHeight) _diagonal _border _offsetX _offsetY)))
        (var _seconds (* (JR/l2d _milliseconds) 0.001))
        (var _limitSpeed (JR/invoke (this :f_speedLimits) :jm_getOrDefault _layer _speed))
        (set (_route :f_speed) (if (> _acceleration 0) (min _limitSpeed (+ (_route :f_speed) (* _acceleration _seconds))) _limitSpeed))
        (var _remaining (* (_route :f_speed) _seconds))
        (do
            (var jbreak false)
            (while (and (not jbreak) (and (< (_route :f_next) (JR/invoke (_route :f_points) :jm_size)) (> _remaining 0)))
                (while true
            (var _point (JR/invoke (_route :f_points) :jm_get (_route :f_next)))
            (var _dx (- (_point 0) (_route :f_x)))
            (var _dy (- (_point 1) (_route :f_y)))
            (var _distance (JR/math_hypot _dx _dy))
            (if (> _distance 0)
                (do
                (set (_route :f_heading) (* (math/atan2 _dy _dx) (/ 180 math/pi)))))
            (if (and _rotate (> _distance 0))
                (do
                (var _turn (JR/math_IEEEremainder (- (+ (_route :f_heading) _offset) (_route :f_angle)) 360))
                (var _limit (* _rotationSpeed _seconds))
                (set (_route :f_angle) (+ (_route :f_angle) (max (- _limit) (min _turn _limit))))
                (JR/invoke _obj :jm_setAngle (JR/i16 (JR/l2i (JR/javaRound (_route :f_angle) false))) _layer)))
            (if (<= _distance _remaining)
                (do
                (set (_route :f_x) (_point 0))
                (set (_route :f_y) (_point 1))
                (set _remaining (- _remaining _distance))
                (set (_route :f_next) (JR/i32 (+ (_route :f_next) 1))))
                (do
                (set (_route :f_x) (+ (_route :f_x) (/ (* _dx _remaining) _distance)))
                (set (_route :f_y) (+ (_route :f_y) (/ (* _dy _remaining) _distance)))
                (do (set jbreak true) (break)))) (break))))
        (if (not (JR/invoke (_route :f_points) :jm_isEmpty))
            (do
            (JR/invoke _obj :jm_setX (JR/l2i (JR/javaRound (_route :f_x) false)))
            (JR/invoke _obj :jm_setY (JR/l2i (JR/javaRound (_route :f_y) false)))
            (JR/invoke _layer :jm_updatePosition)))
        (if (>= (_route :f_next) (JR/invoke (_route :f_points) :jm_size))
            (do
            (JR/invoke (this :f_routes) :jm_remove _layer))))))

(set jproto @{:java-type "GDPathMotion" :java-interfaces [] :jm_movingAround jm_movingAround :types_jm_movingAround_3 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" ]  :jm_movingAround_3 jm_movingAround :jm_speed jm_speed :types_jm_speed_1 ["Any" "GDGameLayer" ]  :jm_speed_1 jm_speed :jm_found jm_found :types_jm_found_1 ["Any" "GDGameLayer" ]  :jm_found_1 jm_found :jm_paint jm_paint :types_jm_paint_4 ["Any" "GDGameLayer" "Graphics" "INT" "INT" ]  :jm_paint_4 jm_paint :jm_limit jm_limit :types_jm_limit_1 ["Any" "GDGameLayer" ]  :jm_limit_1 jm_limit :jm_setSpeedLimit jm_setSpeedLimit :types_jm_setSpeedLimit_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_setSpeedLimit_2 jm_setSpeedLimit :jm_containsObstacle jm_containsObstacle :types_jm_containsObstacle_1 ["Any" "GDGameLayer" ]  :jm_containsObstacle_1 jm_containsObstacle :jm_traversable jm_traversable :jm_traversable_2 jm_traversable :jm_setNavigation jm_setNavigation :types_jm_setNavigation_8 ["Any" "String" "INT" "INT" "INT" "INT" "INT" "INT" "String" ]  :jm_setNavigation_8 jm_setNavigation :jm_distanceSquared jm_distanceSquared :types_jm_distanceSquared_1 ["Any" "GDGameLayer" ]  :jm_distanceSquared_1 jm_distanceSquared :jm_moving jm_moving :types_jm_moving_1 ["Any" "GDGameLayer" ]  :jm_moving_1 jm_moving :jm_reached jm_reached :types_jm_reached_1 ["Any" "GDGameLayer" ]  :jm_reached_1 jm_reached :jm_stepNavigation jm_stepNavigation :types_jm_stepNavigation_12 ["Any" "GDGameLayer" "GDInstructionState" "String" "LONG" "DOUBLE" "DOUBLE" "BOOLEAN" "DOUBLE" "DOUBLE" "String" "INT" "DOUBLE" ]  :jm_stepNavigation_12 jm_stepNavigation :jm_clear jm_clear :jm_clear_0 jm_clear :jm_beginFrame jm_beginFrame :jm_beginFrame_0 jm_beginFrame :jm_obstacles jm_obstacles :types_jm_obstacles_3 ["Any" "BasicArrayList" "BOOLEAN" "DOUBLE" ]  :jm_obstacles_3 jm_obstacles :jm_destination jm_destination :types_jm_destination_3 ["Any" "GDGameLayer" "INT" "INT" ]  :jm_destination_3 jm_destination :jm_cellCost jm_cellCost :jm_cellCost_6 jm_cellCost :jm_cost jm_cost :jm_cost_4 jm_cost :jm_plan jm_plan :types_jm_plan_8 ["Any" "Route" "GDGameLayer" "INT" "INT" "BOOLEAN" "INT" "INT" "INT" ]  :jm_plan_8 jm_plan :jm_findRoute jm_findRoute :types_jm_findRoute_5 ["Any" "INT" "INT" "INT" "INT" "ArrayList" ]  :jm_findRoute_5 jm_findRoute :jm_step jm_step :types_jm_step_13 ["Any" "GDGameLayer" "LONG" "INT" "INT" "BOOLEAN" "DOUBLE" "DOUBLE" "BOOLEAN" "DOUBLE" "DOUBLE" "INT" "INT" "INT" ]  :jm_step_13 jm_step})


