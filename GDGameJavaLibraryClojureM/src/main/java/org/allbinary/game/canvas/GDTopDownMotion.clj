;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Top-down controls integrated in seconds, retaining subpixel motion between frames. 
(ns GDTopDownMotion)

(JR/register 'GDTopDownMotion nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :motions nil)
  (JR/fdefault this :bounds nil)
    (JR/fset this :motions (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :bounds (JR/jvm-new java.util.HashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDTopDownMotion)] (jinit_0 o) o))

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :motions) :jm_clear_0)
        (JR/invoke (JR/fget this :bounds) :jm_clear_0)))

    
(defn jm_grid_4 [this p_layer p_cellSize p_offsetX p_offsetY]
  (let [ l_layer p_layer l_cellSize p_cellSize l_offsetX p_offsetX l_offsetY p_offsetY l_motion (volatile! nil)]
        (vreset! l_motion (GDTopDownMotion/jm_motion_1 this l_layer))
        (JR/fset @l_motion :cellSize l_cellSize)
        (JR/fset @l_motion :offsetX l_offsetX)
        (JR/fset @l_motion :offsetY l_offsetY)))
(JR/signature 'GDTopDownMotion :jm_grid_4 "Lorg/allbinary/game/layer/GDGameLayer;III" 'jm_grid_4)

    
(defn jm_usesGrid_1 [this p_layer]
  (let [ l_layer p_layer]
        (and (JR/invoke (JR/fget this :motions) :jm_containsKey_1 l_layer) (> (JR/fget (JR/invoke (JR/fget this :motions) :jm_get_1 l_layer) :cellSize) 0))))
(JR/signature 'GDTopDownMotion :jm_usesGrid_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_usesGrid_1)

    
(defn jm_velocity_2 [this p_layer p_horizontal]
  (let [ l_layer p_layer l_horizontal p_horizontal l_motion (volatile! nil)]
        (vreset! l_motion (GDTopDownMotion/jm_motion_1 this l_layer))
        (if l_horizontal (JR/fget @l_motion :vx) (JR/fget @l_motion :vy))))
(JR/signature 'GDTopDownMotion :jm_velocity_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_velocity_2)

    
(defn jm_angle_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fget (GDTopDownMotion/jm_motion_1 this l_layer) :movementAngle)))
(JR/signature 'GDTopDownMotion :jm_angle_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_angle_1)

    
(defn jm_stoppingCell_5 [p_position p_speed p_deceleration p_cellSize p_offset]
  (let [this nil l_position p_position l_speed p_speed l_deceleration p_deceleration l_cellSize p_cellSize l_offset p_offset l_distance (volatile! nil) l_index (volatile! nil)]
        (vreset! l_distance (if (> l_deceleration 0.0) (/ (double (* l_speed (abs l_speed))) (* 2.0 l_deceleration)) 0))
        (vreset! l_index (/ (double (JR/add (double (JR/c2i (unchecked-int (unchecked-subtract l_position l_offset)))) @l_distance)) (double (JR/c2i l_cellSize))))
        (unchecked-int (unchecked-add l_offset (unchecked-int (unchecked-multiply l_cellSize (JR/d2i (if (< l_speed 0.0) (java.lang.Math/floor (double @l_index)) (java.lang.Math/ceil (double @l_index))))))))))

    
(defn jm_arrivalVelocity_4 [p_distance p_limit p_deceleration p_dt]
  (let [this nil l_distance p_distance l_limit p_limit l_deceleration p_deceleration l_dt p_dt l_speed (volatile! nil)](JR/method
        (if (<= l_dt 0.0)
            (do
            (JR/jreturn 0.0)))
        (vreset! l_speed (if (> l_deceleration 0.0) (min l_limit (java.lang.Math/sqrt (double (* (* 2.0 l_deceleration) (abs l_distance))))) l_limit))
        (java.lang.Math/copySign (double (min @l_speed (/ (double (abs l_distance)) l_dt))) (double l_distance)))))

    
(defn jm_animateDirection_4 [this p_layer p_prefix p_directions p_offset]
  (let [ l_layer p_layer l_prefix p_prefix l_directions p_directions l_offset p_offset l_body (volatile! nil) l_degrees (volatile! nil) l_heading (volatile! nil) l_animation (volatile! nil)](JR/method
        (vreset! l_body (GDTopDownMotion/jm_motion_1 this l_layer))
        (if (or (< l_directions 1) (not (GDTopDownMotion/jm_moving_1 this l_layer)))
            (do
            (JR/jreturn)))
        (vreset! l_degrees (- (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (JR/fget @l_body :vy)) (double (JR/fget @l_body :vx))))) l_offset))
        (vreset! l_heading (java.lang.Math/floorMod (double (JR/i32 (java.lang.Math/round (double (/ (double (* @l_degrees (double (JR/c2i l_directions)))) 360.0))))) (double l_directions)))
        (vreset! l_animation (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimation_1 (str (JR/s l_prefix) (JR/s @l_heading))))
        (if (JR/invoke (JR/fget l_layer :gdObject) :jm_setAnimation_1 @l_animation)
            (do
            (JR/invoke l_layer :jm_resetAnimation_0))))))
