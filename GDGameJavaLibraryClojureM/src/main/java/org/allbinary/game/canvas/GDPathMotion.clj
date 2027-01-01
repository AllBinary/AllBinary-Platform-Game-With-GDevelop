;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Cell paths with rectangular obstacle costs, in layer coordinates. 
(ns GDPathMotion)

(JR/register 'GDPathMotion nil '[])

(def jsv_GRID (atom nil))
(def jsv_factory (atom nil))
(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_GRID [] (JR/ensure-init jclinit-state jclinit) @jsv_GRID)
(defn jstatic_set_GRID [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_GRID v))
(defn jstatic_factory [] (JR/ensure-init jclinit-state jclinit) @jsv_factory)
(defn jstatic_set_factory [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_factory v))
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_GRID (GDPathMotion_GridNavigation/jnew_0))
    (reset! jsv_factory (GDPathMotion_GridNavigationFactory/jnew_0))
    (reset! jsv_EMPTY (GDPathMotion/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :provider nil)
  (JR/fdefault this :obstacles nil)
  (JR/fdefault this :speedLimits nil)
  (JR/fdefault this :grids nil)
  (JR/fdefault this :routes nil)
  (JR/fdefault this :navigationCells nil)
  (JR/fdefault this :originX 0)
  (JR/fdefault this :originY 0)
  (JR/fdefault this :columns 0)
  (JR/fdefault this :rows 0)
  (JR/fdefault this :cellWidth 0)
  (JR/fdefault this :cellHeight 0)
  (JR/fdefault this :navigationObstacles nil)
    (JR/fset this :provider (GDPathMotion/jstatic_GRID))
    (JR/fset this :obstacles (JR/jvm-new java.util.ArrayList))
    (JR/fset this :speedLimits (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :grids (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :routes (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :navigationCells "")
    (JR/fset this :navigationObstacles "")
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPathMotion)] (jinit_0 o) o))

    
(defn jm_registerNavigation_1 [p_factory]
  (let [this nil l_factory p_factory]
        (GDPathMotion/jstatic_set_factory l_factory)))

    
(defn jm_movingAround_3 [this p_layer p_angle p_tolerance]
  (let [ l_layer p_layer l_angle p_angle l_tolerance p_tolerance l_route (volatile! nil)]
        (vreset! l_route (JR/invoke (JR/fget this :routes) :jm_get_1 l_layer))
        (and (and (some? @l_route) (> (JR/fget @l_route :speed) 0)) (<= (abs (java.lang.Math/IEEEremainder (double (- (JR/fget @l_route :heading) l_angle)) (double 360))) l_tolerance))))
(JR/signature 'GDPathMotion :jm_movingAround_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_movingAround_3)

    
(defn jm_speed_1 [this p_layer]
  (let [ l_layer p_layer l_route (volatile! nil)]
        (vreset! l_route (JR/invoke (JR/fget this :routes) :jm_get_1 l_layer))
        (if (nil? @l_route) 0.0 (JR/fget @l_route :speed))))
(JR/signature 'GDPathMotion :jm_speed_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_speed_1)

    
(defn jm_found_1 [this p_layer]
  (let [ l_layer p_layer l_route (volatile! nil)]
        (vreset! l_route (JR/invoke (JR/fget this :routes) :jm_get_1 l_layer))
        (and (and (and (some? @l_route) (not (JR/fget @l_route :pending))) (not (JR/fget @l_route :failedRefresh))) (not (JR/invoke (JR/fget @l_route :points) :jm_isEmpty_0)))))
(JR/signature 'GDPathMotion :jm_found_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_found_1)

    
(defn jm_paint_4 [this p_layer p_graphics p_x p_y]
  (let [ l_layer p_layer l_graphics p_graphics l_x p_x l_y p_y l_route (volatile! nil) l_previous (volatile! nil) l_startX (volatile! nil) l_startY (volatile! nil) l_node (volatile! nil) l_nextX (volatile! nil) l_nextY (volatile! nil) l_index (volatile! nil)](JR/method
        (vreset! l_route (JR/invoke (JR/fget this :routes) :jm_get_1 l_layer))
        (if (or (nil? @l_route) (JR/fget @l_route :pending))
            (do
            (JR/jreturn)))
        (vreset! l_previous (JR/invoke l_graphics :jm_getColor_0))
        (JR/invoke l_graphics :jm_setColor_1 (unchecked-int 0x4a4a4a))
        (vreset! l_startX (JR/add l_x (JR/div (JR/fget (JR/fget l_layer :gdObject) :width) 2)))
        (vreset! l_startY (JR/add l_y (JR/div (JR/fget (JR/fget l_layer :gdObject) :height) 2)))
        (do (vreset! l_index (JR/fget @l_route :next))
            (JR/jfor false false (< @l_index (JR/invoke (JR/fget @l_route :points) :jm_size_0)) (do (JR/vinc l_index 1 :int false))
            (vreset! l_node (JR/invoke (JR/fget @l_route :points) :jm_get_1 @l_index))
            (vreset! l_nextX (JR/add (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_x (JR/aget* @l_node 0))) (JR/invoke (JR/fget l_layer :gdObject) :jm_X_0))) (JR/div (JR/fget (JR/fget l_layer :gdObject) :width) 2)))
            (vreset! l_nextY (JR/add (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_y (JR/aget* @l_node 1))) (JR/invoke (JR/fget l_layer :gdObject) :jm_Y_0))) (JR/div (JR/fget (JR/fget l_layer :gdObject) :height) 2)))
            (JR/invoke l_graphics :jm_drawLine_4 @l_startX @l_startY @l_nextX @l_nextY)
            (JR/invoke l_graphics :jm_drawLine_4 @l_startX (unchecked-int (unchecked-add @l_startY 1)) @l_nextX (unchecked-int (unchecked-add @l_nextY 1)))
            (vreset! l_startX @l_nextX)
            (vreset! l_startY @l_nextY)))
        (JR/invoke l_graphics :jm_setColor_1 @l_previous))))
