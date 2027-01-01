# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Math :as Math)

# Clockwise phase follows the four edge durations, with a movable origin. 
# Java class GDRectanglePath
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jnew_8 nil)
(var jm_duration nil)
(var jm_nearestCorner nil)
(var jm_corner nil)
(var jm_edge nil)
(var jm_matches nil)
(var jm_value nil)
(var jm_toggle nil)
(var jm_set nil)
(var jm_ease nil)
(var jm_step nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRectanglePath" :jname "org.allbinary.game.layer.GDRectanglePath" :f_left 0.0 :f_right 0.0 :f_top 0.0 :f_bottom 0.0 :f_horizontal 0.0 :f_vertical 0.0 :f_progress 0.0 :f_easing nil :f_previousX 0 :f_previousY 0 :f_clockwise false} jproto))
    
    
    
    
    
    
    
    (put this :f_easing "")
    
    
    
    this))
    
(set jnew_8 (fn jnew_8 [_layer _width _height _horizontal _vertical _clockwise _corner _easing]
    (var this (JR/constructorTable @{:jclass "GDRectanglePath" :jname "org.allbinary.game.layer.GDRectanglePath" :f_left 0.0 :f_right 0.0 :f_top 0.0 :f_bottom 0.0 :f_horizontal 0.0 :f_vertical 0.0 :f_progress 0.0 :f_easing nil :f_previousX 0 :f_previousY 0 :f_clockwise false} jproto))
    
    
    
    
    
    
    
    (put this :f_easing "")
    
    
    
        (set (this :f_previousX) (JR/invoke _layer :jm_getXP))
        (set (this :f_previousY) (JR/invoke _layer :jm_getYP))
        (set (this :f_left) (- (this :f_previousX) (if (JR/contains _corner "right") _width 0)))
        (set (this :f_top) (- (this :f_previousY) (if (JR/startsWith _corner "Bottom") _height 0)))
        (set (this :f_right) (+ (this :f_left) _width))
        (set (this :f_bottom) (+ (this :f_top) _height))
        (set (this :f_horizontal) (max 0.001 _horizontal))
        (set (this :f_vertical) (max 0.001 _vertical))
        (set (this :f_clockwise) _clockwise)
        (set (this :f_easing) _easing)
        (JR/invoke this :jm_corner _corner)
    this))
    
(set jm_duration (fn jm_duration [this]
        (* 2 (+ (this :f_horizontal) (this :f_vertical)))))
    
(set jm_nearestCorner (fn jm_nearestCorner [this _x _y]
        (var _rightSide (< (math/abs (- (this :f_right) _x)) (math/abs (- (this :f_left) _x))))
        (var _bottomSide (< (math/abs (- (this :f_bottom) _y)) (math/abs (- (this :f_top) _y))))
        (if _bottomSide
            (do
            (JR/invoke this :jm_corner (if _rightSide "Bottom-right corner" "Bottom-left corner")))
            (do
            (JR/invoke this :jm_corner (if _rightSide "Top-right corner" "Top-left corner"))))))
    
(set jm_corner (fn jm_corner [this _corner]
        (do (def jswitch _corner)
            (cond
                (or (= jswitch "Top-right corner")) (do
                (set (this :f_progress) (/ (this :f_horizontal) (JR/invoke this :jm_duration)))
                nil)
                (or (= jswitch "Bottom-right corner")) (do
                (set (this :f_progress) 0.5)
                nil)
                (or (= jswitch "Bottom-left corner")) (do
                (set (this :f_progress) (+ 0.5 (/ (this :f_horizontal) (JR/invoke this :jm_duration))))
                nil)
                (do
                (set (this :f_progress) 0))))))
    
(set jm_edge (fn jm_edge [this]
        (var _t (* (this :f_progress) (JR/invoke this :jm_duration)))
        (if (< _t (this :f_horizontal))
            (do
            (break 0)))
        (if (< _t (+ (this :f_horizontal) (this :f_vertical)))
            (do
            (break 1)))
        (if (< _t (+ (* 2 (this :f_horizontal)) (this :f_vertical)))
            (do
            (break 2)))
        (break 3)))
    
