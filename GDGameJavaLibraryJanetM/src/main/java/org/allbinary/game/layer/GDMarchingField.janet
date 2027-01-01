# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)

# Inverse-square samples in scene space. Render and collision share the same threshold contour. 
# Java class GDMarchingField
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_4 nil)
(var jm_setFill nil)
(var jm_fillOpacity nil)
(var jm_setFillColor nil)
(var jm_setFillOpacity nil)
(var jm_threshold nil)
(var jm_cellWidth nil)
(var jm_cellHeight nil)
(var jm_fillOutside nil)
(var jm_setInterpolated nil)
(var jm_setThreshold nil)
(var jm_setFillOutside nil)
(var jm_setCellSize nil)
(var jm_valueAt nil)
(var jm_contains nil)
(var jm_initializeTerritory nil)
(var jm_completion nil)
(var jm_visit nil)
(var jm_flood nil)
(var jm_width nil)
(var jm_height nil)
(var jm_columns nil)
(var jm_rows nil)
(var jm_setGridValue nil)
(var jm_transform nil)
(var jm_clamp nil)
(var jm_combine nil)
(var jm_hill nil)
(var jm_normal nil)
(var jm_merge nil)
(var jm_clear nil)
(var jm_stroke_7 nil)
(var jm_stroke_8 nil)
(var jm_spans nil)
(var jm_draw nil)
(var jm_updateHitboxes nil)
(var jm_hitboxes nil)
(var jm_paintFill nil)
(var jm_paint nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_4 0 0 1 1)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jm_setFill (fn jm_setFill [this _red _green _blue _alpha]
        (set (this :f_fill) (JR/bitOr (JR/bitOr (JR/bitOr (JR/i32 (blshift _alpha 24)) (JR/i32 (blshift _red 16))) (JR/i32 (blshift _green 8))) _blue))
        (set (this :f_pixels) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_width) (this :f_height)) 0)))
        (set (this :f_dirty) true)))
    
(set jm_fillOpacity (fn jm_fillOpacity [this]
        (JR/urshift (this :f_fill) 24)))
    
(set jm_setFillColor (fn jm_setFillColor [this _color]
        (var _next (JR/bitOr (JR/bitAnd (this :f_fill) (JR/i32 0xff000000)) (JR/bitAnd _color 0xffffff)))
        (if (and (not= (this :f_fill) _next) (not= this (jstatic_EMPTY)))
            (do
            (set (this :f_fill) _next)
            (set (this :f_dirty) true)))))
    
(set jm_setFillOpacity (fn jm_setFillOpacity [this _opacity]
        (var _next (JR/bitOr (JR/bitAnd (this :f_fill) 0xffffff) (JR/i32 (blshift (max 0 (min 255 _opacity)) 24))))
        (if (and (not= (this :f_fill) _next) (not= this (jstatic_EMPTY)))
            (do
            (set (this :f_fill) _next)
            (set (this :f_dirty) true)))))
    
(set jm_threshold (fn jm_threshold [this]
        (this :f_threshold)))
    
(set jm_cellWidth (fn jm_cellWidth [this]
        (this :f_cellWidth)))
    
(set jm_cellHeight (fn jm_cellHeight [this]
        (this :f_cellHeight)))
    
(set jm_fillOutside (fn jm_fillOutside [this]
        (this :f_outside)))
    
(set jm_setInterpolated (fn jm_setInterpolated [this _value]
        (set (this :f_interpolated) _value)))
    
(set jm_setThreshold (fn jm_setThreshold [this _threshold]
        (if (and (not= this (jstatic_EMPTY)) (not= (this :f_threshold) _threshold))
            (do
            (set (this :f_threshold) _threshold)
            (set (this :f_dirty) true)
            (set (this :f_hitboxesDirty) true)))))
    
(set jm_setFillOutside (fn jm_setFillOutside [this _value]
        (if (and (not= this (jstatic_EMPTY)) (not= (this :f_outside) _value))
            (do
            (set (this :f_outside) _value)
            (set (this :f_dirty) true)))))
    
(set jm_setCellSize (fn jm_setCellSize [this _width _height]
        (if (or (or (or (or (= this (jstatic_EMPTY)) (< _width 1)) (< _height 1)) (Double/jm_isNaN _width)) (Double/jm_isNaN _height))
            (do
            (break)))
        (if (or (not= _width (this :f_cellWidth)) (not= _height (this :f_cellHeight)))
            (do
            (set (this :f_cellWidth) _width)
            (set (this :f_cellHeight) _height)
            (if (this :f_interpolated)
                (do
                (JR/invoke this :jm_clear)))
            (set (this :f_dirty) true)
            (set (this :f_hitboxesDirty) true)))))
    