(JR/signature 'GDPathMotion :jm_paint_4 "Lorg/allbinary/game/layer/GDGameLayer;Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_4)

    
(defn jm_limit_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/invoke (JR/fget this :speedLimits) :jm_getOrDefault_2 l_layer 0.0)))
(JR/signature 'GDPathMotion :jm_limit_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_limit_1)

    
(defn jm_setSpeedLimit_2 [this p_layer p_limit]
  (let [ l_layer p_layer l_limit p_limit]
        (JR/invoke (JR/fget this :speedLimits) :jm_put_2 l_layer (max 0 l_limit))))
(JR/signature 'GDPathMotion :jm_setSpeedLimit_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_setSpeedLimit_2)

    
(defn jm_containsObstacle_1 [this p_obstacle]
  (let [ l_obstacle p_obstacle]
        (and (not (JR/invoke (JR/fget this :navigationCells) :jm_isEmpty_0)) (JR/invoke (JR/fget this :navigationObstacles) :jm_contains_1 (str (JR/s (str (JR/s "|") (JR/s (JR/fget (JR/fget l_obstacle :gdObject) :name)))) (JR/s "|"))))))
(JR/signature 'GDPathMotion :jm_containsObstacle_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_containsObstacle_1)

    
(defn jm_traversable_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (> (GDPathMotion/jm_cost_4 this l_x l_y 0 0) 0.0)))
(JR/signature 'GDPathMotion :jm_traversable_2 "II" 'jm_traversable_2)

    
(defn jm_setNavigation_8 [this p_cells p_x p_y p_width p_height p_cellWidth p_cellHeight p_obstacles]
  (let [ l_cells p_cells l_x p_x l_y p_y l_width p_width l_height p_height l_cellWidth p_cellWidth l_cellHeight p_cellHeight l_obstacles p_obstacles](JR/method
        (if (and (and (and (and (and (and (and (== (JR/fget this :columns) l_width) (== (JR/fget this :rows) l_height)) (== (JR/fget this :originX) l_x)) (== (JR/fget this :originY) l_y)) (== (JR/fget this :cellWidth) l_cellWidth)) (== (JR/fget this :cellHeight) l_cellHeight)) (JR/sequals (JR/fget this :navigationCells) l_cells)) (JR/sequals (JR/fget this :navigationObstacles) l_obstacles))
            (do
            (JR/jreturn)))
        (if (or (or (not (== (JR/slength l_cells) (unchecked-int (unchecked-multiply l_width l_height)))) (< l_cellWidth 1)) (< l_cellHeight 1))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Invalid scene navigation dimensions"))))
        (JR/fset this :provider (JR/invoke (GDPathMotion/jstatic_factory) :jm_bake_3 l_cells l_width l_height))
        (JR/fset this :navigationCells l_cells)
        (JR/fset this :navigationObstacles l_obstacles)
        (JR/fset this :originX l_x)
        (JR/fset this :originY l_y)
        (JR/fset this :columns l_width)
        (JR/fset this :rows l_height)
        (JR/fset this :cellWidth l_cellWidth)
        (JR/fset this :cellHeight l_cellHeight))))
(JR/signature 'GDPathMotion :jm_setNavigation_8 "Ljava/lang/String;IIIIIILjava/lang/String;" 'jm_setNavigation_8)

    
(defn jm_distanceSquared_1 [this p_layer]
  (let [ l_layer p_layer l_route (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil)](JR/method
        (vreset! l_route (JR/invoke (JR/fget this :routes) :jm_get_1 l_layer))
        (if (nil? @l_route)
            (do
            (JR/jreturn 0)))
        (vreset! l_dx (- (JR/invoke (JR/fget l_layer :gdObject) :jm_X_0) (JR/fget @l_route :targetX)))
        (vreset! l_dy (- (JR/invoke (JR/fget l_layer :gdObject) :jm_Y_0) (JR/fget @l_route :targetY)))
        (JR/d2i (JR/add (* @l_dx @l_dx) (* @l_dy @l_dy))))))
(JR/signature 'GDPathMotion :jm_distanceSquared_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_distanceSquared_1)

    
(defn jm_moving_1 [this p_layer]
  (let [ l_layer p_layer]
        (and (GDPathMotion/jm_found_1 this l_layer) (> (GDPathMotion/jm_speed_1 this l_layer) 0.0))))
(JR/signature 'GDPathMotion :jm_moving_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_moving_1)

    
(defn jm_reached_1 [this p_layer]
  (let [ l_layer p_layer]
        (not (JR/invoke (JR/fget this :routes) :jm_containsKey_1 l_layer))))
(JR/signature 'GDPathMotion :jm_reached_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_reached_1)

    
(defn jm_stepNavigation_12 [this p_layer p_state p_behavior p_elapsed p_speed p_acceleration p_rotate p_rotation p_offset p_prefix p_directions p_directionOffset]
  (let [ l_layer p_layer l_state p_state l_behavior p_behavior l_elapsed p_elapsed l_speed p_speed l_acceleration p_acceleration l_rotate p_rotate l_rotation p_rotation l_offset p_offset l_prefix p_prefix l_directions p_directions l_directionOffset p_directionOffset l_width (volatile! nil) l_height (volatile! nil) l_route (volatile! nil) l_angle (volatile! nil) l_direction (volatile! nil) l_animation (volatile! nil)](JR/method
        (if (not (JR/invoke l_state :jm_enabled_2 l_layer l_behavior))
            (do
            (JR/invoke (JR/fget this :routes) :jm_remove_1 l_layer)
            (JR/jreturn)))
        (vreset! l_width (max 1 (JR/fget this :cellWidth)))
        (vreset! l_height (max 1 (JR/fget this :cellHeight)))
        (GDPathMotion/jm_step_13 this l_layer l_elapsed @l_width @l_height true l_speed l_acceleration l_rotate l_rotation l_offset 0 (JR/fget this :originX) (JR/fget this :originY))
        (if (or (or (not (GDPathMotion/jm_moving_1 this l_layer)) (<= l_directions 0)) (JR/invoke l_prefix :jm_isEmpty_0))
            (do
            (JR/jreturn)))
        (vreset! l_route (JR/invoke (JR/fget this :routes) :jm_get_1 l_layer))
        (vreset! l_angle (- (JR/fget @l_route :heading) l_directionOffset))
        (vreset! l_direction (java.lang.Math/floorMod (double (JR/i32 (java.lang.Math/round (double (/ (double (* @l_angle (double (JR/c2i l_directions)))) 360.0))))) (double l_directions)))
        (vreset! l_animation (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimation_1 (str (JR/s l_prefix) (JR/s @l_direction))))
        (if (JR/invoke (JR/fget l_layer :gdObject) :jm_setAnimation_1 @l_animation)
            (do
            (JR/invoke l_layer :jm_resetAnimation_0))))))
(JR/signature 'GDPathMotion :jm_stepNavigation_12 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;Ljava/lang/String;JDDZDDLjava/lang/String;ID" 'jm_stepNavigation_12)

    
(defn jm_clear_0 [this]
  (let []
        (JR/fset this :provider (GDPathMotion/jstatic_GRID))
        (JR/fset this :navigationCells "")
        (JR/invoke (JR/fget this :obstacles) :jm_clear_0)
        (JR/invoke (JR/fget this :speedLimits) :jm_clear_0)
        (JR/invoke (JR/fget this :grids) :jm_clear_0)
        (JR/invoke (JR/fget this :routes) :jm_clear_0)))

    
(defn jm_beginFrame_0 [this]
  (let []
        (JR/invoke (JR/fget this :obstacles) :jm_clear_0)))

    
(defn jm_obstacles_3 [this p_objects p_blocked p_cost]
  (let [ l_objects p_objects l_blocked p_blocked l_cost p_cost]
        (JR/invoke (JR/fget this :obstacles) :jm_add_1 (GDPathMotion_Obstacle/jnew_2 l_objects (if l_blocked (unchecked-int (unchecked-negate (JR/c2i 1))) (max 1 l_cost))))))
(JR/signature 'GDPathMotion :jm_obstacles_3 "Lorg/allbinary/util/BasicArrayList;ZD" 'jm_obstacles_3)

    
(defn jm_destination_3 [this p_layer p_x p_y]
  (let [ l_layer p_layer l_x p_x l_y p_y l_previous (volatile! nil) l_route (volatile! nil) l_grid (volatile! nil)](JR/method
        (vreset! l_previous (JR/invoke (JR/fget this :routes) :jm_get_1 l_layer))
        (if (and (and (some? @l_previous) (JR/eq (JR/fget @l_previous :targetX) l_x)) (JR/eq (JR/fget @l_previous :targetY) l_y))
            (do
            (JR/fset @l_previous :failedRefresh false)
            (JR/jreturn)))
        (vreset! l_route (GDPathMotion_Route/jnew_3 (JR/fget l_layer :gdObject) l_x l_y))
        (if (and (and (some? @l_previous) (JR/eq (java.lang.Math/round (double (JR/fget @l_previous :x))) (JR/invoke (JR/fget l_layer :gdObject) :jm_X_0))) (JR/eq (java.lang.Math/round (double (JR/fget @l_previous :y))) (JR/invoke (JR/fget l_layer :gdObject) :jm_Y_0)))
            (do
            (JR/fset @l_route :x (JR/fget @l_previous :x))
            (JR/fset @l_route :y (JR/fget @l_previous :y))
            (JR/fset @l_route :speed (JR/fget @l_previous :speed))
            (JR/fset @l_route :angle (JR/fget @l_previous :angle))
            (JR/fset @l_route :heading (JR/fget @l_previous :heading))))
        (JR/invoke (JR/fget this :routes) :jm_put_2 l_layer @l_route)
        (vreset! l_grid (JR/invoke (JR/fget this :grids) :jm_get_1 l_layer))
        (if (some? @l_grid)
            (do
            (GDPathMotion/jm_plan_8 this @l_route l_layer (JR/aget* @l_grid 0) (JR/aget* @l_grid 1) (not (== (JR/aget* @l_grid 2) 0)) (JR/aget* @l_grid 3) (JR/aget* @l_grid 4) (JR/aget* @l_grid 5))
            (if (and (and (and (and (JR/invoke (JR/fget @l_route :points) :jm_isEmpty_0) (some? @l_previous)) (< (JR/fget @l_previous :next) (JR/invoke (JR/fget @l_previous :points) :jm_size_0))) (JR/eq (java.lang.Math/round (double (JR/fget @l_previous :x))) (JR/invoke (JR/fget l_layer :gdObject) :jm_X_0))) (JR/eq (java.lang.Math/round (double (JR/fget @l_previous :y))) (JR/invoke (JR/fget l_layer :gdObject) :jm_Y_0)))
                (do
                (JR/fset @l_previous :failedRefresh true)
                (JR/invoke (JR/fget this :routes) :jm_put_2 l_layer @l_previous))))))))
(JR/signature 'GDPathMotion :jm_destination_3 "Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_destination_3)

    
(defn jm_cellCost_6 [this p_costs p_index p_x p_y p_borderX p_borderY]
  (let [ l_costs p_costs l_index p_index l_x p_x l_y p_y l_borderX p_borderX l_borderY p_borderY]
        (if (== (JR/aget* l_costs l_index) 0.0)
            (do
            (JR/aset* l_costs l_index (GDPathMotion/jm_cost_4 this l_x l_y l_borderX l_borderY))))
        (JR/aget* l_costs l_index)))
(JR/signature 'GDPathMotion :jm_cellCost_6 "[DIIIII" 'jm_cellCost_6)

    
(defn jm_cost_4 [this p_x p_y p_borderX p_borderY]
  (let [ l_x p_x l_y p_y l_borderX p_borderX l_borderY p_borderY l_col (volatile! nil) l_row (volatile! nil) l_rate (volatile! nil) l_obstacle (volatile! nil) l_obj (volatile! nil) l_i (volatile! nil) l_ (volatile! nil) l_set (volatile! nil)](JR/method
        (if (not (JR/invoke (JR/fget this :navigationCells) :jm_isEmpty_0))
            (do
            (vreset! l_col (java.lang.Math/floorDiv (double (unchecked-int (unchecked-subtract l_x (JR/fget this :originX)))) (double (JR/fget this :cellWidth))))
            (vreset! l_row (java.lang.Math/floorDiv (double (unchecked-int (unchecked-subtract l_y (JR/fget this :originY)))) (double (JR/fget this :cellHeight))))
            (if (or (or (or (< @l_col 0) (< @l_row 0)) (>= @l_col (JR/fget this :columns))) (>= @l_row (JR/fget this :rows)))
                (do
                (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 1))))))))
            (JR/jreturn (double (JR/c2i (if (== (JR/c2i (JR/char-at (JR/fget this :navigationCells) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row (JR/fget this :columns))) @l_col)))) (JR/c2i \1)) (unchecked-int (unchecked-negate (JR/c2i 1))) 1))))))
        (vreset! l_rate 1.0)
        (let [jfe_N98465 (JR/invoke (JR/fget this :obstacles) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N98465 :jm_hasNext_0) (vreset! l_set (JR/invoke jfe_N98465 :jm_next_0))
            (do (vreset! l_i 0)
                (JR/jfor false true (< @l_i (JR/invoke (JR/fget @l_set :objects) :jm_size_0)) (do (JR/vinc l_i 1 :int false))
                (vreset! l_obstacle (JR/invoke (JR/fget @l_set :objects) :jm_get_1 @l_i))
                (if (JR/invoke @l_obstacle :jm_isDestroyed_0)
                    (do
                    (JR/jcontinue)))
                (vreset! l_obj (JR/fget @l_obstacle :gdObject))
                (if (and (and (and (>= l_x (unchecked-int (unchecked-subtract (JR/invoke @l_obj :jm_X_0) l_borderX))) (< l_x (unchecked-int (unchecked-add (unchecked-int (unchecked-add (JR/invoke @l_obj :jm_X_0) (JR/fget @l_obj :width))) l_borderX)))) (>= l_y (unchecked-int (unchecked-subtract (JR/invoke @l_obj :jm_Y_0) l_borderY)))) (< l_y (unchecked-int (unchecked-add (unchecked-int (unchecked-add (JR/invoke @l_obj :jm_Y_0) (JR/fget @l_obj :height))) l_borderY))))
                    (do
                    (if (< (JR/fget @l_set :cost) 0)
                        (do
                        (JR/jreturn (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 1))))))))
                    (vreset! l_rate (max @l_rate (JR/fget @l_set :cost)))))))))
        @l_rate)))
