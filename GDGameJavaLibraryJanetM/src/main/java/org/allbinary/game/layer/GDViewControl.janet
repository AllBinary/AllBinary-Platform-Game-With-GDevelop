# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Math :as Math)
(defn- GDRichText/jm_rgb [& args] (JR/call jfile "./GDRichText" "jm_rgb" args))

# Screen controls and outline for a primitive drawing object. 
# Java class GDViewControl
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jm_meter nil)
(var jm_maximum nil)
(var jm_isMeter nil)
(var jm_parseColor nil)
(var jm_slider nil)
(var jm_checkbox nil)
(var jm_setChecked nil)
(var jm_setReadOnly nil)
(var jm_checked nil)
(var jm_setValue nil)
(var jm_setMaximum nil)
(var jm_value nil)
(var jm_contains nil)
(var jm_input nil)
(var jm_rectangle nil)
(var jm_beginFrame nil)
(var jm_paintMeter nil)
(var jm_edge nil)
(var jm_paint nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDViewControl" :jname "org.allbinary.game.layer.GDViewControl" :f_width 0 :f_size 0 :f_color 0 :f_trackHeight 0 :f_low 0.0 :f_high 0.0 :f_spacing 0.0 :f_value 0.0 :f_checkbox false :f_checked false :f_readOnly false :f_topAligned false :f_border false :f_left 0 :f_top 0 :f_right 0 :f_bottom 0 :f_outline 0 :f_thickness 0 :f_drawBorder false :f_pixels nil :f_lineColor 0 :f_filledWidth 0} jproto))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (put this :f_thickness 1)
    
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    
    (put this :f_filledWidth (JR/i32 (- 1)))
    this))

    
(set jm_meter (fn jm_meter [this _width _height _maximum _value]
        (if (or (or (or (or (< _width 1) (< _height 1)) (> _width 4096)) (> _height 4096)) (> (JR/imul _width _height) 4194304))
            (do
            (error (JR/newException "IllegalArgumentException" "Invalid continuous bar dimensions"))))
        (JR/invoke this :jm_slider _width _height 1 0x1877d3 0 _maximum 0 _value)
        (set (this :f_readOnly) true)
        (set (this :f_topAligned) true)))
    
(set jm_maximum (fn jm_maximum [this]
        (this :f_high)))
    
(set jm_isMeter (fn jm_isMeter [this]
        (this :f_topAligned)))
    
(set jm_parseColor (fn jm_parseColor [this _tint]
        (GDRichText/jm_rgb (JR/replace _tint " " ""))))
    
(set jm_slider (fn jm_slider [this _length _height _thumb _tint _minimum _maximum _interval _initial]
        (set (this :f_width) (max 1 _length))
        (set (this :f_trackHeight) (max 1 _height))
        (set (this :f_size) (max 1 _thumb))
        (set (this :f_color) _tint)
        (set (this :f_low) _minimum)
        (set (this :f_high) _maximum)
        (set (this :f_spacing) _interval)
        (JR/invoke this :jm_setValue _initial)))
    
(set jm_checkbox (fn jm_checkbox [this _side _tint _initial]
        (set (this :f_checkbox) true)
        (set (this :f_color) _tint)
        (set (this :f_size) _side)
        (set (this :f_checked) _initial)))
    
(set jm_setChecked (fn jm_setChecked [this _value]
        (set (this :f_checked) _value)))
    
(set jm_setReadOnly (fn jm_setReadOnly [this _readOnly]
        (set (this :f_readOnly) _readOnly)))
    
(set jm_checked (fn jm_checked [this]
        (this :f_checked)))
    
(set jm_setValue (fn jm_setValue [this _next]
        (set (this :f_value) (min (this :f_high) (max (this :f_low) _next)))))
    
(set jm_setMaximum (fn jm_setMaximum [this _maximum]
        (set (this :f_high) (max (this :f_low) _maximum))
        (JR/invoke this :jm_setValue (this :f_value))))
    
(set jm_value (fn jm_value [this]
        (this :f_value)))
    
(set jm_contains (fn jm_contains [this _x _y]
        (if (this :f_readOnly)
            (do
            (break false)))
        (if (this :f_checkbox)
            (do
            (break (and (and (and (>= _x 0) (>= _y 0)) (< _x (this :f_size))) (< _y (this :f_size))))))
        (break (and (and (and (not (this :f_border)) (>= _x (JR/idiv (JR/i32 (- (this :f_size))) 2))) (<= _x (JR/i32 (+ (this :f_width) (JR/idiv (this :f_size) 2))))) (<= (JR/i32 (math/abs _y)) (this :f_size))))))
    
(set jm_input (fn jm_input [this _x _press]
        (if (this :f_readOnly)
            (do
            (break)))
        (if (this :f_checkbox)
            (do
            (if _press
                (do
                (set (this :f_checked) (not (this :f_checked)))))
            (break)))
        (var _offset (/ (* _x (- (this :f_high) (this :f_low))) (this :f_width)))
        (if (> (this :f_spacing) 0)
            (do
            (var _ticks (JR/javaRound (/ _offset (this :f_spacing)) false))
            (var _inverse (/ 1.0 (this :f_spacing)))
            (JR/invoke this :jm_setValue (+ (this :f_low) (if (= _inverse (JR/math_rint _inverse)) (/ (JR/l2d _ticks) _inverse) (* (JR/l2d _ticks) (this :f_spacing))))))
            (do
            (JR/invoke this :jm_setValue (+ (this :f_low) _offset))))))
    