(JR/signature 'GDTopDownMotion :jm_animateDirection_4 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;ID" 'jm_animateDirection_4)

    
(defn jm_active_3 [this p_layer p_state p_behavior]
  (let [ l_layer p_layer l_state p_state l_behavior p_behavior l_body (volatile! nil)](JR/method
        (if (JR/invoke l_state :jm_enabled_2 l_layer l_behavior)
            (do
            (JR/jreturn true)))
        (vreset! l_body (GDTopDownMotion/jm_motion_1 this l_layer))
        (JR/fset @l_body :controls 0)
        (JR/fset @l_body :vx 0)
        (JR/fset @l_body :vy 0)
        (JR/fset @l_body :remainderX 0)
        (JR/fset @l_body :remainderY 0)
        (JR/fset @l_body :brakingX false)
        (JR/fset @l_body :brakingY false)
        (JR/invoke (JR/fget @l_body :barriers) :jm_clear_0)
        false)))
(JR/signature 'GDTopDownMotion :jm_active_3 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;Ljava/lang/String;" 'jm_active_3)

    
(defn jm_usePixelIsometry_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fset (GDTopDownMotion/jm_motion_1 this l_layer) :pixelIsometric true)))
(JR/signature 'GDTopDownMotion :jm_usePixelIsometry_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_usePixelIsometry_1)

    
(defn jm_needsBounds_0 [this]
  (let []
        (JR/invoke (JR/fget this :bounds) :jm_isEmpty_0)))

    
(defn jm_registerBounds_5 [this p_name p_animation p_originX p_originY p_polygons]
  (let [ l_name p_name l_animation p_animation l_originX p_originX l_originY p_originY l_polygons p_polygons l_rectangles (volatile! nil) l_left (volatile! nil) l_right (volatile! nil) l_top (volatile! nil) l_bottom (volatile! nil) l_i (volatile! nil) l_ (volatile! nil) l_points (volatile! nil)]
        (vreset! l_rectangles (JR/jvm-new java.util.ArrayList))
        (let [jfe_N89178 l_polygons jfi_N89178 (volatile! 0)]
            (JR/jfor false true (< @jfi_N89178 (JR/alen jfe_N89178)) (vswap! jfi_N89178 inc) (vreset! l_points (JR/aget* jfe_N89178 @jfi_N89178))
            (if (< (JR/alen @l_points) 6)
                (do
                (JR/jcontinue)))
            (vreset! l_left (JR/aget* @l_points 0))
            (vreset! l_right @l_left)
            (vreset! l_top (JR/aget* @l_points 1))
            (vreset! l_bottom @l_top)
            (do (vreset! l_i 2)
                (JR/jfor false false (< @l_i (JR/alen @l_points)) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 2))))
                (vreset! l_left (min @l_left (JR/aget* @l_points @l_i)))
                (vreset! l_right (max @l_right (JR/aget* @l_points @l_i)))
                (vreset! l_top (min @l_top (JR/aget* @l_points (unchecked-int (unchecked-add @l_i 1)))))
                (vreset! l_bottom (max @l_bottom (JR/aget* @l_points (unchecked-int (unchecked-add @l_i 1)))))))
            (if (and (> @l_right @l_left) (> @l_bottom @l_top))
                (do
                (JR/invoke @l_rectangles :jm_add_1 (JR/afrom "INT" 1 [(JR/d2i (java.lang.Math/floor (double (- @l_left l_originX)))) (JR/d2i (java.lang.Math/floor (double (- @l_top l_originY)))) (JR/d2i (java.lang.Math/ceil (double (- @l_right l_originX)))) (JR/d2i (java.lang.Math/ceil (double (- @l_bottom l_originY))))]))))))
        (JR/invoke (JR/fget this :bounds) :jm_put_2 (str (JR/s (str (JR/s l_name) (JR/s "/"))) (JR/s l_animation)) (JR/invoke @l_rectangles :jm_toArray_1 (JR/anew "INT" 2 0)))))