(JR/signature 'GDPathMotion :jm_cost_4 "IIII" 'jm_cost_4)

    
(defn jm_plan_8 [this p_route p_layer p_width p_height p_diagonal p_border p_offsetX p_offsetY]
  (let [ l_route p_route l_layer p_layer l_width p_width l_height p_height l_diagonal p_diagonal l_border p_border l_offsetX p_offsetX l_offsetY p_offsetY l_obj (volatile! nil) l_halfWidth (volatile! nil) l_halfHeight (volatile! nil) l_borderX (volatile! nil) l_borderY (volatile! nil) l_sx (volatile! nil) l_sy (volatile! nil) l_tx (volatile! nil) l_ty (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_cols (volatile! nil) l_rows (volatile! nil) l_size (volatile! nil) l_start (volatile! nil) l_end (volatile! nil) l_distances (volatile! nil) l_costs (volatile! nil) l_parent (volatile! nil) l_visited (volatile! nil) l_queue (volatile! nil) l_id (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_next (volatile! nil) l_px (volatile! nil) l_py (volatile! nil) l_cost (volatile! nil) l_d (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_v (volatile! nil)](JR/method
        (JR/fset l_route :pending false)
        (vreset! l_obj (JR/fget l_layer :gdObject))
        (if (not (JR/eq (JR/fget this :provider) (GDPathMotion/jstatic_GRID)))
            (do
            (GDPathMotion/jm_findRoute_5 this (JR/invoke @l_obj :jm_X_0) (JR/invoke @l_obj :jm_Y_0) (JR/fget l_route :targetX) (JR/fget l_route :targetY) (JR/fget l_route :points))
            (JR/jreturn)))
        (vreset! l_halfWidth (if (or (JR/invoke l_layer :jm_hasPathOrigin_0) (not (JR/invoke (JR/fget this :navigationCells) :jm_isEmpty_0))) 0 (JR/idiv (JR/fget @l_obj :width) 2)))
        (vreset! l_halfHeight (if (or (JR/invoke l_layer :jm_hasPathOrigin_0) (not (JR/invoke (JR/fget this :navigationCells) :jm_isEmpty_0))) 0 (JR/idiv (JR/fget @l_obj :height) 2)))
        (vreset! l_borderX (unchecked-int (unchecked-add @l_halfWidth l_border)))
        (vreset! l_borderY (unchecked-int (unchecked-add @l_halfHeight l_border)))
        (vreset! l_sx (java.lang.Math/floorDiv (double (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke @l_obj :jm_X_0) @l_halfWidth)) l_offsetX))) (double l_width)))
        (vreset! l_sy (java.lang.Math/floorDiv (double (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke @l_obj :jm_Y_0) @l_halfHeight)) l_offsetY))) (double l_height)))
        (vreset! l_tx (java.lang.Math/floorDiv (double (- (JR/add (JR/fget l_route :targetX) @l_halfWidth) l_offsetX)) (double l_width)))
        (vreset! l_ty (java.lang.Math/floorDiv (double (- (JR/add (JR/fget l_route :targetY) @l_halfHeight) l_offsetY)) (double l_height)))
        (if (and (or (not (== @l_sx @l_tx)) (not (== @l_sy @l_ty))) (< (GDPathMotion/jm_cost_4 this (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_offsetX (unchecked-int (unchecked-multiply @l_tx l_width)))) (JR/idiv l_width 2))) (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_offsetY (unchecked-int (unchecked-multiply @l_ty l_height)))) (JR/idiv l_height 2))) @l_borderX @l_borderY) 0.0))
            (do
            (JR/jreturn)))
        (vreset! l_left (- (min @l_sx @l_tx) 32))
        (vreset! l_top (- (min @l_sy @l_ty) 32))
        (vreset! l_cols (JR/add (abs (unchecked-int (unchecked-subtract @l_tx @l_sx))) 65))
        (vreset! l_rows (JR/add (abs (unchecked-int (unchecked-subtract @l_ty @l_sy))) 65))
        (if (or (or (< @l_cols 1) (< @l_rows 1)) (> (unchecked-multiply @l_cols @l_rows) 1000000))
            (do
            (JR/jreturn)))
        (vreset! l_size (unchecked-int (unchecked-multiply @l_cols @l_rows)))
        (vreset! l_start (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract @l_sy @l_top)) @l_cols)) @l_sx)) @l_left)))
        (vreset! l_end (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract @l_ty @l_top)) @l_cols)) @l_tx)) @l_left)))
        (vreset! l_distances (JR/anew "DOUBLE" 1 @l_size))
        (vreset! l_costs (JR/anew "DOUBLE" 1 @l_size))
        (vreset! l_parent (JR/anew "INT" 1 @l_size))
        (vreset! l_visited (JR/anew "BOOLEAN" 1 @l_size))
        (vreset! l_queue (JR/jvm-new java.util.PriorityQueue))
        (JR/invoke @l_queue :jm_add_1 (GDPathMotion_Node/jnew_2 @l_start 0))
        (JR/jwhile true true (not (JR/invoke @l_queue :jm_isEmpty_0))
            (vreset! l_id (JR/fget (JR/invoke @l_queue :jm_remove_0) :id))
            (if (JR/aget* @l_visited @l_id)
                (do
                (JR/jcontinue)))
            (JR/aset* @l_visited @l_id true)
            (if (== @l_id @l_end)
                (do
                (JR/jbreak)))
            (vreset! l_x (rem @l_id @l_cols))
            (vreset! l_y (JR/idiv @l_id @l_cols))
            (do (vreset! l_dy (unchecked-int (unchecked-negate (JR/c2i 1))))
                (JR/jfor false false (<= @l_dy 1) (do (JR/vinc l_dy 1 :int false))
                (do (vreset! l_dx (unchecked-int (unchecked-negate (JR/c2i 1))))
                    (JR/jfor false true (<= @l_dx 1) (do (JR/vinc l_dx 1 :int false))
                    (if (or (or (or (or (and (not l_diagonal) (not (== (unchecked-int (unchecked-multiply @l_dx @l_dy)) 0))) (< (unchecked-int (unchecked-add @l_x @l_dx)) 0)) (>= (unchecked-int (unchecked-add @l_x @l_dx)) @l_cols)) (< (unchecked-int (unchecked-add @l_y @l_dy)) 0)) (>= (unchecked-int (unchecked-add @l_y @l_dy)) @l_rows))
                        (do
                        (JR/jcontinue)))
                    (vreset! l_next (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_id @l_dx)) (unchecked-int (unchecked-multiply @l_dy @l_cols)))))
                    (if (JR/aget* @l_visited @l_next)
                        (do
                        (JR/jcontinue)))
                    (vreset! l_px (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_offsetX (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_x @l_dx)) @l_left)) l_width)))) (JR/idiv l_width 2))))
                    (vreset! l_py (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_offsetY (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_y @l_dy)) @l_top)) l_height)))) (JR/idiv l_height 2))))
                    (vreset! l_cost (GDPathMotion/jm_cellCost_6 this @l_costs @l_next @l_px @l_py @l_borderX @l_borderY))
                    (if (or (< @l_cost 0.0) (and (not (== (unchecked-int (unchecked-multiply @l_dx @l_dy)) 0)) (or (< (GDPathMotion/jm_cellCost_6 this @l_costs (unchecked-int (unchecked-subtract @l_next @l_dx)) (unchecked-int (unchecked-subtract @l_px (unchecked-int (unchecked-multiply @l_dx l_width)))) @l_py @l_borderX @l_borderY) 0.0) (< (GDPathMotion/jm_cellCost_6 this @l_costs (unchecked-int (unchecked-subtract @l_next (unchecked-int (unchecked-multiply @l_dy @l_cols)))) @l_px (unchecked-int (unchecked-subtract @l_py (unchecked-int (unchecked-multiply @l_dy l_height)))) @l_borderX @l_borderY) 0.0))))
                        (do
                        (JR/jcontinue)))
                    (vreset! l_d (JR/add (JR/aget* @l_distances @l_id) (* (java.lang.Math/hypot (double (unchecked-int (unchecked-multiply @l_dx l_width))) (double (unchecked-int (unchecked-multiply @l_dy l_height)))) @l_cost)))
                    (if (and (not (== (JR/aget* @l_distances @l_next) 0.0)) (<= (JR/aget* @l_distances @l_next) @l_d))
                        (do
                        (JR/jcontinue)))
                    (JR/aset* @l_distances @l_next @l_d)
                    (JR/aset* @l_parent @l_next @l_id)
                    (JR/invoke @l_queue :jm_add_1 (GDPathMotion_Node/jnew_2 @l_next (JR/add @l_d (java.lang.Math/hypot (double (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_tx @l_x)) @l_dx)) @l_left)) l_width))) (double (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_ty @l_y)) @l_dy)) @l_top)) l_height))))))))))))
        (if (not (JR/aget* @l_visited @l_end))
            (do
            (JR/jreturn)))
        (JR/invoke (JR/fget l_route :points) :jm_add_1 (JR/afrom "INT" 1 [(JR/fget l_route :targetX) (JR/fget l_route :targetY)]))
        (if (not (== @l_end @l_start))
            (do
            (do (vreset! l_v (JR/aget* @l_parent @l_end))
                (JR/jfor false false (not (== @l_v @l_start)) (do (vreset! l_v (JR/aget* @l_parent @l_v)))
                (JR/invoke (JR/fget l_route :points) :jm_add_1 (JR/afrom "INT" 1 [(unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_offsetX (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (rem @l_v @l_cols) @l_left)) l_width)))) (JR/idiv l_width 2))) @l_halfWidth)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (unchecked-int (unchecked-add l_offsetY (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add (JR/idiv @l_v @l_cols) @l_top)) l_height)))) (JR/idiv l_height 2))) @l_halfHeight))]))))))
        (java.util.Collections/reverse (JR/fget l_route :points)))))