(set jm_matches (fn jm_matches [this _condition]
    (label jreturn
        (var _edge (JR/invoke this :jm_edge))
        (var _moving (% (JR/i32 (+ _edge (if (this :f_clockwise) 0 2))) 4))
        (do (def jswitch _condition)
            (cond
                (or (= jswitch "IsMovingClockwise")) (do
                (return jreturn (this :f_clockwise)))
                (or (= jswitch "IsMovingRight")) (do
                (return jreturn (= _moving 0)))
                (or (= jswitch "IsMovingDown")) (do
                (return jreturn (= _moving 1)))
                (or (= jswitch "IsMovingLeft")) (do
                (return jreturn (= _moving 2)))
                (or (= jswitch "IsMovingUp")) (do
                (return jreturn (= _moving 3)))
                (or (= jswitch "IsOnTop")) (do
                (return jreturn (= _edge 0)))
                (or (= jswitch "IsOnRight")) (do
                (return jreturn (= _edge 1)))
                (or (= jswitch "IsOnBottom")) (do
                (return jreturn (= _edge 2)))
                (or (= jswitch "IsOnLeft")) (do
                (return jreturn (= _edge 3)))
                (do
                (error (JR/newException "IllegalArgumentException" _condition))))))))
    
(set jm_value (fn jm_value [this _property]
    (label jreturn
        (do (def jswitch _property)
            (cond
                (or (= jswitch "HorizontalEdgeDuration")) (do
                (return jreturn (this :f_horizontal)))
                (or (= jswitch "VerticalEdgeDuration")) (do
                (return jreturn (this :f_vertical)))
                (or (= jswitch "Left")) (do
                (return jreturn (this :f_left)))
                (or (= jswitch "Right")) (do
                (return jreturn (this :f_right)))
                (or (= jswitch "Top")) (do
                (return jreturn (this :f_top)))
                (or (= jswitch "Bottom")) (do
                (return jreturn (this :f_bottom)))
                (or (= jswitch "Width")) (do
                (return jreturn (- (this :f_right) (this :f_left))))
                (or (= jswitch "Height")) (do
                (return jreturn (- (this :f_bottom) (this :f_top))))
                (or (= jswitch "LoopDuration")) (do
                (return jreturn (JR/invoke this :jm_duration)))
                (or (= jswitch "CurrentTime")) (do
                (return jreturn (* (this :f_progress) (JR/invoke this :jm_duration))))
                (do
                (error (JR/newException "IllegalArgumentException" _property))))))))
    
(set jm_toggle (fn jm_toggle [this]
        (set (this :f_clockwise) (not (this :f_clockwise)))))
    
(set jm_set (fn jm_set [this _property _value]
        (do (def jswitch _property)
            (cond
                (or (= jswitch "SetLeft")) (do
                (set (this :f_left) _value)
                nil)
                (or (= jswitch "SetRight")) (do
                (set (this :f_right) _value)
                nil)
                (or (= jswitch "SetTop")) (do
                (set (this :f_top) _value)
                nil)
                (or (= jswitch "SetBottom")) (do
                (set (this :f_bottom) _value)
                nil)
                (or (= jswitch "SetHorizontalEdgeDuration")) (do
                (set (this :f_horizontal) (max 0.001 _value))
                nil)
                (or (= jswitch "SetVerticalEdgeDuration")) (do
                (set (this :f_vertical) (max 0.001 _value))
                nil)
                (do
                (error (JR/newException "IllegalArgumentException" _property)))))))
    
(set jm_ease (fn jm_ease [this _t]
        (if (= "easeInOutSine" (this :f_easing))
            (do
            (break (* (- 1 (math/cos (* (Math/jstatic_PI) _t))) 0.5))))
        (if (= "easeInOutBack" (this :f_easing))
            (do
            (var _s (* 1.70158 1.525))
            (var _x (if (< _t 0.5) (* 2 _t) (- (* 2 _t) 2)))
            (break (if (< _t 0.5) (/ (* (* _x _x) (- (* (+ _s 1) _x) _s)) 2) (/ (+ (* (* _x _x) (+ (* (+ _s 1) _x) _s)) 2) 2)))))
        (if (= "easeInOutQuad" (this :f_easing))
            (do
            (break (if (< _t 0.5) (* (* 2 _t) _t) (- 1 (* (* 2 (- 1 _t)) (- 1 _t)))))))
        (break _t)))
    
