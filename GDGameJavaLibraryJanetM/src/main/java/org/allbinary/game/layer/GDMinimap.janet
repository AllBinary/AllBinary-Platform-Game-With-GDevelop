# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/lang/Math :as Math)
(defn- GDRichText/jm_rgb [& args] (JR/call jfile "./GDRichText" "jm_rgb" args))

# Projects live layer positions into a fixed map or a player-relative radar. 
# Java class GDMinimap
(var jproto nil)
(var jcell_NONE :jnone)
(var jstatic_NONE nil)
(var jsetstatic_NONE nil)
(var jnew_0 nil)
(var jm_begin nil)
(var jm_focus nil)
(var jm_mark nil)
(var jm_finish nil)
(var jm_line nil)
(var jm_paint nil)

(set jstatic_NONE (fn jstatic_NONE []
  (when (= jcell_NONE :jnone) (set jcell_NONE (jnew_0)))
  jcell_NONE))
(set jsetstatic_NONE (fn jsetstatic_NONE [value] (set jcell_NONE value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDMinimap" :jname "org.allbinary.game.layer.GDMinimap" :f_dots nil :f_pixels nil :f_used 0 :f_count 0 :f_width 0 :f_height 0 :f_shiftX 0 :f_shiftY 0 :f_follow false :f_round false :f_rotate false :f_sweep 0.0 :f_speed 0.0 :f_focusX 0.0 :f_focusY 0.0 :f_angle 0.0 :f_radiusX 0.0 :f_radiusY 0.0 :f_scaleX 0.0 :f_scaleY 0.0} jproto))
    (put this :f_dots (ArrayList/jnew_0))
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this))

    
(set jm_begin (fn jm_begin [this _map _follow _round _rotate _padding _range _speed _left _top _areaWidth _areaHeight _shiftX _shiftY _elapsed]
        (set (this :f_used) 0)
        (set (this :f_width) ((_map :f_gdObject) :f_width))
        (set (this :f_height) ((_map :f_gdObject) :f_height))
        (set (this :f_shiftX) _shiftX)
        (set (this :f_shiftY) _shiftY)
        (set (this :f_follow) _follow)
        (set (this :f_round) _round)
        (set (this :f_rotate) _rotate)
        (set (this :f_speed) _speed)
        (set (this :f_sweep) (% (+ (this :f_sweep) (* (* (JR/l2d _elapsed) _speed) 0.001)) 360))
        (set (this :f_focusX) (+ _left (/ _areaWidth 2)))
        (set (this :f_focusY) (+ _top (/ _areaHeight 2)))
        (set (this :f_angle) 0)
        (set (this :f_radiusX) (max 1 (- (/ (this :f_width) 2.0) _padding)))
        (set (this :f_radiusY) (max 1 (- (/ (this :f_height) 2.0) _padding)))
        (set (this :f_scaleX) (/ (this :f_radiusX) (max 1 (if _follow _range (/ _areaWidth 2)))))
        (set (this :f_scaleY) (/ (this :f_radiusY) (max 1 (if _follow _range (/ _areaHeight 2)))))))
    
(set jm_focus (fn jm_focus [this _candidates]
        (if (or (not (this :f_follow)) (= (JR/invoke _candidates :jm_size) 0))
            (do
            (break)))
        (var _target (JR/invoke _candidates :jm_get 0))
        (set (this :f_focusX) (JR/i32 (- (JR/i32 (+ (JR/invoke (_target :f_gdObject) :jm_CenterX) (this :f_shiftX))) (_target :f_viewOriginX))))
        (set (this :f_focusY) (JR/i32 (- (JR/i32 (+ (JR/invoke (_target :f_gdObject) :jm_CenterY) (this :f_shiftY))) (_target :f_viewOriginY))))
        (if (this :f_rotate)
            (do
            (set (this :f_angle) (JR/i32 (- (JR/invoke (_target :f_gdObject) :jm_Angle))))))))
    
(set jm_mark (fn jm_mark [this _layers _color _shape _size _edge _rotateMarker]
        (var _rgb (GDRichText/jm_rgb _color))
        (var _cos (math/cos (* (this :f_angle) (/ math/pi 180))))
        (var _sin (math/sin (* (this :f_angle) (/ math/pi 180))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _layers :jm_size))
                (while true
            (var _layer (JR/invoke _layers :jm_get _i))
            (if (JR/invoke _layer :jm_isDestroyed)
                (do
                (break)))
            (var _dx (- (JR/i32 (- (JR/i32 (+ (JR/invoke (_layer :f_gdObject) :jm_CenterX) (this :f_shiftX))) (_layer :f_viewOriginX))) (this :f_focusX)))
            (var _dy (- (JR/i32 (- (JR/i32 (+ (JR/invoke (_layer :f_gdObject) :jm_CenterY) (this :f_shiftY))) (_layer :f_viewOriginY))) (this :f_focusY)))
            (var _x (* (- (* _dx _cos) (* _dy _sin)) (this :f_scaleX)))
            (var _y (* (+ (* _dy _cos) (* _dx _sin)) (this :f_scaleY)))
            (var _distance (if (this :f_round) (JR/math_hypot (/ _x (this :f_radiusX)) (/ _y (this :f_radiusY))) (max (math/abs (/ _x (this :f_radiusX))) (math/abs (/ _y (this :f_radiusY))))))
            (if (> _distance 1)
                (do
                (if (not _edge)
                    (do
                    (break)))
                (set _x (/ _x _distance))
                (set _y (/ _y _distance))))
            (if (= (this :f_used) (JR/invoke (this :f_dots) :jm_size))
                (do
                (JR/invoke (this :f_dots) :jm_add (JR/tagArray "I" (array/new-filled 6 0)))))
            (var _dot (JR/invoke (this :f_dots) :jm_get (do (def jold (this :f_used)) (set (this :f_used) (JR/i32 (+ (this :f_used) 1))) jold)))
            (set (_dot 0) (JR/l2i (JR/javaRound _x false)))
            (set (_dot 1) (JR/l2i (JR/javaRound _y false)))
            (set (_dot 2) _rgb)
            (set (_dot 3) (max 1 (JR/l2i (JR/javaRound (/ _size 2) false))))
            (set (_dot 4) (if (= "Square" _shape) 4 (if (= "Triangle" _shape) 3 (if (= "Star" _shape) 10 (if (= "Diamond" _shape) 8 0)))))
            (set (_dot 5) (JR/add (JR/d2i (this :f_angle)) (if _rotateMarker (JR/invoke (_layer :f_gdObject) :jm_Angle) 0) true)) (break))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_finish (fn jm_finish [this]
        (set (this :f_count) (this :f_used))))
    
(set jm_line (fn jm_line [this _x1 _y1 _x2 _y2 _rgb]
        (var _length (max 1 (max (JR/i32 (math/abs (JR/i32 (- _x2 _x1)))) (JR/i32 (math/abs (JR/i32 (- _y2 _y1)))))))
        (do
            (var _i 0)
            (while (<= (let [jv _i] jv) _length)
                (do
            (var _x (JR/i32 (+ _x1 (JR/javaRound (/ (* (JR/i32 (- _x2 _x1)) _i) _length) true))))
            (var _y (JR/i32 (+ _y1 (JR/javaRound (/ (* (JR/i32 (- _y2 _y1)) _i) _length) true))))
            (if (and (and (and (>= _x 0) (< _x (this :f_width))) (>= _y 0)) (< _y (this :f_height)))
                (do
                (set ((this :f_pixels) (JR/i32 (+ (JR/imul _y (this :f_width)) _x))) (JR/bitOr (JR/i32 0xff000000) _rgb)))))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_paint (fn jm_paint [this _graphics _left _top]
    (label jreturn
        (if (or (<= (this :f_width) 0) (<= (this :f_height) 0))
            (do
            (return jreturn)))
        (if (not= (length (this :f_pixels)) (JR/imul (this :f_width) (this :f_height)))
            (do
            (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_width) (this :f_height)) 0))))
            (do
            (Arrays/jm_fill (this :f_pixels) 0)))
        (var _cx (JR/idiv (this :f_width) 2))
        (var _cy (JR/idiv (this :f_height) 2))
        (if (not= (this :f_speed) 0)
            (do
            (JR/invoke this :jm_line _cx _cy (JR/i32 (+ _cx (JR/d2i (* (this :f_radiusX) (math/cos (* (this :f_sweep) (/ math/pi 180))))))) (JR/i32 (+ _cy (JR/d2i (* (this :f_radiusY) (math/sin (* (this :f_sweep) (/ math/pi 180))))))) 0x55bb99)))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (this :f_count))
                (do
            (var _dot (JR/invoke (this :f_dots) :jm_get _i))
            (var _x (JR/i32 (+ _cx (_dot 0))))
            (var _y (JR/i32 (+ _cy (_dot 1))))
            (var _r (_dot 3))
            (if (or (= (_dot 4) 0) (= (_dot 4) 4))
                (do
                (do
                    (var _row (JR/i32 (- _r)))
                    (while (<= (let [jv _row] jv) _r)
                        (do
                    (var _extent (if (= (_dot 4) 4) _r (JR/d2i (math/sqrt (JR/i32 (- (JR/imul _r _r) (JR/imul _row _row)))))))
                    (JR/invoke this :jm_line (JR/i32 (- _x _extent)) (JR/i32 (+ _y _row)) (JR/i32 (+ _x _extent)) (JR/i32 (+ _y _row)) (_dot 2)))
                        (do (set _row (JR/i32 (+ _row 1)))))))
                (do
                (var _sides (if (= (_dot 4) 8) 4 (_dot 4)))
                (var _previousX _x)
                (var _previousY _y)
                (do
                    (var _point 0)
                    (while (<= (let [jv _point] jv) _sides)
                        (do
                    (var _angle (* (+ (_dot 5) (/ (* _point 360.0) _sides)) (/ math/pi 180)))
                    (var _radius (if (and (= _sides 10) (= (% _point 2) 1)) (JR/idiv _r 2) _r))
                    (var _nextX (JR/i32 (+ _x (JR/l2i (JR/javaRound (* _radius (math/cos _angle)) false)))))
                    (var _nextY (JR/i32 (+ _y (JR/l2i (JR/javaRound (* _radius (math/sin _angle)) false)))))
                    (if (> _point 0)
                        (do
                        (JR/invoke this :jm_line _previousX _previousY _nextX _nextY (_dot 2))))
                    (set _previousX _nextX)
                    (set _previousY _nextY))
                        (do (set _point (JR/i32 (+ _point 1)))))))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke _graphics :jm_drawRGB (this :f_pixels) 0 (this :f_width) _left _top (this :f_width) (this :f_height) true))))

(set jproto @{:java-type "GDMinimap" :java-interfaces [] :jm_begin jm_begin :types_jm_begin_14 ["Any" "GDGameLayer" "BOOLEAN" "BOOLEAN" "BOOLEAN" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "INT" "INT" "LONG" ]  :jm_begin_14 jm_begin :jm_focus jm_focus :types_jm_focus_1 ["Any" "BasicArrayList" ]  :jm_focus_1 jm_focus :jm_mark jm_mark :types_jm_mark_6 ["Any" "BasicArrayList" "String" "String" "DOUBLE" "BOOLEAN" "BOOLEAN" ]  :jm_mark_6 jm_mark :jm_finish jm_finish :jm_finish_0 jm_finish :jm_line jm_line :jm_line_5 jm_line :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


