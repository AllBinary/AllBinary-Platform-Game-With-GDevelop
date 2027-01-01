;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Clockwise phase follows the four edge durations, with a movable origin. 
(ns GDRectanglePath)

(JR/register 'GDRectanglePath nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDRectanglePath/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :left 0.0)
  (JR/fdefault this :right 0.0)
  (JR/fdefault this :top 0.0)
  (JR/fdefault this :bottom 0.0)
  (JR/fdefault this :horizontal 0.0)
  (JR/fdefault this :vertical 0.0)
  (JR/fdefault this :progress 0.0)
  (JR/fdefault this :easing nil)
  (JR/fdefault this :previousX 0)
  (JR/fdefault this :previousY 0)
  (JR/fdefault this :clockwise false)
    (JR/fset this :easing "")
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDRectanglePath)] (jinit_0 o) o))

    
(defn jinit_8 [this p_layer p_width p_height p_horizontal p_vertical p_clockwise p_corner p_easing]
  (let [ l_layer p_layer l_width p_width l_height p_height l_horizontal p_horizontal l_vertical p_vertical l_clockwise p_clockwise l_corner p_corner l_easing p_easing]
    nil (jinitfields this)
        (JR/fset this :previousX (JR/invoke l_layer :jm_getXP_0))
        (JR/fset this :previousY (JR/invoke l_layer :jm_getYP_0))
        (JR/fset this :left (- (JR/fget this :previousX) (if (JR/invoke l_corner :jm_contains_1 "right") l_width 0)))
        (JR/fset this :top (- (JR/fget this :previousY) (if (JR/invoke l_corner :jm_startsWith_1 "Bottom") l_height 0)))
        (JR/fset this :right (JR/add (JR/fget this :left) l_width))
        (JR/fset this :bottom (JR/add (JR/fget this :top) l_height))
        (JR/fset this :horizontal (max 0.001 l_horizontal))
        (JR/fset this :vertical (max 0.001 l_vertical))
        (JR/fset this :clockwise l_clockwise)
        (JR/fset this :easing l_easing)
        (GDRectanglePath/jm_corner_1 this l_corner))
  this)

(defn jnew_8 [p_layer p_width p_height p_horizontal p_vertical p_clockwise p_corner p_easing ]
  (let [o (JR/alloc 'GDRectanglePath)] (jinit_8 o p_layer p_width p_height p_horizontal p_vertical p_clockwise p_corner p_easing) o))

    
(defn jm_duration_0 [this]
  (let []
        (* 2.0 (JR/add (JR/fget this :horizontal) (JR/fget this :vertical)))))

    
(defn jm_nearestCorner_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_rightSide (volatile! nil) l_bottomSide (volatile! nil)]
        (vreset! l_rightSide (< (abs (- (JR/fget this :right) l_x)) (abs (- (JR/fget this :left) l_x))))
        (vreset! l_bottomSide (< (abs (- (JR/fget this :bottom) l_y)) (abs (- (JR/fget this :top) l_y))))
        (if @l_bottomSide
            (do
            (GDRectanglePath/jm_corner_1 this (if @l_rightSide "Bottom-right corner" "Bottom-left corner")))
            (do
            (GDRectanglePath/jm_corner_1 this (if @l_rightSide "Top-right corner" "Top-left corner"))))))
(JR/signature 'GDRectanglePath :jm_nearestCorner_2 "DD" 'jm_nearestCorner_2)

    
(defn jm_corner_1 [this p_corner]
  (let [ l_corner p_corner]
        (let [jswitch l_corner]
            (cond
            (or (JR/case-eq jswitch "Top-right corner")) (do
                (JR/fset this :progress (/ (double (JR/fget this :horizontal)) (GDRectanglePath/jm_duration_0 this)))
                nil)
            (or (JR/case-eq jswitch "Bottom-right corner")) (do
                (JR/fset this :progress 0.5)
                nil)
            (or (JR/case-eq jswitch "Bottom-left corner")) (do
                (JR/fset this :progress (JR/add 0.5 (/ (double (JR/fget this :horizontal)) (GDRectanglePath/jm_duration_0 this))))
                nil)
            :else (do
                (JR/fset this :progress 0.0))))))
(JR/signature 'GDRectanglePath :jm_corner_1 "Ljava/lang/String;" 'jm_corner_1)

    
(defn jm_edge_0 [this]
  (let [ l_t (volatile! nil)](JR/method
        (vreset! l_t (* (JR/fget this :progress) (GDRectanglePath/jm_duration_0 this)))
        (if (< @l_t (JR/fget this :horizontal))
            (do
            (JR/jreturn 0)))
        (if (< @l_t (JR/add (JR/fget this :horizontal) (JR/fget this :vertical)))
            (do
            (JR/jreturn 1)))
        (if (< @l_t (JR/add (* 2.0 (JR/fget this :horizontal)) (JR/fget this :vertical)))
            (do
            (JR/jreturn 2)))
        3)))

    
(defn jm_matches_1 [this p_condition]
  (let [ l_condition p_condition l_edge (volatile! nil) l_moving (volatile! nil)](JR/method
        (vreset! l_edge (GDRectanglePath/jm_edge_0 this))
        (vreset! l_moving (rem (unchecked-int (unchecked-add @l_edge (if (JR/fget this :clockwise) 0 2))) 4))
        (let [jswitch l_condition]
            (cond
            (or (JR/case-eq jswitch "IsMovingClockwise")) (do
                (JR/jreturn (JR/fget this :clockwise)))
            (or (JR/case-eq jswitch "IsMovingRight")) (do
                (JR/jreturn (== @l_moving 0)))
            (or (JR/case-eq jswitch "IsMovingDown")) (do
                (JR/jreturn (== @l_moving 1)))
            (or (JR/case-eq jswitch "IsMovingLeft")) (do
                (JR/jreturn (== @l_moving 2)))
            (or (JR/case-eq jswitch "IsMovingUp")) (do
                (JR/jreturn (== @l_moving 3)))
            (or (JR/case-eq jswitch "IsOnTop")) (do
                (JR/jreturn (== @l_edge 0)))
            (or (JR/case-eq jswitch "IsOnRight")) (do
                (JR/jreturn (== @l_edge 1)))
            (or (JR/case-eq jswitch "IsOnBottom")) (do
                (JR/jreturn (== @l_edge 2)))
            (or (JR/case-eq jswitch "IsOnLeft")) (do
                (JR/jreturn (== @l_edge 3)))
            :else (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException l_condition))))))))