(set jm_valueAt (fn jm_valueAt [this _x _y]
    (label jreturn
        (var _column (JR/d2i (math/floor (/ _x (this :f_cellWidth)))))
        (var _row (JR/d2i (math/floor (/ _y (this :f_cellHeight)))))
        (if (or (or (or (< _row 0) (< _column 0)) (>= _row (length (this :f_values)))) (>= _column (length ((this :f_values) 0))))
            (do
            (return jreturn 0)))
        (if (not (this :f_interpolated))
            (do
            (return jreturn (((this :f_values) _row) _column))))
        (if (or (>= (JR/i32 (+ _row 1)) (JR/invoke this :jm_rows)) (>= (JR/i32 (+ _column 1)) (JR/invoke this :jm_columns)))
            (do
            (return jreturn 0)))
        (var _gridX (/ _x (this :f_cellWidth)))
        (var _gridY (/ _y (this :f_cellHeight)))
        (var _weighted 0)
        (var _total 0)
        (do
            (var _v _row)
            (while (<= (let [jv _v] jv) (JR/i32 (+ _row 1)))
                (do
            (do
                (var _u _column)
                (while (<= (let [jv _u] jv) (JR/i32 (+ _column 1)))
                    (do
                (var _distance (JR/math_hypot (- _u _gridX) (- _v _gridY)))
                (if (= _distance 0)
                    (do
                    (return jreturn (((this :f_values) _v) _u))))
                (set _weighted (+ _weighted (/ (((this :f_values) _v) _u) _distance)))
                (set _total (+ _total (/ 1 _distance))))
                    (do (set _u (JR/i32 (+ _u 1)))))))
                (do (set _v (JR/i32 (+ _v 1))))))
        (return jreturn (/ _weighted _total)))))
    
(set jm_contains (fn jm_contains [this _x _y]
        (if (and (this :f_interpolated) (this :f_outside))
            (do
            (break (< (JR/invoke this :jm_valueAt _x _y) (this :f_threshold)))))
        (break (> (JR/invoke this :jm_valueAt _x _y) (this :f_threshold)))))
    
(set jm_initializeTerritory (fn jm_initializeTerritory [this _border]
        (if (= this (jstatic_EMPTY))
            (do
            (break)))
        (set (this :f_territoryBorder) _border)
        (JR/invoke this :jm_clear)
        (JR/invoke this :jm_stroke 0 0 (this :f_width) 0 _border 1.5 false)
        (JR/invoke this :jm_stroke (this :f_width) 0 (this :f_width) (this :f_height) _border 1.5 false)
        (JR/invoke this :jm_stroke (this :f_width) (this :f_height) 0 (this :f_height) _border 1.5 false)
        (JR/invoke this :jm_stroke 0 (this :f_height) 0 0 _border 1.5 false)
        (JR/invoke this :jm_draw)
        (JR/invoke this :jm_updateHitboxes)))
    
(set jm_completion (fn jm_completion [this]
        (var _start (* (this :f_territoryBorder) 1.5))
        (var _strideX (/ (- (this :f_width) (* 2 _start)) 9))
        (var _strideY (/ (- (this :f_height) (* 2 _start)) 9))
        (var _count 0)
        (do
            (var _y 0)
            (while (< (let [jv _y] jv) 10)
                (do
            (do
                (var _x 0)
                (while (< (let [jv _x] jv) 10)
                    (do
                (if (> (JR/invoke this :jm_valueAt (+ _start (* _x _strideX)) (+ _start (* _y _strideY))) 1)
                    (do
                    (set _count (JR/i32 (+ _count 1))))))
                    (do (set _x (JR/i32 (+ _x 1)))))))
                (do (set _y (JR/i32 (+ _y 1))))))
        _count))
    
(set jm_visit (fn jm_visit [this _x _y _threshold _fillValue _erase _count]
        (if (or (or (or (< _x 0) (>= _x (JR/invoke this :jm_columns))) (< _y 0)) (>= _y (JR/invoke this :jm_rows)))
            (do
            (break _count)))
        (var _old (((this :f_values) _y) _x))
        (if (or (= _old _fillValue) (if _erase (<= _old _threshold) (>= _old _threshold)))
            (do
            (break _count)))
        (set (((this :f_values) _y) _x) _fillValue)
        (set ((this :f_floodQueue) _count) (JR/i32 (+ (JR/imul _y (JR/invoke this :jm_columns)) _x)))
        (break (JR/i32 (+ _count 1)))))
    
