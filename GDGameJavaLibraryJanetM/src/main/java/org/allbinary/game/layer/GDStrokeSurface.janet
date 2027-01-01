# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Math :as Math)

# Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
# Java class GDStrokeSurface
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_2 nil)
(var jm_width nil)
(var jm_height nil)
(var jm_left nil)
(var jm_top nil)
(var jm_setColor nil)
(var jm_clear nil)
(var jm_stroke nil)
(var jm_pixel nil)
(var jm_snapshot nil)
(var jm_paint nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_2 0 0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_2 (fn jnew_2 [_width _height]
    (var this (JR/constructorTable @{:jclass "GDStrokeSurface" :jname "org.allbinary.game.layer.GDStrokeSurface" :f_stride 0 :f_rows 0 :f_pixels nil :f_left 0 :f_top 0 :f_right 0 :f_bottom 0 :f_color 0} jproto))
    
    
    
    
    
    
    
    (put this :f_color (JR/i32 0xff000000))
        (set (this :f_stride) _width)
        (set (this :f_rows) _height)
        (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))
        (set (this :f_left) _width)
        (set (this :f_top) _height)
    this))
    
(set jm_width (fn jm_width [this]
        (max 0 (JR/i32 (- (this :f_right) (this :f_left))))))
    
(set jm_height (fn jm_height [this]
        (max 0 (JR/i32 (- (this :f_bottom) (this :f_top))))))
    
(set jm_left (fn jm_left [this]
        (this :f_left)))
    
(set jm_top (fn jm_top [this]
        (this :f_top)))
    
(set jm_setColor (fn jm_setColor [this _rgb]
        (if (not= this (jstatic_EMPTY))
            (do
            (set (this :f_color) (JR/bitOr (JR/i32 0xff000000) _rgb))))))
    
(set jm_clear (fn jm_clear [this]
    (label jreturn
        (if (= (JR/invoke this :jm_width) 0)
            (do
            (return jreturn)))
        (do
            (var _y (this :f_top))
            (while (< (let [jv _y] jv) (this :f_bottom))
                (do
            (Arrays/jm_fill (this :f_pixels) (JR/i32 (+ (JR/imul _y (this :f_stride)) (this :f_left))) (JR/i32 (+ (JR/imul _y (this :f_stride)) (this :f_right))) 0))
                (do (set _y (JR/i32 (+ _y 1))))))
        (set (this :f_left) (this :f_stride))
        (set (this :f_right) 0)
        (set (this :f_top) (this :f_rows))
        (set (this :f_bottom) 0))))
    
(set jm_stroke (fn jm_stroke [this _x1 _y1 _x2 _y2 _diameter]
    (label jreturn
        (if (or (<= _diameter 0) (= this (jstatic_EMPTY)))
            (do
            (return jreturn)))
        (var _radius (max 0.5 (/ _diameter 2)))
        (var _minX (max 0 (JR/d2i (math/floor (- (min _x1 _x2) _radius)))))
        (var _minY (max 0 (JR/d2i (math/floor (- (min _y1 _y2) _radius)))))
        (var _maxX (min (JR/i32 (- (this :f_stride) 1)) (JR/d2i (math/ceil (+ (max _x1 _x2) _radius)))))
        (var _maxY (min (JR/i32 (- (this :f_rows) 1)) (JR/d2i (math/ceil (+ (max _y1 _y2) _radius)))))
        (var _dx (- _x2 _x1))
        (var _dy (- _y2 _y1))
        (var _squared (+ (* _dx _dx) (* _dy _dy)))
        (do
            (var _y _minY)
            (while (<= (let [jv _y] jv) _maxY)
                (do
            (do
                (var _x _minX)
                (while (<= (let [jv _x] jv) _maxX)
                    (do
                (var _t (if (= _squared 0) 0 (max 0 (min 1 (/ (+ (* (- _x _x1) _dx) (* (- _y _y1) _dy)) _squared)))))
                (var _rx (- (- _x _x1) (* _t _dx)))
                (var _ry (- (- _y _y1) (* _t _dy)))
                (if (<= (+ (* _rx _rx) (* _ry _ry)) (* _radius _radius))
                    (do
                    (set ((this :f_pixels) (JR/i32 (+ (JR/imul _y (this :f_stride)) _x))) (this :f_color))
                    (set (this :f_left) (min (this :f_left) _x))
                    (set (this :f_top) (min (this :f_top) _y))
                    (set (this :f_right) (max (this :f_right) (JR/i32 (+ _x 1))))
                    (set (this :f_bottom) (max (this :f_bottom) (JR/i32 (+ _y 1)))))))
                    (do (set _x (JR/i32 (+ _x 1)))))))
                (do (set _y (JR/i32 (+ _y 1)))))))))
    
(set jm_pixel (fn jm_pixel [this _x _y]
        (if (or (or (or (< _x (this :f_left)) (>= _x (this :f_right))) (< _y (this :f_top))) (>= _y (this :f_bottom)))
            (do
            (break 0)))
        (break ((this :f_pixels) (JR/i32 (+ (JR/imul _y (this :f_stride)) _x))))))
    
(set jm_snapshot (fn jm_snapshot [this]
    (label jreturn
        (if (= (JR/invoke this :jm_width) 0)
            (do
            (return jreturn (jstatic_EMPTY))))
        (var _image (jnew_2 (JR/invoke this :jm_width) (JR/invoke this :jm_height)))
        (set (_image :f_left) 0)
        (set (_image :f_top) 0)
        (set (_image :f_right) (_image :f_stride))
        (set (_image :f_bottom) (_image :f_rows))
        (do
            (var _row 0)
            (while (< (let [jv _row] jv) (_image :f_rows))
                (do
            (JR/arraycopy (this :f_pixels) (JR/i32 (+ (JR/imul (JR/i32 (+ _row (this :f_top))) (this :f_stride)) (this :f_left))) (_image :f_pixels) (JR/imul _row (_image :f_stride)) (_image :f_stride)))
                (do (set _row (JR/i32 (+ _row 1))))))
        (return jreturn _image))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
        (if (and (> (JR/invoke this :jm_width) 0) (> (JR/invoke this :jm_height) 0))
            (do
            (JR/invoke _graphics :jm_drawRGB (this :f_pixels) (JR/i32 (+ (JR/imul (this :f_top) (this :f_stride)) (this :f_left))) (this :f_stride) (JR/i32 (+ _x (this :f_left))) (JR/i32 (+ _y (this :f_top))) (JR/invoke this :jm_width) (JR/invoke this :jm_height) true)))))

(set jproto @{:java-type "GDStrokeSurface" :java-interfaces [] :jm_width jm_width :jm_width_0 jm_width :jm_height jm_height :jm_height_0 jm_height :jm_left jm_left :jm_left_0 jm_left :jm_top jm_top :jm_top_0 jm_top :jm_setColor jm_setColor :jm_setColor_1 jm_setColor :jm_clear jm_clear :jm_clear_0 jm_clear :jm_stroke jm_stroke :jm_stroke_5 jm_stroke :jm_pixel jm_pixel :jm_pixel_2 jm_pixel :jm_snapshot jm_snapshot :jm_snapshot_0 jm_snapshot :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