(JR/signature 'GDPathMotion :jm_plan_8 "Lorg/allbinary/game/canvas/GDPathMotion$Route;Lorg/allbinary/game/layer/GDGameLayer;IIZIII" 'jm_plan_8)

    
(defn jm_findRoute_5 [this p_x p_y p_tx p_ty p_points]
  (let [ l_x p_x l_y p_y l_tx p_tx l_ty p_ty l_points p_points l_path (volatile! nil) l_i (volatile! nil)](JR/method
        (if (or (not (GDPathMotion/jm_traversable_2 this l_x l_y)) (not (GDPathMotion/jm_traversable_2 this l_tx l_ty)))
            (do
            (JR/jreturn)))
        (vreset! l_path (JR/invoke (JR/fget this :provider) :jm_findPath_4 (JR/add (java.lang.Math/floorDiv (double (unchecked-int (unchecked-subtract l_x (JR/fget this :originX)))) (double (JR/fget this :cellWidth))) 0.5) (JR/add (java.lang.Math/floorDiv (double (unchecked-int (unchecked-subtract l_y (JR/fget this :originY)))) (double (JR/fget this :cellHeight))) 0.5) (JR/add (java.lang.Math/floorDiv (double (unchecked-int (unchecked-subtract l_tx (JR/fget this :originX)))) (double (JR/fget this :cellWidth))) 0.5) (JR/add (java.lang.Math/floorDiv (double (unchecked-int (unchecked-subtract l_ty (JR/fget this :originY)))) (double (JR/fget this :cellHeight))) 0.5)))
        (if (== (JR/alen @l_path) 0)
            (do
            (JR/jreturn)))
        (do (vreset! l_i 3)
            (JR/jfor false false (< @l_i (unchecked-int (unchecked-subtract (JR/alen @l_path) 3))) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 3))))
            (JR/invoke l_points :jm_add_1 (JR/afrom "INT" 1 [(JR/add (JR/fget this :originX) (java.lang.Math/round (double (* (JR/aget* @l_path @l_i) (JR/f32 (JR/fget this :cellWidth)))))) (JR/add (JR/fget this :originY) (java.lang.Math/round (double (* (JR/aget* @l_path (unchecked-int (unchecked-add @l_i 1))) (JR/f32 (JR/fget this :cellHeight))))))]))))
        (JR/invoke l_points :jm_add_1 (JR/afrom "INT" 1 [l_tx l_ty])))))