(set jm_flood (fn jm_flood [this _originX _originY _limit _thickness _cappingRatio _erase]
    (label jreturn
        (if (= this (jstatic_EMPTY))
            (do
            (return jreturn)))
        (var _columns (JR/invoke this :jm_columns))
        (var _rows (JR/invoke this :jm_rows))
        (if (< (length (this :f_floodQueue)) (JR/imul _rows _columns))
            (do
            (set (this :f_floodQueue) (JR/tagArray "I" (array/new-filled (JR/imul _rows _columns) 0)))))
        (var _radius (/ _thickness (this :f_cellWidth)))
        (var _fillValue (if _erase 0 (max _limit (* (* (* _radius _radius) 1024) 1024))))
        (var _count (JR/invoke this :jm_visit (JR/l2i (JR/javaRound (/ _originX (this :f_cellWidth)) false)) (JR/l2i (JR/javaRound (/ _originY (this :f_cellHeight)) false)) _limit _fillValue _erase 0))
        (if (= _count 0)
            (do
            (return jreturn)))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) _count)
                (do
            (var _x (JR/irem ((this :f_floodQueue) _i) _columns))
            (var _y (JR/idiv ((this :f_floodQueue) _i) _columns))
            (set _count (JR/invoke this :jm_visit (JR/i32 (- _x 1)) _y _limit _fillValue _erase _count))
            (set _count (JR/invoke this :jm_visit (JR/i32 (+ _x 1)) _y _limit _fillValue _erase _count))
            (set _count (JR/invoke this :jm_visit _x (JR/i32 (- _y 1)) _limit _fillValue _erase _count))
            (set _count (JR/invoke this :jm_visit _x (JR/i32 (+ _y 1)) _limit _fillValue _erase _count)))
                (do (set _i (JR/i32 (+ _i 1))))))
        (if (and (> _cappingRatio 0) (> _thickness 0))
            (do
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) _count)
                    (do
                (var _x (JR/irem ((this :f_floodQueue) _i) _columns))
                (var _y (JR/idiv ((this :f_floodQueue) _i) _columns))
                (if (or (or (or (and (> _x 0) (not= (((this :f_values) _y) (JR/i32 (- _x 1))) _fillValue)) (and (< (JR/i32 (+ _x 1)) _columns) (not= (((this :f_values) _y) (JR/i32 (+ _x 1))) _fillValue))) (and (> _y 0) (not= (((this :f_values) (JR/i32 (- _y 1))) _x) _fillValue))) (and (< (JR/i32 (+ _y 1)) _rows) (not= (((this :f_values) (JR/i32 (+ _y 1))) _x) _fillValue)))
                    (do
                    (JR/invoke this :jm_stroke (* _x (this :f_cellWidth)) (* _y (this :f_cellHeight)) (* _x (this :f_cellWidth)) (* _y (this :f_cellHeight)) _thickness _cappingRatio _erase)
                    (set (((this :f_values) _y) _x) _fillValue))))
                    (do (set _i (JR/i32 (+ _i 1))))))))
        (set (this :f_dirty) true)
        (set (this :f_hitboxesDirty) true))))
    
(set jm_width (fn jm_width [this]
        (this :f_width)))
    
(set jm_height (fn jm_height [this]
        (this :f_height)))
    
(set jm_columns (fn jm_columns [this]
        (length ((this :f_values) 0))))
    
(set jm_rows (fn jm_rows [this]
        (length (this :f_values))))
    
(set jm_setGridValue (fn jm_setGridValue [this _column _row _value]
        (if (or (or (or (or (= this (jstatic_EMPTY)) (< _column 0)) (< _row 0)) (>= _column (JR/invoke this :jm_columns))) (>= _row (JR/invoke this :jm_rows)))
            (do
            (break)))
        (if (not= (((this :f_values) _row) _column) _value)
            (do
            (set (((this :f_values) _row) _column) _value)
            (set (this :f_dirty) true)
            (set (this :f_hitboxesDirty) true)))))
    
(set jm_transform (fn jm_transform [this _coefficient _offset]
    (label jreturn
        (if (= this (jstatic_EMPTY))
            (do
            (return jreturn)))
        (do (def jeach (JR/iterableValues (this :f_values))) (var jindex 0)
            (while (< jindex (length jeach)) (var _row (jeach jindex)) (++ jindex)
                (do
            (do
                (var _x 0)
                (while (< (let [jv _x] jv) (length _row))
                    (do
                (set (_row _x) (if (= _coefficient 0) _offset (+ (* _coefficient (_row _x)) _offset))))
                    (do (set _x (JR/i32 (+ _x 1)))))))))
        (set (this :f_dirty) true)
        (set (this :f_hitboxesDirty) true))))
    