(set jm_rectangle (fn jm_rectangle [this _x1 _y1 _x2 _y2 _tint]
        (set (this :f_border) true)
        (set (this :f_drawBorder) true)
        (set (this :f_left) _x1)
        (set (this :f_top) _y1)
        (set (this :f_right) _x2)
        (set (this :f_bottom) _y2)
        (set (this :f_color) _tint)))
    
(set jm_beginFrame (fn jm_beginFrame [this]
        (set (this :f_drawBorder) false)))
    
(set jm_paintMeter (fn jm_paintMeter [this _graphics _x _y]
        (var _filled (if (> (this :f_high) (this :f_low)) (JR/l2i (JR/javaRound (/ (* (this :f_width) (- (this :f_value) (this :f_low))) (- (this :f_high) (this :f_low))) false)) 0))
        (var _length (JR/imul (this :f_width) (this :f_trackHeight)))
        (if (or (or (not= _length (length (this :f_pixels))) (not= _filled (this :f_filledWidth))) (not= (this :f_lineColor) (this :f_color)))
            (do
            (if (not= (length (this :f_pixels)) _length)
                (do
                (set (this :f_pixels) (JR/tagArray "I" (array/new-filled _length 0)))))
            (set (this :f_lineColor) (this :f_color))
            (set (this :f_filledWidth) _filled)
            (var _paint (JR/bitOr (JR/i32 0xff000000) (this :f_color)))
            (do
                (var _column 0)
                (while (< (let [jv _column] jv) (this :f_width))
                    (do
                (set ((this :f_pixels) _column) (if (< _column _filled) _paint 0x609ba9b8)))
                    (do (set _column (JR/i32 (+ _column 1))))))
            (do
                (var _offset (this :f_width))
                (while (< (let [jv _offset] jv) _length)
                    (do
                (JR/arraycopy (this :f_pixels) 0 (this :f_pixels) _offset (this :f_width)))
                    (do (set _offset (JR/i32 (+ _offset (this :f_width)))))))))
        (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 (this :f_width) _x (if (this :f_topAligned) _y (JR/i32 (- _y (JR/idiv (this :f_trackHeight) 2)))) (this :f_width) (this :f_trackHeight) true)))
    