(JR/signature 'GDTopDownMotion :jm_registerBounds_5 "Ljava/lang/String;IDD[[D" 'jm_registerBounds_5)

    
(defn jm_motion_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (not (JR/invoke (JR/fget this :motions) :jm_containsKey_1 l_layer))
            (do
            (JR/invoke (JR/fget this :motions) :jm_put_2 l_layer (GDTopDownMotion_Motion/jnew_0))))
        (JR/invoke (JR/fget this :motions) :jm_get_1 l_layer)))
(JR/signature 'GDTopDownMotion :jm_motion_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_motion_1)

    
(defn jm_movingAround_3 [this p_layer p_center p_tolerance]
  (let [ l_layer p_layer l_center p_center l_tolerance p_tolerance l_body (volatile! nil) l_delta (volatile! nil)](JR/method
        (if (not (GDTopDownMotion/jm_moving_1 this l_layer))
            (do
            (JR/jreturn false)))
        (vreset! l_body (GDTopDownMotion/jm_motion_1 this l_layer))
        (vreset! l_delta (- (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (JR/fget @l_body :vy)) (double (JR/fget @l_body :vx))))) l_center))
        (<= (abs (java.lang.Math/IEEEremainder (double @l_delta) (double 360.0))) l_tolerance))))
(JR/signature 'GDTopDownMotion :jm_movingAround_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_movingAround_3)

    
(defn jm_moving_1 [this p_layer]
  (let [ l_layer p_layer l_body (volatile! nil)]
        (vreset! l_body (JR/invoke (JR/fget this :motions) :jm_get_1 l_layer))
        (and (some? @l_body) (or (not (JR/eq (JR/fget @l_body :vx) 0)) (not (JR/eq (JR/fget @l_body :vy) 0))))))
(JR/signature 'GDTopDownMotion :jm_moving_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_moving_1)

    
(defn jm_remappedControls_7 [this p_layer p_state p_behavior p_up p_left p_down p_right]
  (let [ l_layer p_layer l_state p_state l_behavior p_behavior l_up p_up l_left p_left l_down p_down l_right p_right](JR/method
        (if (not (JR/invoke l_state :jm_enabled_2 l_layer l_behavior))
            (do
            (JR/jreturn)))
        (if (and (not (JR/invoke l_up :jm_isEmpty_0)) (JR/invoke l_state :jm_held_1 l_up))
            (do
            (GDTopDownMotion/jm_control_2 this l_layer "Up")))
        (if (and (not (JR/invoke l_left :jm_isEmpty_0)) (JR/invoke l_state :jm_held_1 l_left))
            (do
            (GDTopDownMotion/jm_control_2 this l_layer "Left")))
        (if (and (not (JR/invoke l_down :jm_isEmpty_0)) (JR/invoke l_state :jm_held_1 l_down))
            (do
            (GDTopDownMotion/jm_control_2 this l_layer "Down")))
        (if (and (not (JR/invoke l_right :jm_isEmpty_0)) (JR/invoke l_state :jm_held_1 l_right))
            (do
            (GDTopDownMotion/jm_control_2 this l_layer "Right"))))))
(JR/signature 'GDTopDownMotion :jm_remappedControls_7 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;" 'jm_remappedControls_7)

    
(defn jm_control_2 [this p_layer p_name]
  (let [ l_layer p_layer l_name p_name l_body (volatile! nil)]
        (vreset! l_body (GDTopDownMotion/jm_motion_1 this l_layer))
        (if (JR/invoke "Left" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/fset @l_body :controls (bit-or (JR/fget @l_body :controls) 1))))
        (if (JR/invoke "Right" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/fset @l_body :controls (bit-or (JR/fget @l_body :controls) 2))))
        (if (JR/invoke "Up" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/fset @l_body :controls (bit-or (JR/fget @l_body :controls) 4))))
        (if (JR/invoke "Down" :jm_equalsIgnoreCase_1 l_name)
            (do
            (JR/fset @l_body :controls (bit-or (JR/fget @l_body :controls) 8))))))
(JR/signature 'GDTopDownMotion :jm_control_2 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;" 'jm_control_2)

    
(defn jm_useNavigationCollision_1 [this p_layer]
  (let [ l_layer p_layer]
        (JR/fset (GDTopDownMotion/jm_motion_1 this l_layer) :navigationCollision true)))