(JR/signature 'GDPathMotion :jm_findRoute_5 "IIIILjava/util/ArrayList;" 'jm_findRoute_5)

    
(defn jm_step_13 [this p_layer p_milliseconds p_cellWidth p_cellHeight p_diagonal p_speed p_acceleration p_rotate p_rotationSpeed p_offset p_border p_offsetX p_offsetY]
  (let [ l_layer p_layer l_milliseconds p_milliseconds l_cellWidth p_cellWidth l_cellHeight p_cellHeight l_diagonal p_diagonal l_speed p_speed l_acceleration p_acceleration l_rotate p_rotate l_rotationSpeed p_rotationSpeed l_offset p_offset l_border p_border l_offsetX p_offsetX l_offsetY p_offsetY l_route (volatile! nil) l_obj (volatile! nil) l_seconds (volatile! nil) l_limitSpeed (volatile! nil) l_remaining (volatile! nil) l_point (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_distance (volatile! nil) l_turn (volatile! nil) l_limit (volatile! nil)](JR/method
        (vreset! l_route (JR/invoke (JR/fget this :routes) :jm_get_1 l_layer))
        (if (not (JR/invoke (JR/fget this :grids) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :grids) :jm_put_2 l_layer (JR/afrom "INT" 1 [(max 1 l_cellWidth) (max 1 l_cellHeight) (if l_diagonal 1 0) l_border l_offsetX l_offsetY]))))
        (if (or (nil? @l_route) (<= l_milliseconds 0))
            (do
            (JR/jreturn)))
        (vreset! l_obj (JR/fget l_layer :gdObject))
        (if (JR/fget @l_route :pending)
            (do
            (GDPathMotion/jm_plan_8 this @l_route l_layer (max 1 l_cellWidth) (max 1 l_cellHeight) l_diagonal l_border l_offsetX l_offsetY)))
        (vreset! l_seconds (* (double (JR/c2i l_milliseconds)) 0.001))
        (vreset! l_limitSpeed (JR/invoke (JR/fget this :speedLimits) :jm_getOrDefault_2 l_layer l_speed))
        (JR/fset @l_route :speed (if (> l_acceleration 0.0) (min @l_limitSpeed (JR/add (JR/fget @l_route :speed) (* l_acceleration @l_seconds))) @l_limitSpeed))
        (vreset! l_remaining (* (JR/fget @l_route :speed) @l_seconds))
        (JR/jwhile true false (and (< (JR/fget @l_route :next) (JR/invoke (JR/fget @l_route :points) :jm_size_0)) (> @l_remaining 0.0))
            (vreset! l_point (JR/invoke (JR/fget @l_route :points) :jm_get_1 (JR/fget @l_route :next)))
            (vreset! l_dx (- (JR/aget* @l_point 0) (JR/fget @l_route :x)))
            (vreset! l_dy (- (JR/aget* @l_point 1) (JR/fget @l_route :y)))
            (vreset! l_distance (java.lang.Math/hypot (double @l_dx) (double @l_dy)))
            (if (> @l_distance 0.0)
                (do
                (JR/fset @l_route :heading (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_dy) (double @l_dx)))))))
            (if (and l_rotate (> @l_distance 0.0))
                (do
                (vreset! l_turn (java.lang.Math/IEEEremainder (double (- (JR/add (JR/fget @l_route :heading) l_offset) (JR/fget @l_route :angle))) (double 360)))
                (vreset! l_limit (* l_rotationSpeed @l_seconds))
                (JR/fset @l_route :angle (JR/add (JR/fget @l_route :angle) (max (- @l_limit) (min @l_turn @l_limit))))
                (JR/invoke @l_obj :jm_setAngle_2 (JR/i16 (java.lang.Math/round (double (JR/fget @l_route :angle)))) l_layer)))
            (if (<= @l_distance @l_remaining)
                (do
                (JR/fset @l_route :x (JR/aget* @l_point 0))
                (JR/fset @l_route :y (JR/aget* @l_point 1))
                (vreset! l_remaining (- @l_remaining @l_distance))
                (JR/finc @l_route :next 1 :any false))
                (do
                (JR/fset @l_route :x (JR/add (JR/fget @l_route :x) (/ (double (* @l_dx @l_remaining)) @l_distance)))
                (JR/fset @l_route :y (JR/add (JR/fget @l_route :y) (/ (double (* @l_dy @l_remaining)) @l_distance)))
                (JR/jbreak))))
        (if (not (JR/invoke (JR/fget @l_route :points) :jm_isEmpty_0))
            (do
            (JR/invoke @l_obj :jm_setX_1 (JR/i32 (java.lang.Math/round (double (JR/fget @l_route :x)))))
            (JR/invoke @l_obj :jm_setY_1 (JR/i32 (java.lang.Math/round (double (JR/fget @l_route :y)))))
            (JR/invoke l_layer :jm_updatePosition_0)))
        (if (>= (JR/fget @l_route :next) (JR/invoke (JR/fget @l_route :points) :jm_size_0))
            (do
            (JR/invoke (JR/fget this :routes) :jm_remove_1 l_layer))))))