(JR/signature 'GDRectanglePath :jm_matches_1 "Ljava/lang/String;" 'jm_matches_1)

    
(defn jm_value_1 [this p_property]
  (let [ l_property p_property](JR/method
        (let [jswitch l_property]
            (cond
            (or (JR/case-eq jswitch "HorizontalEdgeDuration")) (do
                (JR/jreturn (JR/fget this :horizontal)))
            (or (JR/case-eq jswitch "VerticalEdgeDuration")) (do
                (JR/jreturn (JR/fget this :vertical)))
            (or (JR/case-eq jswitch "Left")) (do
                (JR/jreturn (JR/fget this :left)))
            (or (JR/case-eq jswitch "Right")) (do
                (JR/jreturn (JR/fget this :right)))
            (or (JR/case-eq jswitch "Top")) (do
                (JR/jreturn (JR/fget this :top)))
            (or (JR/case-eq jswitch "Bottom")) (do
                (JR/jreturn (JR/fget this :bottom)))
            (or (JR/case-eq jswitch "Width")) (do
                (JR/jreturn (- (JR/fget this :right) (JR/fget this :left))))
            (or (JR/case-eq jswitch "Height")) (do
                (JR/jreturn (- (JR/fget this :bottom) (JR/fget this :top))))
            (or (JR/case-eq jswitch "LoopDuration")) (do
                (JR/jreturn (GDRectanglePath/jm_duration_0 this)))
            (or (JR/case-eq jswitch "CurrentTime")) (do
                (JR/jreturn (* (JR/fget this :progress) (GDRectanglePath/jm_duration_0 this))))
            :else (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException l_property))))))))
(JR/signature 'GDRectanglePath :jm_value_1 "Ljava/lang/String;" 'jm_value_1)

    
(defn jm_toggle_0 [this]
  (let []
        (JR/fset this :clockwise (not (JR/fget this :clockwise)))))

    
(defn jm_set_2 [this p_property p_value]
  (let [ l_property p_property l_value p_value]
        (let [jswitch l_property]
            (cond
            (or (JR/case-eq jswitch "SetLeft")) (do
                (JR/fset this :left l_value)
                nil)
            (or (JR/case-eq jswitch "SetRight")) (do
                (JR/fset this :right l_value)
                nil)
            (or (JR/case-eq jswitch "SetTop")) (do
                (JR/fset this :top l_value)
                nil)
            (or (JR/case-eq jswitch "SetBottom")) (do
                (JR/fset this :bottom l_value)
                nil)
            (or (JR/case-eq jswitch "SetHorizontalEdgeDuration")) (do
                (JR/fset this :horizontal (max 0.001 l_value))
                nil)
            (or (JR/case-eq jswitch "SetVerticalEdgeDuration")) (do
                (JR/fset this :vertical (max 0.001 l_value))
                nil)
            :else (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException l_property)))))))