(set jm_clamp (fn jm_clamp [this _minimum _maximum]
    (label jreturn
        (if (= this (jstatic_EMPTY))
            (do
            (return jreturn)))
        (do (def jeach (JR/iterableValues (this :f_values))) (var jindex 0)
            (while (< jindex (length jeach)) (var _row (jeach jindex)) (++ jindex)
                (do
            (do
                (var _x 0)
                (while (< (let [jv _x] jv) (length _row))
                    (do
                (set (_row _x) (max _minimum (min _maximum (_row _x)))))
                    (do (set _x (JR/i32 (+ _x 1)))))))))
        (set (this :f_dirty) true)
        (set (this :f_hitboxesDirty) true))))
    
(set jm_combine (fn jm_combine [_old _value _operation]
    (label jreturn
        (do (def jswitch _operation)
            (cond
                (or (= jswitch "Addition")) (do
                (return jreturn (+ _old _value)))
                (or (= jswitch "Subtraction")) (do
                (return jreturn (- _old _value)))
                (or (= jswitch "Multiplication")) (do
                (return jreturn (* _old _value)))
                (or (= jswitch "Minimum")) (do
                (return jreturn (min _old _value)))
                (do
                (return jreturn (max _old _value))))))))
    
(set jm_hill (fn jm_hill [this _centerX _centerY _height _radius _opacity _cappingRatio _operation]
    (label jreturn
        (if (or (= this (jstatic_EMPTY)) (<= _radius 0))
            (do
            (return jreturn)))
        (var _peak (max 1 _height))
        (var _scale (/ (* (* (math/log _peak) (this :f_cellWidth)) (this :f_cellWidth)) (* _radius _radius)))
        (var _reach (* _radius _cappingRatio))
        (var _firstX (max 0 (JR/d2i (math/floor (/ (- _centerX _reach) (this :f_cellWidth))))))
        (var _lastX (min (JR/i32 (- (JR/invoke this :jm_columns) 1)) (JR/d2i (math/ceil (/ (+ _centerX _reach) (this :f_cellWidth))))))
        (var _firstY (max 0 (JR/d2i (math/floor (/ (- _centerY _reach) (this :f_cellHeight))))))
        (var _lastY (min (JR/i32 (- (JR/invoke this :jm_rows) 1)) (JR/d2i (math/ceil (/ (+ _centerY _reach) (this :f_cellHeight))))))
        (do
            (var _y _firstY)
            (while (<= (let [jv _y] jv) _lastY)
                (do
            (var _dy (- _y (/ _centerY (this :f_cellHeight))))
            (do
                (var _x _firstX)
                (while (<= (let [jv _x] jv) _lastX)
                    (do
                (var _dx (- _x (/ _centerX (this :f_cellWidth))))
                (var _distanceSquared (max (/ 1.0 (JR/i32 (* 1024 1024))) (+ (* _dx _dx) (* _dy _dy))))
                (var _strength (* (* _opacity _peak) (math/exp (* (- _distanceSquared) _scale))))
                (JR/invoke this :jm_setGridValue _x _y (jm_combine (((this :f_values) _y) _x) _strength _operation)))
                    (do (set _x (JR/i32 (+ _x 1)))))))
                (do (set _y (JR/i32 (+ _y 1)))))))))
    
