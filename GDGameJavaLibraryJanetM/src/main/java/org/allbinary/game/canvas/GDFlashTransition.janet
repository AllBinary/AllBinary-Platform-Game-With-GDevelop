# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/lang/Math :as Math)

# The FlashTransitionPainter object paints in camera space even if its origin is off screen. 
# Java class GDFlashTransition
(var jproto nil)
(var jcell_NONE :jnone)
(var jstatic_NONE nil)
(var jsetstatic_NONE nil)
(var jnew_6 nil)
(var jm_ended nil)
(var jm_progress nil)
(var jm_paint nil)

(set jstatic_NONE (fn jstatic_NONE []
  (when (= jcell_NONE :jnone) (set jcell_NONE (array/new-filled 0 nil)))
  jcell_NONE))
(set jsetstatic_NONE (fn jsetstatic_NONE [value] (set jcell_NONE value)))

    
(set jnew_6 (fn jnew_6 [_clock _color _seconds _type _direction _opacity]
    (var this (JR/constructorTable @{:jclass "GDFlashTransition" :jname "org.allbinary.game.canvas.GDFlashTransition" :f_clock nil :f_start 0 :f_duration 0 :f_color 0 :f_opacity 0 :f_type nil :f_direction nil :f_row nil} jproto))
    
    
    
    
    
    
    
    (put this :f_row (JR/tagArray "I" (array/new-filled 0 0)))
        (set (this :f_clock) _clock)
        (set (this :f_start) (JR/invoke _clock :jm_sceneTime))
        (set (this :f_duration) (max 0 (JR/javaRound (* _seconds 1000) false)))
        (set (this :f_color) (JR/bitAnd _color 0xffffff))
        (set (this :f_opacity) (if (<= _opacity 0) 255 (min 255 _opacity)))
        (set (this :f_type) (if (= _type "") "Flash" _type))
        (set (this :f_direction) _direction)
    this))
    
(set jm_ended (fn jm_ended [this]
        (JR/lge (JR/lsub (JR/invoke (this :f_clock) :jm_sceneTime) (this :f_start)) (this :f_duration))))
    
(set jm_progress (fn jm_progress [this]
        (var _elapsed (max 0 (JR/lsub (JR/invoke (this :f_clock) :jm_sceneTime) (this :f_start))))
        (var _t (if (= (this :f_duration) 0) 1 (min 1.0 (/ (JR/l2d _elapsed) (JR/l2d (this :f_duration))))))
        (if (= (this :f_direction) "Backward")
            (do
            (break (- 1 _t))))
        (if (= (this :f_direction) "Both")
            (do
            (break (min (* 2 _t) (* 2 (- 1 _t))))))
        (break _t)))
    
(set jm_paint (fn jm_paint [this _graphics]
    (label jreturn
        (var _progress (JR/invoke this :jm_progress))
        (if (<= _progress 0)
            (do
            (return jreturn)))
        (var _left (JR/invoke _graphics :jm_getClipX))
        (var _top (JR/invoke _graphics :jm_getClipY))
        (var _width (JR/invoke _graphics :jm_getClipWidth))
        (var _height (JR/invoke _graphics :jm_getClipHeight))
        (if (or (<= _width 0) (<= _height 0))
            (do
            (return jreturn)))
        (var _alpha (if (= (this :f_type) "Flash") (JR/l2i (JR/javaRound (* _progress (this :f_opacity)) false)) (this :f_opacity)))
        (if (= _alpha 0)
            (do
            (return jreturn)))
        (var _w (if (= (this :f_type) "Horizontal") (JR/l2i (JR/javaRound (* _progress _width) false)) _width))
        (var _h (if (= (this :f_type) "Vertical") (JR/l2i (JR/javaRound (* _progress _height) false)) _height))
        (if (or (= _w 0) (= _h 0))
            (do
            (return jreturn)))
        (var _circle (and (= (this :f_type) "Circular") (< _progress 1)))
        (var _radius (JR/d2i (math/ceil (* (+ (* (JR/math_hypot _width _height) 0.5) 1) _progress))))
        (if (= _alpha 255)
            (do
            (var _original (JR/invoke _graphics :jm_getColor))
            (defer (do
                (JR/invoke _graphics :jm_setColor _original))
                (try
                (do
                (JR/invoke _graphics :jm_setColor (JR/bitOr (JR/i32 0xff000000) (this :f_color)))
                (if _circle
                    (do
                    (JR/invoke _graphics :jm_fillArc (JR/i32 (- (JR/i32 (+ _left (JR/idiv _width 2))) _radius)) (JR/i32 (- (JR/i32 (+ _top (JR/idiv _height 2))) _radius)) (JR/i32 (* _radius 2)) (JR/i32 (* _radius 2)) 0 360))
                    (do
                    (JR/invoke _graphics :jm_fillRect _left _top _w _h))))
                ([jerror jfiber] (propagate jerror jfiber))))
            (return jreturn)))
        (if (< (length (this :f_row)) _w)
            (do
            (set (this :f_row) (JR/tagArray "I" (array/new-filled _w 0)))))
        (Arrays/jm_fill (this :f_row) (JR/bitOr (JR/i32 (blshift _alpha 24)) (this :f_color)))
        (do
            (var _y 0)
            (while (< (let [jv _y] jv) _h)
                (while true
            (var _inset 0)
            (if _circle
                (do
                (var _dy (JR/i32 (- _y (JR/idiv _height 2))))
                (if (>= (JR/i32 (math/abs _dy)) _radius)
                    (do
                    (break)))
                (var _half (JR/d2i (math/sqrt (- (* _radius _radius) (* _dy _dy)))))
                (set _inset (max 0 (JR/i32 (- (JR/idiv _width 2) _half))))))
            (JR/invoke _graphics :jm_drawRGB (this :f_row) 0 _w (JR/i32 (+ _left _inset)) (JR/i32 (+ _top _y)) (JR/i32 (- _w (JR/i32 (* 2 _inset)))) 1 true) (break))
                (do (set _y (JR/i32 (+ _y 1)))))))))

(set jproto @{:java-type "GDFlashTransition" :java-interfaces [] :jm_ended jm_ended :jm_ended_0 jm_ended :jm_progress jm_progress :jm_progress_0 jm_progress :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint})