(JR/signature 'GDRectanglePath :jm_set_2 "Ljava/lang/String;D" 'jm_set_2)

    
(defn jm_ease_1 [this p_t]
  (let [ l_t p_t l_s (volatile! nil) l_x (volatile! nil)](JR/method
        (if (JR/sequals "easeInOutSine" (JR/fget this :easing))
            (do
            (JR/jreturn (* (- 1.0 (java.lang.Math/cos (double (* java.lang.Math/PI l_t)))) 0.5))))
        (if (JR/sequals "easeInOutBack" (JR/fget this :easing))
            (do
            (vreset! l_s (* 1.70158 1.525))
            (vreset! l_x (if (< l_t 0.5) (* 2.0 l_t) (- (* 2.0 l_t) 2.0)))
            (JR/jreturn (if (< l_t 0.5) (/ (double (* (* @l_x @l_x) (- (* (JR/add @l_s 1.0) @l_x) @l_s))) 2.0) (/ (double (JR/add (* (* @l_x @l_x) (JR/add (* (JR/add @l_s 1.0) @l_x) @l_s)) 2.0)) 2.0)))))
        (if (JR/sequals "easeInOutQuad" (JR/fget this :easing))
            (do
            (JR/jreturn (if (< l_t 0.5) (* (* 2.0 l_t) l_t) (- 1.0 (* (* 2.0 (- 1.0 l_t)) (- 1.0 l_t)))))))
        l_t)))
(JR/signature 'GDRectanglePath :jm_ease_1 "D" 'jm_ease_1)

    
(defn jm_step_2 [this p_layer p_millis]
  (let [ l_layer p_layer l_millis p_millis l_dx (volatile! nil) l_dy (volatile! nil) l_time (volatile! nil) l_edge (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_width (volatile! nil) l_height (volatile! nil)](JR/method
        (if (JR/eq this (GDRectanglePath/jstatic_EMPTY))
            (do
            (JR/jreturn)))
        (vreset! l_dx (unchecked-int (unchecked-subtract (JR/invoke l_layer :jm_getXP_0) (JR/fget this :previousX))))
        (vreset! l_dy (unchecked-int (unchecked-subtract (JR/invoke l_layer :jm_getYP_0) (JR/fget this :previousY))))
        (JR/fset this :left (JR/add (JR/fget this :left) (double (JR/c2i @l_dx))))
        (JR/fset this :right (JR/add (JR/fget this :right) (double (JR/c2i @l_dx))))
        (JR/fset this :top (JR/add (JR/fget this :top) (double (JR/c2i @l_dy))))
        (JR/fset this :bottom (JR/add (JR/fget this :bottom) (double (JR/c2i @l_dy))))
        (vreset! l_time (* (GDRectanglePath/jm_duration_0 this) (JR/fget this :progress)))
        (vreset! l_edge (GDRectanglePath/jm_edge_0 this))
        (vreset! l_x (JR/fget this :left))
        (vreset! l_y (JR/fget this :top))
        (vreset! l_width (- (JR/fget this :right) (JR/fget this :left)))
        (vreset! l_height (- (JR/fget this :bottom) (JR/fget this :top)))
        (let [jswitch @l_edge]
            (cond
            (or (JR/case-eq jswitch 0)) (do
                (vreset! l_x (JR/add @l_x (* @l_width (GDRectanglePath/jm_ease_1 this (/ (double @l_time) (JR/fget this :horizontal))))))
                nil)
            (or (JR/case-eq jswitch 1)) (do
                (vreset! l_x (JR/fget this :right))
                (vreset! l_y (JR/add @l_y (* @l_height (GDRectanglePath/jm_ease_1 this (/ (double (- @l_time (JR/fget this :horizontal))) (JR/fget this :vertical))))))
                nil)
            (or (JR/case-eq jswitch 2)) (do
                (vreset! l_y (JR/fget this :bottom))
                (vreset! l_x (- (JR/fget this :right) (* @l_width (GDRectanglePath/jm_ease_1 this (/ (double (- (- @l_time (JR/fget this :horizontal)) (JR/fget this :vertical))) (JR/fget this :horizontal))))))
                nil)
            (or (JR/case-eq jswitch 3)) (do
                (vreset! l_y (- (JR/fget this :bottom) (* @l_height (GDRectanglePath/jm_ease_1 this (/ (double (- (- @l_time (* 2.0 (JR/fget this :horizontal))) (JR/fget this :vertical))) (JR/fget this :vertical))))))
                nil)
            :else (do
                (JR/jthrow (JR/jvm-new java.lang.IllegalStateException)))))
        (JR/fset this :previousX (JR/i32 (java.lang.Math/round (double @l_x))))
        (JR/fset this :previousY (JR/i32 (java.lang.Math/round (double @l_y))))
        (JR/invoke (JR/fget l_layer :gdObject) :jm_setX_1 (JR/fget this :previousX))
        (JR/invoke (JR/fget l_layer :gdObject) :jm_setY_1 (JR/fget this :previousY))
        (JR/invoke l_layer :jm_updatePosition_0)
        (JR/fset this :progress (JR/add (JR/fget this :progress) (/ (double (double (JR/c2i (unchecked-multiply (if (JR/fget this :clockwise) 1 (unchecked-int (unchecked-negate (JR/c2i 1)))) l_millis)))) (* 1000.0 (GDRectanglePath/jm_duration_0 this)))))
        (JR/fset this :progress (- (JR/fget this :progress) (java.lang.Math/floor (double (JR/fget this :progress))))))))
(JR/signature 'GDRectanglePath :jm_step_2 "Lorg/allbinary/game/layer/GDGameLayer;J" 'jm_step_2)