(set jm_normal (fn jm_normal [this _pointX _pointY _component]
    (label jreturn
        (if (or (or (or (< _pointX 0) (< _pointY 0)) (> _pointX (this :f_width))) (> _pointY (this :f_height)))
            (do
            (return jreturn 0)))
        (if (or (< (JR/invoke this :jm_rows) 3) (< (JR/invoke this :jm_columns) 3))
            (do
            (return jreturn (if (= _component 2) 1 0))))
        (var _gridX (max 1 (min (JR/i32 (- (JR/invoke this :jm_columns) 2)) (/ _pointX (this :f_cellWidth)))))
        (var _gridY (max 1 (min (JR/i32 (- (JR/invoke this :jm_rows) 2)) (/ _pointY (this :f_cellHeight)))))
        (var _column (JR/d2i _gridX))
        (var _row (JR/d2i _gridY))
        (var _nx 0)
        (var _ny 0)
        (var _nz 0)
        (do
            (var _y _row)
            (while (<= (let [jv _y] jv) (math/ceil _gridY))
                (do
            (do
                (var _x _column)
                (while (<= (let [jv _x] jv) (math/ceil _gridX))
                    (do
                (var _z (((this :f_values) _y) _x))
                (var _left (- (((this :f_values) _y) (JR/i32 (- _x 1))) _z))
                (var _right (- (((this :f_values) _y) (JR/i32 (+ _x 1))) _z))
                (var _top (- (((this :f_values) (JR/i32 (- _y 1))) _x) _z))
                (var _bottom (- (((this :f_values) (JR/i32 (+ _y 1))) _x) _z))
                (var _l (/ 1 (JR/math_hypot 1 _left)))
                (var _r (/ 1 (JR/math_hypot 1 _right)))
                (var _t (/ 1 (JR/math_hypot 1 _top)))
                (var _b (/ 1 (JR/math_hypot 1 _bottom)))
                (var _distance (JR/math_hypot (- _gridX _x) (- _gridY _y)))
                (var _weight (if (= _distance 0) 1 (/ 1 _distance)))
                (set _nx (+ _nx (* (* (- (* _left _l) (* _right _r)) (+ _t _b)) _weight)))
                (set _ny (+ _ny (* (* (- (* _top _t) (* _bottom _b)) (+ _l _r)) _weight)))
                (set _nz (+ _nz (* (* (+ _l _r) (+ _t _b)) _weight))))
                    (do (set _x (JR/i32 (+ _x 1)))))))
                (do (set _y (JR/i32 (+ _y 1))))))
        (var _length (math/sqrt (+ (+ (* _nx _nx) (* _ny _ny)) (* _nz _nz))))
        (if (= _length 0)
            (do
            (return jreturn (if (= _component 2) 1 0))))
        (return jreturn (/ (if (= _component 0) _nx (if (= _component 1) _ny _nz)) _length)))))
    
(set jm_merge (fn jm_merge [this _source _operation]
    (label jreturn
        (if (or (= this (jstatic_EMPTY)) (= _source (jstatic_EMPTY)))
            (do
            (return jreturn)))
        (var _rows (min (length (this :f_values)) (length (_source :f_values))))
        (var _columns (min (length ((this :f_values) 0)) (length ((_source :f_values) 0))))
        (do
            (var _row 0)
            (while (< (let [jv _row] jv) _rows)
                (do
            (var _output ((this :f_values) _row))
            (var _input ((_source :f_values) _row))
            (do
                (var _column 0)
                (while (< (let [jv _column] jv) _columns)
                    (do
                (var _old (_output _column))
                (var _value (_input _column))
                (set (_output _column) (jm_combine _old _value _operation))
                (if (not= (_output _column) _old)
                    (do
                    (set (this :f_dirty) true)
                    (set (this :f_hitboxesDirty) true))))
                    (do (set _column (JR/i32 (+ _column 1)))))))
                (do (set _row (JR/i32 (+ _row 1)))))))))
    
(set jm_clear (fn jm_clear [this]
        (var _columns (JR/i32 (+ 1 (JR/d2i (math/ceil (/ (this :f_width) (this :f_cellWidth)))))))
        (var _rows (JR/i32 (+ 1 (JR/d2i (math/ceil (/ (this :f_height) (this :f_cellHeight)))))))
        (if (or (not= (length (this :f_values)) _rows) (not= (length ((this :f_values) 0)) _columns))
            (do
            (set (this :f_values) (seq [jindex1 :range [0 _rows]] (array/new-filled _columns 0.0))))
            (do
            (do (def jeach (JR/iterableValues (this :f_values))) (var jindex 0)
                (while (< jindex (length jeach)) (var _row (jeach jindex)) (++ jindex)
                    (do
                (Arrays/jm_fill _row 0.0))))))
        (set (this :f_dirty) true)
        (set (this :f_hitboxesDirty) true)))
    