(JR/signature 'GDTopDownMotion :jm_useNavigationCollision_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_useNavigationCollision_1)

    
(defn jm_separate_2 [this p_layer p_obstacle]
  (let [ l_layer p_layer l_obstacle p_obstacle l_body (volatile! nil)]
        (vreset! l_body (GDTopDownMotion/jm_motion_1 this l_layer))
        (if (not (JR/invoke (JR/fget @l_body :barriers) :jm_contains_1 l_obstacle))
            (do
            (JR/invoke (JR/fget @l_body :barriers) :jm_add_1 l_obstacle)))
        (GDTopDownMotion/jm_pushOut_3 this l_layer l_obstacle @l_body)))
(JR/signature 'GDTopDownMotion :jm_separate_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;" 'jm_separate_2)

    
(defn jm_pushOut_3 [this p_layer p_obstacle p_body]
  (let [ l_layer p_layer l_obstacle p_obstacle l_body p_body l_surfaces (volatile! nil) l_i (volatile! nil) l_key (volatile! nil) l_ (volatile! nil) l_rectangle (volatile! nil)](JR/method
        (vreset! l_surfaces (JR/fget l_obstacle :tileSurfaces))
        (if (not (JR/eq @l_surfaces (JR/sget 'GDGameLayer "NO_TILE_SURFACES")))
            (do
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/alen @l_surfaces)) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 4))))
                (GDTopDownMotion/jm_separateRectangle_6 this l_layer l_body (unchecked-int (unchecked-add (JR/invoke l_obstacle :jm_getXP_0) (JR/aget* @l_surfaces @l_i))) (unchecked-int (unchecked-add (JR/invoke l_obstacle :jm_getYP_0) (JR/aget* @l_surfaces (unchecked-int (unchecked-add @l_i 1))))) (unchecked-int (unchecked-add (JR/invoke l_obstacle :jm_getXP_0) (JR/aget* @l_surfaces (unchecked-int (unchecked-add @l_i 2))))) (unchecked-int (unchecked-add (JR/invoke l_obstacle :jm_getYP_0) (JR/aget* @l_surfaces (unchecked-int (unchecked-add @l_i 3))))))))
            (JR/jreturn)))
        (vreset! l_key (str (JR/s (str (JR/s (JR/fget (JR/fget l_obstacle :gdObject) :name)) (JR/s "/"))) (JR/s (JR/fget (JR/fget l_obstacle :gdObject) :animation))))
        (if (JR/invoke (JR/fget this :bounds) :jm_containsKey_1 @l_key)
            (do
            (let [jfe_N93095 (JR/invoke (JR/invoke (JR/fget this :bounds) :jm_get_1 @l_key) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N93095 :jm_hasNext_0) (vreset! l_rectangle (JR/invoke jfe_N93095 :jm_next_0))
                (GDTopDownMotion/jm_separateRectangle_6 this l_layer l_body (unchecked-int (unchecked-add (JR/invoke l_obstacle :jm_getXP_0) (JR/aget* @l_rectangle 0))) (unchecked-int (unchecked-add (JR/invoke l_obstacle :jm_getYP_0) (JR/aget* @l_rectangle 1))) (unchecked-int (unchecked-add (JR/invoke l_obstacle :jm_getXP_0) (JR/aget* @l_rectangle 2))) (unchecked-int (unchecked-add (JR/invoke l_obstacle :jm_getYP_0) (JR/aget* @l_rectangle 3)))))))
            (do
            (GDTopDownMotion/jm_separateRectangle_6 this l_layer l_body (JR/invoke l_obstacle :jm_getXP_0) (JR/invoke l_obstacle :jm_getYP_0) (JR/add (JR/invoke l_obstacle :jm_getXP_0) (JR/fget (JR/fget l_obstacle :gdObject) :width)) (JR/add (JR/invoke l_obstacle :jm_getYP_0) (JR/fget (JR/fget l_obstacle :gdObject) :height))))))))