(JR/signature 'GDPathMotion :jm_step_13 "Lorg/allbinary/game/layer/GDGameLayer;JIIZDDZDDIII" 'jm_step_13)


;; Optional mesh providers work in grid units and return XYZ triples with both endpoints. 
(ns GDPathMotion_Navigation)

(JR/register 'GDPathMotion_Navigation nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

        

(ns GDPathMotion_NavigationFactory)

(JR/register 'GDPathMotion_NavigationFactory nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

        

;; No mesh provider: the cells are searched here. 
(ns GDPathMotion_GridNavigation)

(JR/register 'GDPathMotion_GridNavigation nil '[GDPathMotion_Navigation])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPathMotion_GridNavigation)] (jinit_0 o) o))

        
(defn jm_findPath_4 [this p_startX p_startY p_endX p_endY]
  (let [ l_startX p_startX l_startY p_startY l_endX p_endX l_endY p_endY]
            (JR/anew "FLOAT" 1 0)))
(JR/signature 'GDPathMotion_GridNavigation :jm_findPath_4 "FFFF" 'jm_findPath_4)


(ns GDPathMotion_GridNavigationFactory)

(JR/register 'GDPathMotion_GridNavigationFactory nil '[GDPathMotion_NavigationFactory])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPathMotion_GridNavigationFactory)] (jinit_0 o) o))

        
(defn jm_bake_3 [this p_cells p_columns p_rows]
  (let [ l_cells p_cells l_columns p_columns l_rows p_rows]
            (GDPathMotion/jstatic_GRID)))