(set jm_step (fn jm_step [this _layer _millis]
    (label jreturn
        (if (= this (jstatic_EMPTY))
            (do
            (return jreturn)))
        (var _dx (JR/i32 (- (JR/invoke _layer :jm_getXP) (this :f_previousX))))
        (var _dy (JR/i32 (- (JR/invoke _layer :jm_getYP) (this :f_previousY))))
        (set (this :f_left) (+ (this :f_left) _dx))
        (set (this :f_right) (+ (this :f_right) _dx))
        (set (this :f_top) (+ (this :f_top) _dy))
        (set (this :f_bottom) (+ (this :f_bottom) _dy))
        (var _time (* (JR/invoke this :jm_duration) (this :f_progress)))
        (var _edge (JR/invoke this :jm_edge))
        (var _x (this :f_left))
        (var _y (this :f_top))
        (var _width (- (this :f_right) (this :f_left)))
        (var _height (- (this :f_bottom) (this :f_top)))
        (do (def jswitch _edge)
            (cond
                (or (= jswitch 0)) (do
                (set _x (+ _x (* _width (JR/invoke this :jm_ease (/ _time (this :f_horizontal))))))
                nil)
                (or (= jswitch 1)) (do
                (set _x (this :f_right))
                (set _y (+ _y (* _height (JR/invoke this :jm_ease (/ (- _time (this :f_horizontal)) (this :f_vertical))))))
                nil)
                (or (= jswitch 2)) (do
                (set _y (this :f_bottom))
                (set _x (- (this :f_right) (* _width (JR/invoke this :jm_ease (/ (- (- _time (this :f_horizontal)) (this :f_vertical)) (this :f_horizontal))))))
                nil)
                (or (= jswitch 3)) (do
                (set _y (- (this :f_bottom) (* _height (JR/invoke this :jm_ease (/ (- (- _time (* 2 (this :f_horizontal))) (this :f_vertical)) (this :f_vertical))))))
                nil)
                (do
                (error (JR/newException "IllegalStateException")))))
        (set (this :f_previousX) (JR/l2i (JR/javaRound _x false)))
        (set (this :f_previousY) (JR/l2i (JR/javaRound _y false)))
        (JR/invoke (_layer :f_gdObject) :jm_setX (this :f_previousX))
        (JR/invoke (_layer :f_gdObject) :jm_setY (this :f_previousY))
        (JR/invoke _layer :jm_updatePosition)
        (set (this :f_progress) (+ (this :f_progress) (/ (JR/l2d (JR/lmul (if (this :f_clockwise) 1 (JR/i32 (- 1))) _millis)) (* 1000 (JR/invoke this :jm_duration)))))
        (set (this :f_progress) (- (this :f_progress) (math/floor (this :f_progress)))))))

(set jproto @{:java-type "GDRectanglePath" :java-interfaces [] :jm_duration jm_duration :jm_duration_0 jm_duration :jm_nearestCorner jm_nearestCorner :jm_nearestCorner_2 jm_nearestCorner :jm_corner jm_corner :types_jm_corner_1 ["Any" "String" ]  :jm_corner_1 jm_corner :jm_edge jm_edge :jm_edge_0 jm_edge :jm_matches jm_matches :types_jm_matches_1 ["Any" "String" ]  :jm_matches_1 jm_matches :jm_value jm_value :types_jm_value_1 ["Any" "String" ]  :jm_value_1 jm_value :jm_toggle jm_toggle :jm_toggle_0 jm_toggle :jm_set jm_set :types_jm_set_2 ["Any" "String" "DOUBLE" ]  :jm_set_2 jm_set :jm_ease jm_ease :jm_ease_1 jm_ease :jm_step jm_step :types_jm_step_2 ["Any" "GDGameLayer" "LONG" ]  :jm_step_2 jm_step})