(JR/signature 'GDTopDownMotion :jm_pushOut_3 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDTopDownMotion$Motion;" 'jm_pushOut_3)

    
(defn jm_separateRectangle_6 [this p_layer p_body p_minX p_minY p_maxX p_maxY]
  (let [ l_layer p_layer l_body p_body l_minX p_minX l_minY p_minY l_maxX p_maxX l_maxY p_maxY l_x (volatile! nil) l_y (volatile! nil) l_key (volatile! nil) l_shapes (volatile! nil) l_ (volatile! nil) l_shape (volatile! nil)]
        (vreset! l_x (JR/invoke l_layer :jm_getXP_0))
        (vreset! l_y (JR/invoke l_layer :jm_getYP_0))
        (vreset! l_key (str (JR/s (str (JR/s (JR/fget (JR/fget l_layer :gdObject) :name)) (JR/s "/"))) (JR/s (JR/fget (JR/fget l_layer :gdObject) :animation))))
        (vreset! l_shapes (JR/invoke (JR/fget this :bounds) :jm_get_1 @l_key))
        (if (some? @l_shapes)
            (do
            (let [jfe_N93917 @l_shapes jfi_N93917 (volatile! 0)]
                (JR/jfor false false (< @jfi_N93917 (JR/alen jfe_N93917)) (vswap! jfi_N93917 inc) (vreset! l_shape (JR/aget* jfe_N93917 @jfi_N93917))
                (GDTopDownMotion/jm_resolveOverlap_6 this l_layer l_body (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getXP_0) (JR/aget* @l_shape 2))) l_minX)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract l_maxX (JR/invoke l_layer :jm_getXP_0))) (JR/aget* @l_shape 0))) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getYP_0) (JR/aget* @l_shape 3))) l_minY)) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract l_maxY (JR/invoke l_layer :jm_getYP_0))) (JR/aget* @l_shape 1)))))))
            (do
            (GDTopDownMotion/jm_resolveOverlap_6 this l_layer l_body (- (JR/add @l_x (JR/fget (JR/fget l_layer :gdObject) :width)) l_minX) (unchecked-int (unchecked-subtract l_maxX @l_x)) (- (JR/add @l_y (JR/fget (JR/fget l_layer :gdObject) :height)) l_minY) (unchecked-int (unchecked-subtract l_maxY @l_y)))))))
(JR/signature 'GDTopDownMotion :jm_separateRectangle_6 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDTopDownMotion$Motion;IIII" 'jm_separateRectangle_6)

    
(defn jm_resolveOverlap_6 [this p_layer p_body p_left p_right p_top p_bottom]
  (let [ l_layer p_layer l_body p_body l_left p_left l_right p_right l_top p_top l_bottom p_bottom l_x (volatile! nil) l_y (volatile! nil)](JR/method
        (vreset! l_x (JR/invoke l_layer :jm_getXP_0))
        (vreset! l_y (JR/invoke l_layer :jm_getYP_0))
        (if (or (or (or (<= l_left 0) (<= l_right 0)) (<= l_top 0)) (<= l_bottom 0))
            (do
            (JR/jreturn)))
        (if (< (min l_left l_right) (min l_top l_bottom))
            (do
            (JR/invoke l_layer :jm_setPosition_3 (unchecked-int (unchecked-add @l_x (if (< l_left l_right) (unchecked-int (unchecked-negate (JR/c2i l_left))) l_right))) @l_y (JR/invoke l_layer :jm_getZP_0))
            (JR/fset l_body :vx 0)
            (JR/fset l_body :remainderX 0))
            (do
            (JR/invoke l_layer :jm_setPosition_3 @l_x (unchecked-int (unchecked-add @l_y (if (< l_top l_bottom) (unchecked-int (unchecked-negate (JR/c2i l_top))) l_bottom))) (JR/invoke l_layer :jm_getZP_0))
            (JR/fset l_body :vy 0)
            (JR/fset l_body :remainderY 0)))
        (JR/invoke l_layer :jm_updateGDObject_1 0))))
(JR/signature 'GDTopDownMotion :jm_resolveOverlap_6 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDTopDownMotion$Motion;IIII" 'jm_resolveOverlap_6)

    
(defn jm_ignoreDefaultControls_2 [this p_layer p_ignore]
  (let [ l_layer p_layer l_ignore p_ignore]
        (JR/fset (GDTopDownMotion/jm_motion_1 this l_layer) :defaultControls (if l_ignore 0 1))))
(JR/signature 'GDTopDownMotion :jm_ignoreDefaultControls_2 "Lorg/allbinary/game/layer/GDGameLayer;Z" 'jm_ignoreDefaultControls_2)

    
(defn jm_setting_3 [this p_layer p_speed p_initial]
  (let [ l_layer p_layer l_speed p_speed l_initial p_initial l_motion (volatile! nil) l_setting (volatile! nil)]
        (vreset! l_motion (GDTopDownMotion/jm_motion_1 this l_layer))
        (vreset! l_setting (if l_speed (JR/fget @l_motion :speedSetting) (JR/fget @l_motion :decelerationSetting)))
        (if (< @l_setting 0.0) l_initial @l_setting)))