(set jm_edge (fn jm_edge [this _graphics _x _y _width _height]
        (var _left (max _x (JR/invoke _graphics :jm_getClipX)))
        (var _top (max _y (JR/invoke _graphics :jm_getClipY)))
        (var _right (min (JR/i32 (+ _x _width)) (JR/i32 (+ (JR/invoke _graphics :jm_getClipX) (JR/invoke _graphics :jm_getClipWidth)))))
        (var _bottom (min (JR/i32 (+ _y _height)) (JR/i32 (+ (JR/invoke _graphics :jm_getClipY) (JR/invoke _graphics :jm_getClipHeight)))))
        (if (or (>= _left _right) (>= _top _bottom))
            (do
            (break)))
        (var _length (JR/imul (JR/i32 (- _right _left)) (JR/i32 (- _bottom _top))))
        (if (or (> _length (length (this :f_pixels))) (not= (this :f_lineColor) (this :f_color)))
            (do
            (set (this :f_pixels) (JR/tagArray "I" (array/new-filled _length 0)))
            (set (this :f_lineColor) (this :f_color))
            (Arrays/jm_fill (this :f_pixels) (JR/bitOr (JR/i32 0xff000000) (this :f_color)))))
        (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 (JR/i32 (- _right _left)) _left _top (JR/i32 (- _right _left)) (JR/i32 (- _bottom _top)) true)))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
    (label jreturn
        (if (this :f_border)
            (do
            (if (this :f_drawBorder)
                (do
                (var _width (JR/i32 (- (this :f_right) (this :f_left))))
                (var _height (JR/i32 (- (this :f_bottom) (this :f_top))))
                (JR/invoke this :jm_edge _graphics (JR/i32 (+ _x (this :f_left))) (JR/i32 (+ _y (this :f_top))) _width (this :f_thickness))
                (JR/invoke this :jm_edge _graphics (JR/i32 (+ _x (this :f_left))) (JR/i32 (- (JR/i32 (+ _y (this :f_bottom))) (this :f_thickness))) _width (this :f_thickness))
                (JR/invoke this :jm_edge _graphics (JR/i32 (+ _x (this :f_left))) (JR/i32 (+ _y (this :f_top))) (this :f_thickness) _height)
                (JR/invoke this :jm_edge _graphics (JR/i32 (- (JR/i32 (+ _x (this :f_right))) (this :f_thickness))) (JR/i32 (+ _y (this :f_top))) (this :f_thickness) _height)))
            (return jreturn)))
        (if (and (and (this :f_readOnly) (not (this :f_checkbox))) (or (this :f_topAligned) (>= (this :f_trackHeight) (this :f_size))))
            (do
            (JR/invoke this :jm_paintMeter _graphics _x _y)
            (return jreturn)))
        (var _radius (JR/idiv (this :f_size) 2))
        (var _width (if (this :f_checkbox) (this :f_size) (JR/i32 (+ (this :f_width) (this :f_size)))))
        (if (or (<= _width 0) (<= (this :f_size) 0))
            (do
            (return jreturn)))
        (if (not= (length (this :f_pixels)) (JR/imul _width (this :f_size)))
            (do
            (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul _width (this :f_size)) 0)))))
        (var _thumb (JR/i32 (+ _radius (if (> (this :f_high) (this :f_low)) (JR/l2i (JR/javaRound (/ (* (this :f_width) (- (this :f_value) (this :f_low))) (- (this :f_high) (this :f_low))) false)) 0))))
        (var _ink (JR/bitOr (JR/i32 0xff000000) (this :f_color)))
        (do
            (var _row 0)
            (while (< (let [jv _row] jv) (this :f_size))
                (do
            (do
                (var _column 0)
                (while (< (let [jv _column] jv) _width)
                    (do
                (var _pixel 0)
                (if (this :f_checkbox)
                    (do
                    (var _edge (or (or (or (< _row 2) (< _column 2)) (>= _row (JR/i32 (- (this :f_size) 2)))) (>= _column (JR/i32 (- (this :f_size) 2)))))
                    (var _tick (and (and (<= (JR/i32 (math/abs (JR/i32 (- (JR/i32 (+ _row (JR/i32 (math/abs (JR/i32 (- _column (JR/idiv (this :f_size) 3))))))) (JR/idiv (JR/i32 (* (this :f_size) 2)) 3))))) 1) (>= _column (JR/idiv (this :f_size) 6))) (< _column (JR/idiv (JR/i32 (* (this :f_size) 5)) 6))))
                    (set _pixel (if (or _edge (and (this :f_checked) (not _tick))) _ink (JR/i32 0xffffffff))))
                    (do
                    (var _dx (JR/i32 (- _column _thumb)))
                    (var _dy (JR/i32 (- _row _radius)))
                    (if (<= (JR/i32 (+ (JR/imul _dx _dx) (JR/imul _dy _dy))) (JR/imul _radius _radius))
                        (do
                        (set _pixel _ink))
                        (if (and (and (and (>= _column _radius) (< _column (JR/i32 (- _width _radius)))) (>= _row (JR/i32 (- _radius (JR/idiv (this :f_trackHeight) 2))))) (< _row (JR/i32 (+ (JR/i32 (- _radius (JR/idiv (this :f_trackHeight) 2))) (this :f_trackHeight)))))
                        (do
                        (set _pixel (if (< _column _thumb) _ink (JR/i32 0xff9ba9b8))))))))
                (set ((this :f_pixels) (JR/i32 (+ (JR/imul _row _width) _column))) _pixel))
                    (do (set _column (JR/i32 (+ _column 1)))))))
                (do (set _row (JR/i32 (+ _row 1))))))
        (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 _width (if (this :f_checkbox) _x (JR/i32 (- _x _radius))) (if (this :f_checkbox) _y (JR/i32 (- _y _radius))) _width (this :f_size) true))))

(set jproto @{:java-type "GDViewControl" :java-interfaces [] :jm_meter jm_meter :jm_meter_4 jm_meter :jm_maximum jm_maximum :jm_maximum_0 jm_maximum :jm_isMeter jm_isMeter :jm_isMeter_0 jm_isMeter :jm_parseColor jm_parseColor :types_jm_parseColor_1 ["Any" "String" ]  :jm_parseColor_1 jm_parseColor :jm_slider jm_slider :jm_slider_8 jm_slider :jm_checkbox jm_checkbox :jm_checkbox_3 jm_checkbox :jm_setChecked jm_setChecked :jm_setChecked_1 jm_setChecked :jm_setReadOnly jm_setReadOnly :jm_setReadOnly_1 jm_setReadOnly :jm_checked jm_checked :jm_checked_0 jm_checked :jm_setValue jm_setValue :jm_setValue_1 jm_setValue :jm_setMaximum jm_setMaximum :jm_setMaximum_1 jm_setMaximum :jm_value jm_value :jm_value_0 jm_value :jm_contains jm_contains :jm_contains_2 jm_contains :jm_input jm_input :jm_input_2 jm_input :jm_rectangle jm_rectangle :jm_rectangle_5 jm_rectangle :jm_beginFrame jm_beginFrame :jm_beginFrame_0 jm_beginFrame :jm_paintMeter jm_paintMeter :types_jm_paintMeter_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintMeter_3 jm_paintMeter :jm_edge jm_edge :types_jm_edge_5 ["Any" "Graphics" "INT" "INT" "INT" "INT" ]  :jm_edge_5 jm_edge :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


