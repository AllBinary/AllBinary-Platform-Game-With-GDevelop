# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/lang/Math :as Math)

# A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
# Java class GDFieldPath
(var jproto nil)
(var jnew_3 nil)
(var jm_append nil)
(var jm_reset nil)
(var jm_step nil)
(var jm_condition nil)
(var jm_crossed nil)
(var jm_intersects nil)
(var jm_deposit nil)
(var jm_display nil)

    
(set jnew_3 (fn jnew_3 [_width _height _minimumLength]
    (var this (JR/constructorTable @{:jclass "GDFieldPath" :jname "org.allbinary.game.canvas.GDFieldPath" :f_width 0.0 :f_height 0.0 :f_minimumLength 0.0 :f_x nil :f_y nil :f_count 0 :f_frame 0 :f_length 0.0 :f_start false :f_vertex false :f_done false :f_drawing false :f_hitX 0.0 :f_hitY 0.0} jproto))
    
    
    
    (put this :f_x (JR/tagArray "D" (array/new-filled 32 0.0)))
    (put this :f_y (JR/tagArray "D" (array/new-filled 32 0.0)))
    
    (put this :f_frame (JR/i32 (- 1)))
    
    
    
    
    
    
    
        (set (this :f_width) (max 1 _width))
        (set (this :f_height) (max 1 _height))
        (set (this :f_minimumLength) _minimumLength)
    this))
    
(set jm_append (fn jm_append [this _x _y]
        (if (= (this :f_count) (length (this :f_x)))
            (do
            (set (this :f_x) (Arrays/jm_copyOf (this :f_x) (JR/i32 (* (this :f_count) 2))))
            (set (this :f_y) (Arrays/jm_copyOf (this :f_y) (JR/i32 (* (this :f_count) 2))))))
        (if (> (this :f_count) 0)
            (do
            (set (this :f_length) (+ (this :f_length) (JR/math_hypot (- ((this :f_x) (JR/i32 (- (this :f_count) 1))) _x) (- ((this :f_y) (JR/i32 (- (this :f_count) 1))) _y))))))
        (set ((this :f_x) (this :f_count)) _x)
        (set ((this :f_y) (this :f_count)) _y)
        (set (this :f_count) (JR/i32 (+ (this :f_count) 1)))))
    
(set jm_reset (fn jm_reset [this _down _x _y]
        (set (this :f_start) false)
        (set (this :f_vertex) false)
        (set (this :f_done) false)
        (set (this :f_drawing) _down)
        (set (this :f_count) 0)
        (set (this :f_length) 0)
        (if _down
            (do
            (JR/invoke this :jm_append _x _y)))))
    
(set jm_step (fn jm_step [this _frame _down _x _y]
        (if (= (this :f_frame) _frame)
            (do
            (break false)))
        (set (this :f_frame) _frame)
        (set (this :f_start) false)
        (set (this :f_vertex) false)
        (set (this :f_done) false)
        (if (and (not (this :f_drawing)) _down)
            (do
            (JR/invoke this :jm_reset true _x _y)
            (set (this :f_start) true))
            (if (this :f_drawing)
            (do
            (var _last (JR/i32 (- (this :f_count) 1)))
            (if (or (not= (math/floor (/ _x (this :f_width))) (math/floor (/ ((this :f_x) _last) (this :f_width)))) (not= (math/floor (/ _y (this :f_height))) (math/floor (/ ((this :f_y) _last) (this :f_height)))))
                (do
                (JR/invoke this :jm_append _x _y)
                (set (this :f_vertex) true)))
            (if (not _down)
                (do
                (set (this :f_drawing) false)
                (set (this :f_done) (>= (this :f_length) (this :f_minimumLength)))
                (set (this :f_vertex) false))))))
        (break true)))
    
(set jm_condition (fn jm_condition [this _type]
        (if (JR/endsWith _type "::PathIsStarted")
            (do
            (break (this :f_start))))
        (if (JR/endsWith _type "::VertexIsAdded")
            (do
            (break (this :f_vertex))))
        (if (JR/endsWith _type "::PathIsDone")
            (do
            (break (this :f_done))))
        (if (JR/endsWith _type "::IsDrawingPath")
            (do
            (break (this :f_drawing))))
        (if (JR/endsWith _type "::PathIsLongEnough")
            (do
            (break (>= (this :f_length) (this :f_minimumLength)))))
        (if (JR/endsWith _type "::HasIntersection")
            (do
            (break (JR/invoke this :jm_crossed))))
        (break false)))
    