(JR/signature 'GDTopDownMotion :jm_setting_3 "Lorg/allbinary/game/layer/GDGameLayer;ZD" 'jm_setting_3)

    
(defn jm_configure_3 [this p_layer p_speed p_value]
  (let [ l_layer p_layer l_speed p_speed l_value p_value]
        (if l_speed
            (do
            (JR/fset (GDTopDownMotion/jm_motion_1 this l_layer) :speedSetting (max 0 l_value)))
            (do
            (JR/fset (GDTopDownMotion/jm_motion_1 this l_layer) :decelerationSetting (max 0 l_value))))))
(JR/signature 'GDTopDownMotion :jm_configure_3 "Lorg/allbinary/game/layer/GDGameLayer;ZD" 'jm_configure_3)

    
(defn jm_step_12 [this p_layer p_state p_elapsed p_initialControls p_diagonals p_defaultSpeed p_acceleration p_defaultDeceleration p_rotate p_turnRate p_offset p_movementOffset]
  (let [ l_layer p_layer l_state p_state l_elapsed p_elapsed l_initialControls p_initialControls l_diagonals p_diagonals l_defaultSpeed p_defaultSpeed l_acceleration p_acceleration l_defaultDeceleration p_defaultDeceleration l_rotate p_rotate l_turnRate p_turnRate l_offset p_offset l_movementOffset p_movementOffset l_body (volatile! nil) l_speed (volatile! nil) l_defaults (volatile! nil) l_deceleration (volatile! nil) l_dt (volatile! nil) l_keys (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_grid (volatile! nil) l_brakeX (volatile! nil) l_brakeY (volatile! nil) l_active (volatile! nil) l_heading (volatile! nil) l_goalX (volatile! nil) l_goalY (volatile! nil) l_difference (volatile! nil) l_limit (volatile! nil) l_projected (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_diff (volatile! nil) l_change (volatile! nil) l_nextX (volatile! nil) l_nextY (volatile! nil) l_ (volatile! nil) l_barrier (volatile! nil)](JR/method
        (vreset! l_body (GDTopDownMotion/jm_motion_1 this l_layer))
        (vreset! l_speed (if (< (JR/fget @l_body :speedSetting) 0) l_defaultSpeed (JR/fget @l_body :speedSetting)))
        (vreset! l_defaults (if (< (JR/fget @l_body :defaultControls) 0) l_initialControls (JR/eq (JR/fget @l_body :defaultControls) 1)))
        (vreset! l_deceleration (if (< (JR/fget @l_body :decelerationSetting) 0) l_defaultDeceleration (JR/fget @l_body :decelerationSetting)))
        (vreset! l_dt (* (max 0 l_elapsed) 0.001))
        (vreset! l_keys (JR/fget @l_body :controls))
        (JR/fset @l_body :controls 0)
        (vreset! l_x (unchecked-int (unchecked-subtract (if (or (not (== (bit-and @l_keys 2) 0)) (and @l_defaults (JR/invoke l_state :jm_held_1 "Right"))) 1 0) (if (or (not (== (bit-and @l_keys 1) 0)) (and @l_defaults (JR/invoke l_state :jm_held_1 "Left"))) 1 0))))
        (vreset! l_y (if (and (not l_diagonals) (not (== @l_x 0))) 0 (unchecked-int (unchecked-subtract (if (or (not (== (bit-and @l_keys 8) 0)) (and @l_defaults (JR/invoke l_state :jm_held_1 "Down"))) 1 0) (if (or (not (== (bit-and @l_keys 4) 0)) (and @l_defaults (JR/invoke l_state :jm_held_1 "Up"))) 1 0)))))
        (vreset! l_grid (and (> (JR/fget @l_body :cellSize) 0) (== l_movementOffset 0.0)))
        (vreset! l_brakeX (and (and @l_grid (== @l_x 0)) (> (abs (JR/fget @l_body :vx)) 0.00001)))
        (vreset! l_brakeY (and (and @l_grid (== @l_y 0)) (> (abs (JR/fget @l_body :vy)) 0.00001)))
        (if (and @l_brakeX (not (JR/fget @l_body :brakingX)))
            (do
            (JR/fset @l_body :targetX (GDTopDownMotion/jm_stoppingCell_5 (JR/invoke l_layer :jm_getXP_0) (JR/fget @l_body :vx) @l_deceleration (JR/fget @l_body :cellSize) (JR/fget @l_body :offsetX)))))
        (if (and @l_brakeY (not (JR/fget @l_body :brakingY)))
            (do
            (JR/fset @l_body :targetY (GDTopDownMotion/jm_stoppingCell_5 (JR/invoke l_layer :jm_getYP_0) (JR/fget @l_body :vy) @l_deceleration (JR/fget @l_body :cellSize) (JR/fget @l_body :offsetY)))))
        (JR/fset @l_body :brakingX @l_brakeX)
        (JR/fset @l_body :brakingY @l_brakeY)
        (vreset! l_active (or (not (== @l_x 0)) (not (== @l_y 0))))
        (vreset! l_heading (JR/add (java.lang.Math/atan2 (double @l_y) (double @l_x)) (java.lang.Math/toRadians (double l_movementOffset))))
        (vreset! l_goalX (if @l_active (* @l_speed (java.lang.Math/cos (double @l_heading))) 0))
        (vreset! l_goalY (if @l_active (* @l_speed (java.lang.Math/sin (double @l_heading))) 0))
        (vreset! l_difference (java.lang.Math/hypot (double (- @l_goalX (JR/fget @l_body :vx))) (double (- @l_goalY (JR/fget @l_body :vy)))))
        (vreset! l_limit (* @l_dt (if @l_active l_acceleration @l_deceleration)))
        (if (<= @l_difference @l_limit)
            (do
            (JR/fset @l_body :vx @l_goalX)
            (JR/fset @l_body :vy @l_goalY))
            (do
            (JR/fset @l_body :vx (JR/add (JR/fget @l_body :vx) (/ (double (* (- @l_goalX (JR/fget @l_body :vx)) @l_limit)) @l_difference)))
            (JR/fset @l_body :vy (JR/add (JR/fget @l_body :vy) (/ (double (* (- @l_goalY (JR/fget @l_body :vy)) @l_limit)) @l_difference)))))
        (if @l_brakeX
            (do
            (JR/fset @l_body :vx (GDTopDownMotion/jm_arrivalVelocity_4 (- (JR/fget @l_body :targetX) (JR/invoke l_layer :jm_getXP_0)) @l_speed @l_deceleration @l_dt))
            (if (not l_diagonals)
                (do
                (JR/fset @l_body :vy 0)))))
        (if @l_brakeY
            (do
            (JR/fset @l_body :vy (GDTopDownMotion/jm_arrivalVelocity_4 (- (JR/fget @l_body :targetY) (JR/invoke l_layer :jm_getYP_0)) @l_speed @l_deceleration @l_dt))
            (if (not l_diagonals)
                (do
                (JR/fset @l_body :vx 0)))))
        (if (not (GDTopDownMotion/jm_moving_1 this l_layer))
            (do
            (JR/invoke (JR/fget @l_body :barriers) :jm_clear_0)
            (JR/jreturn)))
        (JR/fset @l_body :movementAngle (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (JR/fget @l_body :vy)) (double (JR/fget @l_body :vx))))))
        (if (JR/fget @l_body :pixelIsometric)
            (do
            (vreset! l_projected (* (java.lang.Math/sqrt (double 0.5)) @l_dt))
            (JR/fset @l_body :remainderX (JR/add (JR/fget @l_body :remainderX) (* (- (JR/fget @l_body :vx) (JR/fget @l_body :vy)) @l_projected)))
            (JR/fset @l_body :remainderY (JR/add (JR/fget @l_body :remainderY) (* (* (JR/add (JR/fget @l_body :vx) (JR/fget @l_body :vy)) @l_projected) 0.5))))
            (do
            (JR/fset @l_body :remainderX (JR/add (JR/fget @l_body :remainderX) (* (JR/fget @l_body :vx) @l_dt)))
            (JR/fset @l_body :remainderY (JR/add (JR/fget @l_body :remainderY) (* (JR/fget @l_body :vy) @l_dt)))))
        (vreset! l_dx (JR/i32 (JR/fget @l_body :remainderX)))
        (vreset! l_dy (JR/i32 (JR/fget @l_body :remainderY)))
        (JR/fset @l_body :remainderX (- (JR/fget @l_body :remainderX) @l_dx))
        (JR/fset @l_body :remainderY (- (JR/fget @l_body :remainderY) @l_dy))
        (if l_rotate
            (do
            (vreset! l_diff (java.lang.Math/IEEEremainder (double (- (JR/add (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double (JR/fget @l_body :vy)) (double (JR/fget @l_body :vx))))) l_offset) (double (JR/c2i (JR/invoke (JR/fget l_layer :gdObject) :jm_Angle_0))))) (double 360)))
            (JR/fset @l_body :remainderAngle (JR/add (JR/fget @l_body :remainderAngle) (max (* (- l_turnRate) @l_dt) (min @l_diff (* l_turnRate @l_dt)))))
            (vreset! l_change (JR/i32 (JR/fget @l_body :remainderAngle)))
            (JR/fset @l_body :remainderAngle (- (JR/fget @l_body :remainderAngle) @l_change))
            (if (not (== @l_change 0))
                (do
                (JR/invoke (JR/fget l_layer :gdObject) :jm_setAngle_2 (JR/i16 (unchecked-int (unchecked-add (JR/invoke (JR/fget l_layer :gdObject) :jm_Angle_0) @l_change))) l_layer)))))
        (if (and @l_brakeX (JR/eq (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getXP_0) @l_dx)) (JR/fget @l_body :targetX)))
            (do
            (JR/fset @l_body :vx 0)
            (JR/fset @l_body :remainderX 0)))
        (if (and @l_brakeY (JR/eq (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getYP_0) @l_dy)) (JR/fget @l_body :targetY)))
            (do
            (JR/fset @l_body :vy 0)
            (JR/fset @l_body :remainderY 0)))
        (vreset! l_nextX (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getXP_0) @l_dx)))
        (vreset! l_nextY (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getYP_0) @l_dy)))
        (if (and (JR/fget @l_body :navigationCollision) (not (JR/invoke (JR/fget l_state :navigation) :jm_traversable_2 @l_nextX @l_nextY)))
            (do
            (if (JR/invoke (JR/fget l_state :navigation) :jm_traversable_2 @l_nextX (JR/invoke l_layer :jm_getYP_0))
                (do
                (vreset! l_nextY (JR/invoke l_layer :jm_getYP_0)))
                (if (JR/invoke (JR/fget l_state :navigation) :jm_traversable_2 (JR/invoke l_layer :jm_getXP_0) @l_nextY)
                (do
                (vreset! l_nextX (JR/invoke l_layer :jm_getXP_0)))
                (do
                (vreset! l_nextX (JR/invoke l_layer :jm_getXP_0))
                (vreset! l_nextY (JR/invoke l_layer :jm_getYP_0)))))))
        (JR/fset @l_body :navigationCollision false)
        (JR/invoke l_layer :jm_setPosition_3 @l_nextX @l_nextY (JR/invoke l_layer :jm_getZP_0))
        (JR/invoke l_layer :jm_updateGDObject_1 l_elapsed)
        (let [jfe_N100591 (JR/invoke (JR/fget @l_body :barriers) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N100591 :jm_hasNext_0) (vreset! l_barrier (JR/invoke jfe_N100591 :jm_next_0))
            (if (not (JR/invoke @l_barrier :jm_isDestroyed_0))
                (do
                (GDTopDownMotion/jm_pushOut_3 this l_layer @l_barrier @l_body)))))
        (JR/invoke (JR/fget @l_body :barriers) :jm_clear_0))))