(JR/signature 'GDPathMotion_GridNavigationFactory :jm_bake_3 "Ljava/lang/String;II" 'jm_bake_3)


(ns GDPathMotion_Obstacle)

(JR/register 'GDPathMotion_Obstacle nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :objects nil)
  (JR/fdefault this :cost 0.0)
  this)

        
(defn jinit_2 [this p_objects p_cost]
  (let [ l_objects p_objects l_cost p_cost]
    nil (jinitfields this)
            (JR/fset this :objects l_objects)
            (JR/fset this :cost l_cost))
  this)

(defn jnew_2 [p_objects p_cost ]
  (let [o (JR/alloc 'GDPathMotion_Obstacle)] (jinit_2 o p_objects p_cost) o))


(ns GDPathMotion_Node)

(JR/register 'GDPathMotion_Node nil '[java.lang.Comparable])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :id 0)
  (JR/fdefault this :score 0.0)
  this)

        
(defn jinit_2 [this p_id p_score]
  (let [ l_id p_id l_score p_score]
    nil (jinitfields this)
            (JR/fset this :id l_id)
            (JR/fset this :score l_score))
  this)

(defn jnew_2 [p_id p_score ]
  (let [o (JR/alloc 'GDPathMotion_Node)] (jinit_2 o p_id p_score) o))

        
(defn jm_compareTo_1 [this p_other]
  (let [ l_other p_other]
            (java.lang.Double/compare (JR/fget this :score) (JR/fget l_other :score))))
(JR/signature 'GDPathMotion_Node :jm_compareTo_1 "Lorg/allbinary/game/canvas/GDPathMotion$Node;" 'jm_compareTo_1)


(ns GDPathMotion_Route)

(JR/register 'GDPathMotion_Route nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :points nil)
  (JR/fdefault this :x 0.0)
  (JR/fdefault this :y 0.0)
  (JR/fdefault this :speed 0.0)
  (JR/fdefault this :angle 0.0)
  (JR/fdefault this :heading 0.0)
  (JR/fdefault this :targetX 0)
  (JR/fdefault this :targetY 0)
  (JR/fdefault this :next 0)
  (JR/fdefault this :pending false)
  (JR/fdefault this :failedRefresh false)
        (JR/fset this :points (JR/jvm-new java.util.ArrayList))
        (JR/fset this :pending true)
  this)

        
(defn jinit_3 [this p_anyType p_x p_y]
  (let [ l_anyType p_anyType l_x p_x l_y p_y]
    nil (jinitfields this)
            (JR/fset this :x (double (JR/c2i (JR/invoke l_anyType :jm_X_0))))
            (JR/fset this :y (double (JR/c2i (JR/invoke l_anyType :jm_Y_0))))
            (JR/fset this :angle (double (JR/c2i (JR/invoke l_anyType :jm_Angle_0))))
            (JR/fset this :targetX l_x)
            (JR/fset this :targetY l_y))
  this)

(defn jnew_3 [p_anyType p_x p_y ]
  (let [o (JR/alloc 'GDPathMotion_Route)] (jinit_3 o p_anyType p_x p_y) o))