(set jm_crossed (fn jm_crossed [this]
    (label jreturn
        (var _last (JR/i32 (- (this :f_count) 1)))
        (if (< _last 3)
            (do
            (return jreturn false)))
        (var _ax ((this :f_x) (JR/i32 (- _last 1))))
        (var _ay ((this :f_y) (JR/i32 (- _last 1))))
        (var _dx (- ((this :f_x) _last) _ax))
        (var _dy (- ((this :f_y) _last) _ay))
        (do
            (var _i 1)
            (while (< (let [jv _i] jv) (JR/i32 (- _last 1)))
                (while true
            (var _ex (- ((this :f_x) _i) ((this :f_x) (JR/i32 (- _i 1)))))
            (var _ey (- ((this :f_y) _i) ((this :f_y) (JR/i32 (- _i 1)))))
            (var _divisor (- (* _dx _ey) (* _dy _ex)))
            (if (= _divisor 0)
                (do
                (break)))
            (var _ux (- ((this :f_x) (JR/i32 (- _i 1))) _ax))
            (var _uy (- ((this :f_y) (JR/i32 (- _i 1))) _ay))
            (var _t (/ (- (* _ux _ey) (* _uy _ex)) _divisor))
            (var _u (/ (- (* _ux _dy) (* _uy _dx)) _divisor))
            (if (and (and (and (>= _t 0) (<= _t 1)) (>= _u 0)) (<= _u 1))
                (do
                (set (this :f_hitX) (+ _ax (* _t _dx)))
                (set (this :f_hitY) (+ _ay (* _t _dy)))
                (return jreturn true))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))
        (return jreturn false))))
    
(set jm_intersects (fn jm_intersects [this _field _x _y]
    (label jreturn
        (do
            (var _i 0)
            (while (<= (let [jv _i] jv) (this :f_count))
                (do
            (var _px (if (= _i (this :f_count)) _x ((this :f_x) _i)))
            (var _py (if (= _i (this :f_count)) _y ((this :f_y) _i)))
            (if (JR/invoke _field :jm_contains _px _py)
                (do
                (set (this :f_hitX) _px)
                (set (this :f_hitY) _py)
                (return jreturn true))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (return jreturn false))))
    
(set jm_deposit (fn jm_deposit [this _field]
        (do
            (var _i 1)
            (while (< (let [jv _i] jv) (this :f_count))
                (do
            (JR/invoke _field :jm_stroke ((this :f_x) (JR/i32 (- _i 1))) ((this :f_y) (JR/i32 (- _i 1))) ((this :f_x) _i) ((this :f_y) _i) 10 1.5 false))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_display (fn jm_display [this _layer _x _y]
    (label jreturn
        (if (not (JR/instanceOf (_layer :f_primitiveDrawing) "GDPrimitiveDrawing"))
            (do
            (return jreturn)))
        (var _painter (_layer :f_primitiveDrawing))
        (JR/invoke _painter :jm_clearShapes)
        (if (not (this :f_drawing))
            (do
            (return jreturn)))
        (do
            (var _i 1)
            (while (<= (let [jv _i] jv) (this :f_count))
                (do
            (var _px (if (= _i (this :f_count)) _x ((this :f_x) _i)))
            (var _py (if (= _i (this :f_count)) _y ((this :f_y) _i)))
            (JR/invoke _painter :jm_draw false (JR/i32 (- (JR/d2i ((this :f_x) (JR/i32 (- _i 1)))) (JR/invoke _layer :jm_getXP))) (JR/i32 (- (JR/d2i ((this :f_y) (JR/i32 (- _i 1)))) (JR/invoke _layer :jm_getYP))) (JR/i32 (- (JR/d2i _px) (JR/invoke _layer :jm_getXP))) (JR/i32 (- (JR/d2i _py) (JR/invoke _layer :jm_getYP))) 4))
                (do (set _i (JR/i32 (+ _i 1)))))))))

(set jproto @{:java-type "GDFieldPath" :java-interfaces [] :jm_append jm_append :jm_append_2 jm_append :jm_reset jm_reset :jm_reset_3 jm_reset :jm_step jm_step :jm_step_4 jm_step :jm_condition jm_condition :types_jm_condition_1 ["Any" "String" ]  :jm_condition_1 jm_condition :jm_crossed jm_crossed :jm_crossed_0 jm_crossed :jm_intersects jm_intersects :types_jm_intersects_3 ["Any" "GDMarchingField" "DOUBLE" "DOUBLE" ]  :jm_intersects_3 jm_intersects :jm_deposit jm_deposit :types_jm_deposit_1 ["Any" "GDMarchingField" ]  :jm_deposit_1 jm_deposit :jm_display jm_display :types_jm_display_3 ["Any" "GDGameLayer" "DOUBLE" "DOUBLE" ]  :jm_display_3 jm_display})