(JR/signature 'GDTopDownMotion :jm_step_12 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;JZZDDDZDDD" 'jm_step_12)


(ns GDTopDownMotion_Motion)

(JR/register 'GDTopDownMotion_Motion nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :vx 0.0)
  (JR/fdefault this :vy 0.0)
  (JR/fdefault this :remainderX 0.0)
  (JR/fdefault this :remainderY 0.0)
  (JR/fdefault this :remainderAngle 0.0)
  (JR/fdefault this :movementAngle 0.0)
  (JR/fdefault this :speedSetting 0.0)
  (JR/fdefault this :decelerationSetting 0.0)
  (JR/fdefault this :defaultControls 0)
  (JR/fdefault this :controls 0)
  (JR/fdefault this :cellSize 0)
  (JR/fdefault this :offsetX 0)
  (JR/fdefault this :offsetY 0)
  (JR/fdefault this :brakingX false)
  (JR/fdefault this :brakingY false)
  (JR/fdefault this :pixelIsometric false)
  (JR/fdefault this :navigationCollision false)
  (JR/fdefault this :targetX 0)
  (JR/fdefault this :targetY 0)
  (JR/fdefault this :barriers nil)
        (JR/fset this :speedSetting (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 1))))))
        (JR/fset this :decelerationSetting (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i 1))))))
        (JR/fset this :defaultControls (unchecked-int (unchecked-negate (JR/c2i 1))))
        (JR/fset this :barriers (JR/jvm-new java.util.ArrayList))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDTopDownMotion_Motion)] (jinit_0 o) o))