(set jnew_4 (fn jnew_4 [_width _height _cellWidth _cellHeight]
    (var this (JR/constructorTable @{:jclass "GDMarchingField" :jname "org.allbinary.game.layer.GDMarchingField" :f_cellWidth 0.0 :f_cellHeight 0.0 :f_threshold 0.0 :f_outside false :f_interpolated false :f_territoryBorder 0.0 :f_values nil :f_width 0 :f_height 0 :f_runs nil :f_bounds nil :f_dirty false :f_hitboxesDirty false :f_pixels nil :f_fill 0 :f_firstRow 0 :f_lastRow 0 :f_floodQueue nil} jproto))
    
    
    (put this :f_threshold 1)
    
    
    (put this :f_territoryBorder 19)
    
    
    
    (put this :f_runs (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_bounds (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    (put this :f_pixels (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
    (put this :f_floodQueue (JR/tagArray "I" (array/new-filled 0 0)))
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_cellWidth) (max 1 _cellWidth))
        (set (this :f_cellHeight) (max 1 _cellHeight))
        (set (this :f_values) (seq [jindex1 :range [0 (JR/i32 (+ 1 (JR/d2i (math/ceil (/ _height (this :f_cellHeight))))))]] (array/new-filled (JR/i32 (+ 1 (JR/d2i (math/ceil (/ _width (this :f_cellWidth)))))) 0.0)))
    this))
    
(set jm_stroke_7 (fn jm_stroke_7 [this _startX _startY _endX _endY _radius _cap _erase]
        (JR/invoke this :jm_stroke _startX _startY _endX _endY _radius _cap _erase false)))
    
(set jm_stroke_8 (fn jm_stroke_8 [this _startX _startY _endX _endY _radius _cap _erase _additive]
    (label jreturn
        (if (or (<= _radius 0) (= this (jstatic_EMPTY)))
            (do
            (return jreturn)))
        (var _dx (- _endX _startX))
        (var _dy (- _endY _startY))
        (var _length2 (+ (* _dx _dx) (* _dy _dy)))
        (var _r2 (* _radius _radius))
        (var _reach (if (<= _cap 0) (Double/jstatic_POSITIVE_INFINITY) (* _cap _radius)))
        (var _firstX (max 0 (JR/d2i (math/ceil (/ (- (min _startX _endX) _reach) (this :f_cellWidth))))))
        (var _lastX (min (JR/i32 (- (length ((this :f_values) 0)) 1)) (JR/d2i (math/floor (/ (+ (max _startX _endX) _reach) (this :f_cellWidth))))))
        (var _firstY (max 0 (JR/d2i (math/ceil (/ (- (min _startY _endY) _reach) (this :f_cellHeight))))))
        (var _lastY (min (JR/i32 (- (length (this :f_values)) 1)) (JR/d2i (math/floor (/ (+ (max _startY _endY) _reach) (this :f_cellHeight))))))
        (do
            (var _row _firstY)
            (while (<= (let [jv _row] jv) _lastY)
                (do
            (var _y (- (* _row (this :f_cellHeight)) _startY))
            (do
                (var _col _firstX)
                (while (<= (let [jv _col] jv) _lastX)
                    (while true
                (var _x (- (* _col (this :f_cellWidth)) _startX))
                (var _t (if (= _length2 0) 0 (max 0 (min 1 (/ (+ (* _x _dx) (* _y _dy)) _length2)))))
                (var _a (- _x (* _t _dx)))
                (var _b (- _y (* _t _dy)))
                (var _d2 (+ (* _a _a) (* _b _b)))
                (if (and (> _cap 0) (> _d2 (* (* _cap _cap) _r2)))
                    (do
                    (break)))
                (var _old (((this :f_values) _row) _col))
                (var _strength (/ _r2 (max _d2 0.000001)))
                (var _value (if _erase (min _old (/ _d2 _r2)) (if _additive (+ _old _strength) (max _old _strength))))
                (if (not= _old _value)
                    (do
                    (set (((this :f_values) _row) _col) _value)
                    (set (this :f_dirty) true)
                    (set (this :f_hitboxesDirty) true))) (break))
                    (do (set _col (JR/i32 (+ _col 1)))))))
                (do (set _row (JR/i32 (+ _row 1)))))))))
    
(set jm_spans (fn jm_spans [this _vertical]
        (var _across (if _vertical (this :f_height) (this :f_width)))
        (var _along (if _vertical (this :f_width) (this :f_height)))
        (var _step (if _vertical (this :f_cellHeight) (this :f_cellWidth)))
        (var _stride (if _vertical (this :f_cellWidth) (this :f_cellHeight)))
        (var _axis (if _vertical 1 0))
        (var _cells (JR/i32 (- (if _vertical (length (this :f_values)) (length ((this :f_values) 0))) 1)))
        (var _strips (JR/i32 (- (if _vertical (length ((this :f_values) 0)) (length (this :f_values))) 1)))
        (var _inverse (and (not _vertical) (this :f_outside)))
        (var _result (JR/tagArray "I" (array/new-filled 128 0)))
        (var _size 0)
        (do
            (var _offset 0)
            (var jbreak false)
            (while (and (not jbreak) (< (let [jv _offset] jv) _along))
                (while true
            (var _index (JR/d2i (/ _offset _stride)))
            (if (>= _index _strips)
                (do
                (do (set jbreak true) (break))))
            (var _fraction (min 1 (/ (+ (% _offset _stride) 0.5) _stride)))
            (var _start (JR/i32 (- 1)))
            (var _previous 0)
            (var _wasInside false)
            (do
                (var _i 0)
                (while (<= (let [jv _i] jv) _cells)
                    (while true
                (var _lo (if _vertical (((this :f_values) _i) _index) (((this :f_values) _index) _i)))
                (var _hi (if _vertical (((this :f_values) _i) (JR/i32 (+ _index 1))) (((this :f_values) (JR/i32 (+ _index 1))) _i)))
                (var _value (+ _lo (* (- _hi _lo) _fraction)))
                (var _inside (not= _inverse (>= _value (this :f_threshold))))
                (if (or (not= _inside _wasInside) (and _inside (= _i _cells)))
                    (do
                    (var _edge 0)
                    (if (and _inside _wasInside)
                        (do
                        (set _edge _across))
                        (if (= _i 0)
                        (do
                        (set _edge 0))
                        (do
                        (set _edge (min _across (JR/l2i (JR/javaRound (* (+ (JR/i32 (- _i 1)) (/ (- (this :f_threshold) _previous) (- _value _previous))) _step) false)))))))
                    (if (and _inside (not _wasInside))
                        (do
                        (set _start _edge)))
                    (set _wasInside _inside)
                    (if (or (not _inside) (= _i _cells))
                        (do
                        (if (> (JR/i32 (+ _size 4)) (length _result))
                            (do
                            (set _result (Arrays/jm_copyOf _result (JR/i32 (* (length _result) 2))))))
                        (var _end (if _inside _across _edge))
                        (var _thickness (min 2 (JR/i32 (- _along _offset))))
                        (if (= _end _start)
                            (do
                            (set _previous _value)
                            (break)))
                        (if (and (and (and (>= _size 4) (= (_result (JR/i32 (+ (JR/i32 (- _size 4)) _axis))) _start)) (= (_result (JR/i32 (+ (JR/i32 (- _size 2)) _axis))) (JR/i32 (- _end _start)))) (= (JR/i32 (+ (_result (JR/i32 (- (JR/i32 (- _size 3)) _axis))) (_result (JR/i32 (- (JR/i32 (- _size 1)) _axis))))) _offset))
                            (do
                            (set (_result (JR/i32 (- (JR/i32 (- _size 1)) _axis))) (JR/i32 (+ (_result (JR/i32 (- (JR/i32 (- _size 1)) _axis))) _thickness)))
                            (set _previous _value)
                            (break)))
                        (set (_result (do (def jold _size) (set _size (JR/i32 (+ _size 1))) jold)) (if _vertical _offset _start))
                        (set (_result (do (def jold _size) (set _size (JR/i32 (+ _size 1))) jold)) (if _vertical _start _offset))
                        (set (_result (do (def jold _size) (set _size (JR/i32 (+ _size 1))) jold)) (if _vertical _thickness (JR/i32 (- _end _start))))
                        (set (_result (do (def jold _size) (set _size (JR/i32 (+ _size 1))) jold)) (if _vertical (JR/i32 (- _end _start)) _thickness))))))
                (set _previous _value) (break))
                    (do (set _i (JR/i32 (+ _i 1)))))) (break))
                (unless jbreak (set _offset (JR/i32 (+ _offset 2))))))
        (Arrays/jm_copyOf _result _size)))
    
(set jm_draw (fn jm_draw [this]
        (if (this :f_dirty)
            (do
            (set (this :f_runs) (JR/invoke this :jm_spans false))
            (if (> (length (this :f_pixels)) 0)
                (do
                (Arrays/jm_fill (this :f_pixels) 0)
                (set (this :f_firstRow) (this :f_height))
                (set (this :f_lastRow) 0)
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (length (this :f_runs)))
                        (do
                    (var _top ((this :f_runs) (JR/i32 (+ _i 1))))
                    (var _bottom (JR/i32 (+ _top ((this :f_runs) (JR/i32 (+ _i 3))))))
                    (set (this :f_firstRow) (min (this :f_firstRow) _top))
                    (set (this :f_lastRow) (max (this :f_lastRow) _bottom))
                    (do
                        (var _y _top)
                        (while (< (let [jv _y] jv) _bottom)
                            (do
                        (var _start (JR/i32 (+ (JR/imul (this :f_width) _y) ((this :f_runs) _i))))
                        (Arrays/jm_fill (this :f_pixels) _start (JR/i32 (+ _start ((this :f_runs) (JR/i32 (+ _i 2))))) (this :f_fill)))
                            (do (set _y (JR/i32 (+ _y 1)))))))
                        (do (set _i (JR/i32 (+ _i 4))))))))
            (set (this :f_dirty) false)))))
    
(set jm_updateHitboxes (fn jm_updateHitboxes [this]
        (if (this :f_hitboxesDirty)
            (do
            (set (this :f_bounds) (JR/invoke this :jm_spans true))
            (set (this :f_hitboxesDirty) false)))))
    
(set jm_hitboxes (fn jm_hitboxes [this]
        (this :f_bounds)))
    
(set jm_paintFill (fn jm_paintFill [this _graphics]
        (if (> (this :f_lastRow) (this :f_firstRow))
            (do
            (JR/invoke _graphics :jm_drawRGB (this :f_pixels) (JR/imul (this :f_firstRow) (this :f_width)) (this :f_width) 0 (this :f_firstRow) (this :f_width) (JR/i32 (- (this :f_lastRow) (this :f_firstRow))) true)))))
    
(set jm_paint (fn jm_paint [this _graphics _image _x _y]
        (var _spans (this :f_runs))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length _spans))
                (do
            (JR/invoke _image :jm_region _graphics _x _y (_spans _i) (_spans (JR/i32 (+ _i 1))) (_spans (JR/i32 (+ _i 2))) (_spans (JR/i32 (+ _i 3)))))
                (do (set _i (JR/i32 (+ _i 4))))))))

(set jproto @{:java-type "GDMarchingField" :java-interfaces [] :jm_setFill jm_setFill :jm_setFill_4 jm_setFill :jm_fillOpacity jm_fillOpacity :jm_fillOpacity_0 jm_fillOpacity :jm_setFillColor jm_setFillColor :jm_setFillColor_1 jm_setFillColor :jm_setFillOpacity jm_setFillOpacity :jm_setFillOpacity_1 jm_setFillOpacity :jm_threshold jm_threshold :jm_threshold_0 jm_threshold :jm_cellWidth jm_cellWidth :jm_cellWidth_0 jm_cellWidth :jm_cellHeight jm_cellHeight :jm_cellHeight_0 jm_cellHeight :jm_fillOutside jm_fillOutside :jm_fillOutside_0 jm_fillOutside :jm_setInterpolated jm_setInterpolated :jm_setInterpolated_1 jm_setInterpolated :jm_setThreshold jm_setThreshold :jm_setThreshold_1 jm_setThreshold :jm_setFillOutside jm_setFillOutside :jm_setFillOutside_1 jm_setFillOutside :jm_setCellSize jm_setCellSize :jm_setCellSize_2 jm_setCellSize :jm_valueAt jm_valueAt :jm_valueAt_2 jm_valueAt :jm_contains jm_contains :jm_contains_2 jm_contains :jm_initializeTerritory jm_initializeTerritory :jm_initializeTerritory_1 jm_initializeTerritory :jm_completion jm_completion :jm_completion_0 jm_completion :jm_visit jm_visit :jm_visit_6 jm_visit :jm_flood jm_flood :jm_flood_6 jm_flood :jm_width jm_width :jm_width_0 jm_width :jm_height jm_height :jm_height_0 jm_height :jm_columns jm_columns :jm_columns_0 jm_columns :jm_rows jm_rows :jm_rows_0 jm_rows :jm_setGridValue jm_setGridValue :jm_setGridValue_3 jm_setGridValue :jm_transform jm_transform :jm_transform_2 jm_transform :jm_clamp jm_clamp :jm_clamp_2 jm_clamp :jm_hill jm_hill :types_jm_hill_7 ["Any" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "String" ]  :jm_hill_7 jm_hill :jm_normal jm_normal :jm_normal_3 jm_normal :jm_merge jm_merge :types_jm_merge_2 ["Any" "GDMarchingField" "String" ]  :jm_merge_2 jm_merge :jm_clear jm_clear :jm_clear_0 jm_clear :jm_stroke_7 jm_stroke_7 :jm_stroke_8 jm_stroke_8 :jm_spans jm_spans :jm_spans_1 jm_spans :jm_draw jm_draw :jm_draw_0 jm_draw :jm_updateHitboxes jm_updateHitboxes :jm_updateHitboxes_0 jm_updateHitboxes :jm_hitboxes jm_hitboxes :jm_hitboxes_0 jm_hitboxes :jm_paintFill jm_paintFill :types_jm_paintFill_1 ["Any" "Graphics" ]  :jm_paintFill_1 jm_paintFill :jm_paint jm_paint :types_jm_paint_4 ["Any" "Graphics" "GDWorldImage" "INT" "INT" ]  :jm_paint_4 jm_paint})


