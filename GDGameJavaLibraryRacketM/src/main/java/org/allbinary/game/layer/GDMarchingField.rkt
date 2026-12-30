#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/Arrays.rkt"
  "../../../../java/lang/Double.rkt")
(provide (all-defined-out))

; Inverse-square samples in scene space. Render and collision share the same threshold contour. 
(define GDMarchingField%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDMarchingField")
    (field [f_cellWidth 0.0])
    (field [f_cellHeight 0.0])
    (field [f_threshold 0.0])
    (field [f_outside #f])
    (field [f_interpolated #f])
    (field [f_territoryBorder 0.0])
    (field [f_values JR.null])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_runs JR.null])
    (field [f_bounds JR.null])
    (field [f_dirty #f])
    (field [f_hitboxesDirty #f])
    (field [f_pixels JR.null])
    (field [f_fill 0])
    (field [f_firstRow 0])
    (field [f_lastRow 0])
    (field [f_floodQueue JR.null])
    (define/public (jm_setFill_4 _red _green _blue _alpha)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_fill this (bitwise-ior (bitwise-ior (bitwise-ior (JR.i32 (arithmetic-shift _alpha (bitwise-and 24 31))) (JR.i32 (arithmetic-shift _red (bitwise-and 16 31)))) (JR.i32 (arithmetic-shift _green (bitwise-and 8 31)))) _blue))
        (JR.set-field! f_pixels this (JR.newTypedArray #\I 0 (JR.i32 (* (JR.get-field f_width this) (JR.get-field f_height this)))))
        (JR.set-field! f_dirty this #t))))
    (define/public (jm_fillOpacity_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.urshift (JR.get-field f_fill this) 24)))))
    (define/public (jm_setFillColor_1 _color)
    (let ([_next JR.null])
      (let/ec jreturn
        (set! _next (bitwise-ior (bitwise-and (JR.get-field f_fill this) (JR.i32 #xff000000)) (bitwise-and _color #xffffff)))
        (when (and (not (= (JR.get-field f_fill this) _next)) (not (eq? this (GDMarchingField.jstatic_EMPTY))))
            (begin
            (JR.set-field! f_fill this _next)
            (JR.set-field! f_dirty this #t))))))
    (define/public (jm_setFillOpacity_1 _opacity)
    (let ([_next JR.null])
      (let/ec jreturn
        (set! _next (bitwise-ior (bitwise-and (JR.get-field f_fill this) #xffffff) (JR.i32 (arithmetic-shift (max 0 (min 255 _opacity)) (bitwise-and 24 31)))))
        (when (and (not (= (JR.get-field f_fill this) _next)) (not (eq? this (GDMarchingField.jstatic_EMPTY))))
            (begin
            (JR.set-field! f_fill this _next)
            (JR.set-field! f_dirty this #t))))))
    (define/public (jm_threshold_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_threshold this)))))
    (define/public (jm_cellWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cellWidth this)))))
    (define/public (jm_cellHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cellHeight this)))))
    (define/public (jm_fillOutside_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_outside this)))))
    (define/public (jm_setInterpolated_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_interpolated this _value))))
    (define/public (jm_setThreshold_1 _threshold)
    (let ()
      (let/ec jreturn
        (when (and (not (eq? this (GDMarchingField.jstatic_EMPTY))) (not (= (JR.get-field f_threshold this) _threshold)))
            (begin
            (JR.set-field! f_threshold this _threshold)
            (JR.set-field! f_dirty this #t)
            (JR.set-field! f_hitboxesDirty this #t))))))
    (define/public (jm_setFillOutside_1 _value)
    (let ()
      (let/ec jreturn
        (when (and (not (eq? this (GDMarchingField.jstatic_EMPTY))) (not (eq? (JR.get-field f_outside this) _value)))
            (begin
            (JR.set-field! f_outside this _value)
            (JR.set-field! f_dirty this #t))))))
    (define/public (jm_setCellSize_2 _width _height)
    (let ()
      (let/ec jreturn
        (when (or (or (or (or (eq? this (GDMarchingField.jstatic_EMPTY)) (< _width 1.0)) (< _height 1.0)) (Double.jm_isNaN_1 _width)) (Double.jm_isNaN_1 _height))
            (begin
            (jreturn (void))))
        (when (or (not (= _width (JR.get-field f_cellWidth this))) (not (= _height (JR.get-field f_cellHeight this))))
            (begin
            (JR.set-field! f_cellWidth this _width)
            (JR.set-field! f_cellHeight this _height)
            (when (JR.get-field f_interpolated this)
                (begin
                (JR.send this jm_clear_0)))
            (JR.set-field! f_dirty this #t)
            (JR.set-field! f_hitboxesDirty this #t))))))
    (define/public (jm_valueAt_2 _x _y)
    (let ([_column JR.null][_row JR.null][_gridX JR.null][_gridY JR.null][_weighted JR.null][_total JR.null][_distance JR.null][_u JR.null][_v JR.null])
      (let/ec jreturn
        (set! _column (JR.castIntegral 'INT (floor (JR.fdiv _x (JR.get-field f_cellWidth this)))))
        (set! _row (JR.castIntegral 'INT (floor (JR.fdiv _y (JR.get-field f_cellHeight this)))))
        (when (or (or (or (< _row 0) (< _column 0)) (>= _row (JR.length (JR.get-field f_values this)))) (>= _column (JR.length (vector-ref (JR.get-field f_values this) 0))))
            (begin
            (jreturn 0.0)))
        (when (not (JR.get-field f_interpolated this))
            (begin
            (jreturn (vector-ref (vector-ref (JR.get-field f_values this) _row) _column))))
        (when (or (>= (JR.i32 (+ _row 1)) (JR.send this jm_rows_0)) (>= (JR.i32 (+ _column 1)) (JR.send this jm_columns_0)))
            (begin
            (jreturn 0.0)))
        (set! _gridX (JR.fdiv _x (JR.get-field f_cellWidth this)))
        (set! _gridY (JR.fdiv _y (JR.get-field f_cellHeight this)))
        (set! _weighted 0.0)
        (set! _total 0.0)
        (begin
            (set! _v _row)
            (let/ec jbreak (let jloop () (when (<= _v (JR.i32 (+ _row 1)))
                (let/ec jcontinue
            (begin
                (set! _u _column)
                (let/ec jbreak (let jloop () (when (<= _u (JR.i32 (+ _column 1)))
                    (let/ec jcontinue
                (set! _distance (hypot (- (JR.toDouble _u) _gridX) (- (JR.toDouble _v) _gridY)))
                (when (= _distance 0.0)
                    (begin
                    (jreturn (vector-ref (vector-ref (JR.get-field f_values this) _v) _u))))
                (set! _weighted (+ _weighted (JR.fdiv (vector-ref (vector-ref (JR.get-field f_values this) _v) _u) _distance)))
                (set! _total (+ _total (JR.fdiv 1.0 _distance))))
                    (set! _u (JR.i32 (+ _u 1))) (jloop))))))
                (set! _v (JR.i32 (+ _v 1))) (jloop)))))
        (jreturn (JR.fdiv _weighted _total)))))
    (define/public (jm_contains_2 _x _y)
    (let ()
      (let/ec jreturn
        (when (and (JR.get-field f_interpolated this) (JR.get-field f_outside this))
            (begin
            (jreturn (< (JR.send this jm_valueAt_2 _x _y) (JR.get-field f_threshold this)))))
        (jreturn (> (JR.send this jm_valueAt_2 _x _y) (JR.get-field f_threshold this))))))
    (define/public (jm_initializeTerritory_1 _border)
    (let ()
      (let/ec jreturn
        (when (eq? this (GDMarchingField.jstatic_EMPTY))
            (begin
            (jreturn (void))))
        (JR.set-field! f_territoryBorder this _border)
        (JR.send this jm_clear_0)
        (JR.send this jm_stroke_7 0 0 (JR.get-field f_width this) 0 _border 1.5 #f)
        (JR.send this jm_stroke_7 (JR.get-field f_width this) 0 (JR.get-field f_width this) (JR.get-field f_height this) _border 1.5 #f)
        (JR.send this jm_stroke_7 (JR.get-field f_width this) (JR.get-field f_height this) 0 (JR.get-field f_height this) _border 1.5 #f)
        (JR.send this jm_stroke_7 0 (JR.get-field f_height this) 0 0 _border 1.5 #f)
        (JR.send this jm_draw_0)
        (JR.send this jm_updateHitboxes_0))))
    (define/public (jm_completion_0)
    (let ([_start JR.null][_strideX JR.null][_strideY JR.null][_count JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _start (* (JR.get-field f_territoryBorder this) 1.5))
        (set! _strideX (/ (- (JR.toDouble (JR.get-field f_width this)) (* 2.0 _start)) 9.0))
        (set! _strideY (/ (- (JR.toDouble (JR.get-field f_height this)) (* 2.0 _start)) 9.0))
        (set! _count 0)
        (begin
            (set! _y 0)
            (let/ec jbreak (let jloop () (when (< _y 10)
                (let/ec jcontinue
            (begin
                (set! _x 0)
                (let/ec jbreak (let jloop () (when (< _x 10)
                    (let/ec jcontinue
                (when (> (JR.send this jm_valueAt_2 (+ _start (* (JR.toDouble _x) _strideX)) (+ _start (* (JR.toDouble _y) _strideY))) 1.0)
                    (begin
                    (set! _count (JR.i32 (+ _count 1))))))
                    (set! _x (JR.i32 (+ _x 1))) (jloop))))))
                (set! _y (JR.i32 (+ _y 1))) (jloop)))))
        (jreturn _count))))
    (define/public (jm_visit_6 _x _y _threshold _fillValue _erase _count)
    (let ([_old JR.null])
      (let/ec jreturn
        (when (or (or (or (< _x 0) (>= _x (JR.send this jm_columns_0))) (< _y 0)) (>= _y (JR.send this jm_rows_0)))
            (begin
            (jreturn _count)))
        (set! _old (vector-ref (vector-ref (JR.get-field f_values this) _y) _x))
        (when (or (= _old _fillValue) (if _erase (<= _old _threshold) (>= _old _threshold)))
            (begin
            (jreturn _count)))
        (vector-set! (vector-ref (JR.get-field f_values this) _y) _x _fillValue)
        (vector-set! (JR.get-field f_floodQueue this) _count (JR.i32 (+ (JR.i32 (* _y (JR.send this jm_columns_0))) _x)))
        (jreturn (JR.i32 (+ _count 1))))))
    (define/public (jm_flood_6 _originX _originY _limit _thickness _cappingRatio _erase)
    (let ([_columns JR.null][_rows JR.null][_radius JR.null][_fillValue JR.null][_count JR.null][_x JR.null][_y JR.null][_i JR.null])
      (let/ec jreturn
        (when (eq? this (GDMarchingField.jstatic_EMPTY))
            (begin
            (jreturn (void))))
        (set! _columns (JR.send this jm_columns_0))
        (set! _rows (JR.send this jm_rows_0))
        (when (< (JR.length (JR.get-field f_floodQueue this)) (JR.i32 (* _rows _columns)))
            (begin
            (JR.set-field! f_floodQueue this (JR.newTypedArray #\I 0 (JR.i32 (* _rows _columns))))))
        (set! _radius (JR.fdiv _thickness (JR.get-field f_cellWidth this)))
        (set! _fillValue (if _erase 0 (max _limit (* (* (* _radius _radius) 1024.0) 1024.0))))
        (set! _count (JR.send this jm_visit_6 (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv _originX (JR.get-field f_cellWidth this)))) (JR.castIntegral 'INT (JR.round JR.d2l (JR.fdiv _originY (JR.get-field f_cellHeight this)))) _limit _fillValue _erase 0))
        (when (= _count 0)
            (begin
            (jreturn (void))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _count)
                (let/ec jcontinue
            (set! _x (JR.irem (vector-ref (JR.get-field f_floodQueue this) _i) _columns))
            (set! _y (JR.idiv (vector-ref (JR.get-field f_floodQueue this) _i) _columns))
            (set! _count (JR.send this jm_visit_6 (JR.i32 (- _x 1)) _y _limit _fillValue _erase _count))
            (set! _count (JR.send this jm_visit_6 (JR.i32 (+ _x 1)) _y _limit _fillValue _erase _count))
            (set! _count (JR.send this jm_visit_6 _x (JR.i32 (- _y 1)) _limit _fillValue _erase _count))
            (set! _count (JR.send this jm_visit_6 _x (JR.i32 (+ _y 1)) _limit _fillValue _erase _count)))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (when (and (> _cappingRatio 0.0) (> _thickness 0.0))
            (begin
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _count)
                    (let/ec jcontinue
                (set! _x (JR.irem (vector-ref (JR.get-field f_floodQueue this) _i) _columns))
                (set! _y (JR.idiv (vector-ref (JR.get-field f_floodQueue this) _i) _columns))
                (when (or (or (or (and (> _x 0) (not (eq? (vector-ref (vector-ref (JR.get-field f_values this) _y) (JR.i32 (- _x 1))) _fillValue))) (and (< (JR.i32 (+ _x 1)) _columns) (not (eq? (vector-ref (vector-ref (JR.get-field f_values this) _y) (JR.i32 (+ _x 1))) _fillValue)))) (and (> _y 0) (not (eq? (vector-ref (vector-ref (JR.get-field f_values this) (JR.i32 (- _y 1))) _x) _fillValue)))) (and (< (JR.i32 (+ _y 1)) _rows) (not (eq? (vector-ref (vector-ref (JR.get-field f_values this) (JR.i32 (+ _y 1))) _x) _fillValue))))
                    (begin
                    (JR.send this jm_stroke_7 (* (JR.toDouble _x) (JR.get-field f_cellWidth this)) (* (JR.toDouble _y) (JR.get-field f_cellHeight this)) (* (JR.toDouble _x) (JR.get-field f_cellWidth this)) (* (JR.toDouble _y) (JR.get-field f_cellHeight this)) _thickness _cappingRatio _erase)
                    (vector-set! (vector-ref (JR.get-field f_values this) _y) _x _fillValue))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))))
        (JR.set-field! f_dirty this #t)
        (JR.set-field! f_hitboxesDirty this #t))))
    (define/public (jm_width_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_width this)))))
    (define/public (jm_height_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_height this)))))
    (define/public (jm_columns_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length (vector-ref (JR.get-field f_values this) 0))))))
    (define/public (jm_rows_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length (JR.get-field f_values this))))))
    (define/public (jm_setGridValue_3 _column _row _value)
    (let ()
      (let/ec jreturn
        (when (or (or (or (or (eq? this (GDMarchingField.jstatic_EMPTY)) (< _column 0)) (< _row 0)) (>= _column (JR.send this jm_columns_0))) (>= _row (JR.send this jm_rows_0)))
            (begin
            (jreturn (void))))
        (when (not (eq? (vector-ref (vector-ref (JR.get-field f_values this) _row) _column) _value))
            (begin
            (vector-set! (vector-ref (JR.get-field f_values this) _row) _column _value)
            (JR.set-field! f_dirty this #t)
            (JR.set-field! f_hitboxesDirty this #t))))))
    (define/public (jm_transform_2 _coefficient _offset)
    (let ([_x JR.null][_row JR.null])
      (let/ec jreturn
        (when (eq? this (GDMarchingField.jstatic_EMPTY))
            (begin
            (jreturn (void))))
        (let/ec jbreak (JR.forEach (JR.get-field f_values this) (lambda (_row)
                (let/ec jcontinue
            (begin
                (set! _x 0)
                (let/ec jbreak (let jloop () (when (< _x (JR.length _row))
                    (let/ec jcontinue
                (vector-set! _row _x (if (= _coefficient 0.0) _offset (+ (* _coefficient (vector-ref _row _x)) _offset))))
                    (set! _x (JR.i32 (+ _x 1))) (jloop)))))))))
        (JR.set-field! f_dirty this #t)
        (JR.set-field! f_hitboxesDirty this #t))))
    (define/public (jm_clamp_2 _minimum _maximum)
    (let ([_x JR.null][_row JR.null])
      (let/ec jreturn
        (when (eq? this (GDMarchingField.jstatic_EMPTY))
            (begin
            (jreturn (void))))
        (let/ec jbreak (JR.forEach (JR.get-field f_values this) (lambda (_row)
                (let/ec jcontinue
            (begin
                (set! _x 0)
                (let/ec jbreak (let jloop () (when (< _x (JR.length _row))
                    (let/ec jcontinue
                (vector-set! _row _x (max _minimum (min _maximum (vector-ref _row _x)))))
                    (set! _x (JR.i32 (+ _x 1))) (jloop)))))))))
        (JR.set-field! f_dirty this #t)
        (JR.set-field! f_hitboxesDirty this #t))))
    (define/public (jm_hill_7 _centerX _centerY _height _radius _opacity _cappingRatio _operation)
    (let ([_peak JR.null][_scale JR.null][_reach JR.null][_firstX JR.null][_lastX JR.null][_firstY JR.null][_lastY JR.null][_dy JR.null][_dx JR.null][_distanceSquared JR.null][_strength JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (when (or (eq? this (GDMarchingField.jstatic_EMPTY)) (<= _radius 0.0))
            (begin
            (jreturn (void))))
        (set! _peak (max 1 _height))
        (set! _scale (JR.fdiv (* (* (log _peak) (JR.get-field f_cellWidth this)) (JR.get-field f_cellWidth this)) (* _radius _radius)))
        (set! _reach (* _radius _cappingRatio))
        (set! _firstX (max 0 (JR.castIntegral 'INT (floor (JR.fdiv (- _centerX _reach) (JR.get-field f_cellWidth this))))))
        (set! _lastX (min (JR.i32 (- (JR.send this jm_columns_0) 1)) (JR.castIntegral 'INT (ceil (JR.fdiv (+ _centerX _reach) (JR.get-field f_cellWidth this))))))
        (set! _firstY (max 0 (JR.castIntegral 'INT (floor (JR.fdiv (- _centerY _reach) (JR.get-field f_cellHeight this))))))
        (set! _lastY (min (JR.i32 (- (JR.send this jm_rows_0) 1)) (JR.castIntegral 'INT (ceil (JR.fdiv (+ _centerY _reach) (JR.get-field f_cellHeight this))))))
        (begin
            (set! _y _firstY)
            (let/ec jbreak (let jloop () (when (<= _y _lastY)
                (let/ec jcontinue
            (set! _dy (- (JR.toDouble _y) (JR.fdiv _centerY (JR.get-field f_cellHeight this))))
            (begin
                (set! _x _firstX)
                (let/ec jbreak (let jloop () (when (<= _x _lastX)
                    (let/ec jcontinue
                (set! _dx (- (JR.toDouble _x) (JR.fdiv _centerX (JR.get-field f_cellWidth this))))
                (set! _distanceSquared (max (JR.fdiv 1.0 (JR.toDouble (JR.i32 (* 1024 1024)))) (+ (* _dx _dx) (* _dy _dy))))
                (set! _strength (* (* _opacity _peak) (exp (* (- _distanceSquared) _scale))))
                (JR.send this jm_setGridValue_3 _x _y (GDMarchingField.jm_combine_3 (vector-ref (vector-ref (JR.get-field f_values this) _y) _x) _strength _operation)))
                    (set! _x (JR.i32 (+ _x 1))) (jloop))))))
                (set! _y (JR.i32 (+ _y 1))) (jloop))))))))
    (define/public (jm_normal_3 _pointX _pointY _component)
    (let ([_gridX JR.null][_gridY JR.null][_column JR.null][_row JR.null][_nx JR.null][_ny JR.null][_nz JR.null][_z JR.null][_left JR.null][_right JR.null][_top JR.null][_bottom JR.null][_l JR.null][_r JR.null][_t JR.null][_b JR.null][_distance JR.null][_weight JR.null][_x JR.null][_y JR.null][_length JR.null])
      (let/ec jreturn
        (when (or (or (or (< _pointX 0.0) (< _pointY 0.0)) (> _pointX (JR.toDouble (JR.get-field f_width this)))) (> _pointY (JR.toDouble (JR.get-field f_height this))))
            (begin
            (jreturn 0.0)))
        (when (or (< (JR.send this jm_rows_0) 3) (< (JR.send this jm_columns_0) 3))
            (begin
            (jreturn (JR.toDouble (if (= _component 2) 1 0)))))
        (set! _gridX (max 1 (min (JR.i32 (- (JR.send this jm_columns_0) 2)) (JR.fdiv _pointX (JR.get-field f_cellWidth this)))))
        (set! _gridY (max 1 (min (JR.i32 (- (JR.send this jm_rows_0) 2)) (JR.fdiv _pointY (JR.get-field f_cellHeight this)))))
        (set! _column (JR.castIntegral 'INT _gridX))
        (set! _row (JR.castIntegral 'INT _gridY))
        (set! _nx 0.0)
        (set! _ny 0.0)
        (set! _nz 0.0)
        (begin
            (set! _y _row)
            (let/ec jbreak (let jloop () (when (<= (JR.toDouble _y) (ceil _gridY))
                (let/ec jcontinue
            (begin
                (set! _x _column)
                (let/ec jbreak (let jloop () (when (<= (JR.toDouble _x) (ceil _gridX))
                    (let/ec jcontinue
                (set! _z (vector-ref (vector-ref (JR.get-field f_values this) _y) _x))
                (set! _left (- (vector-ref (vector-ref (JR.get-field f_values this) _y) (JR.i32 (- _x 1))) _z))
                (set! _right (- (vector-ref (vector-ref (JR.get-field f_values this) _y) (JR.i32 (+ _x 1))) _z))
                (set! _top (- (vector-ref (vector-ref (JR.get-field f_values this) (JR.i32 (- _y 1))) _x) _z))
                (set! _bottom (- (vector-ref (vector-ref (JR.get-field f_values this) (JR.i32 (+ _y 1))) _x) _z))
                (set! _l (JR.fdiv 1.0 (hypot 1 _left)))
                (set! _r (JR.fdiv 1.0 (hypot 1 _right)))
                (set! _t (JR.fdiv 1.0 (hypot 1 _top)))
                (set! _b (JR.fdiv 1.0 (hypot 1 _bottom)))
                (set! _distance (hypot (- _gridX (JR.toDouble _x)) (- _gridY (JR.toDouble _y))))
                (set! _weight (if (= _distance 0.0) (JR.toDouble 1) (JR.fdiv 1.0 _distance)))
                (set! _nx (+ _nx (* (* (- (* _left _l) (* _right _r)) (+ _t _b)) _weight)))
                (set! _ny (+ _ny (* (* (- (* _top _t) (* _bottom _b)) (+ _l _r)) _weight)))
                (set! _nz (+ _nz (* (* (+ _l _r) (+ _t _b)) _weight))))
                    (set! _x (JR.i32 (+ _x 1))) (jloop))))))
                (set! _y (JR.i32 (+ _y 1))) (jloop)))))
        (set! _length (sqrt (+ (+ (* _nx _nx) (* _ny _ny)) (* _nz _nz))))
        (when (= _length 0.0)
            (begin
            (jreturn (JR.toDouble (if (= _component 2) 1 0)))))
        (jreturn (JR.fdiv (if (= _component 0) _nx (if (= _component 1) _ny _nz)) _length)))))
    (define/public (jm_merge_2 _source _operation)
    (let ([_rows JR.null][_columns JR.null][_output JR.null][_input JR.null][_old JR.null][_value JR.null][_column JR.null][_row JR.null])
      (let/ec jreturn
        (when (or (eq? this (GDMarchingField.jstatic_EMPTY)) (eq? _source (GDMarchingField.jstatic_EMPTY)))
            (begin
            (jreturn (void))))
        (set! _rows (min (JR.length (JR.get-field f_values this)) (JR.length (JR.get-field f_values _source))))
        (set! _columns (min (JR.length (vector-ref (JR.get-field f_values this) 0)) (JR.length (vector-ref (JR.get-field f_values _source) 0))))
        (begin
            (set! _row 0)
            (let/ec jbreak (let jloop () (when (< _row _rows)
                (let/ec jcontinue
            (set! _output (vector-ref (JR.get-field f_values this) _row))
            (set! _input (vector-ref (JR.get-field f_values _source) _row))
            (begin
                (set! _column 0)
                (let/ec jbreak (let jloop () (when (< _column _columns)
                    (let/ec jcontinue
                (set! _old (vector-ref _output _column))
                (set! _value (vector-ref _input _column))
                (vector-set! _output _column (GDMarchingField.jm_combine_3 _old _value _operation))
                (when (not (= (vector-ref _output _column) _old))
                    (begin
                    (JR.set-field! f_dirty this #t)
                    (JR.set-field! f_hitboxesDirty this #t))))
                    (set! _column (JR.i32 (+ _column 1))) (jloop))))))
                (set! _row (JR.i32 (+ _row 1))) (jloop))))))))
    (define/public (jm_clear_0)
    (let ([_columns JR.null][_rows JR.null][_row JR.null])
      (let/ec jreturn
        (set! _columns (JR.i32 (+ 1 (JR.castIntegral 'INT (ceil (JR.fdiv (JR.toDouble (JR.get-field f_width this)) (JR.get-field f_cellWidth this)))))))
        (set! _rows (JR.i32 (+ 1 (JR.castIntegral 'INT (ceil (JR.fdiv (JR.toDouble (JR.get-field f_height this)) (JR.get-field f_cellHeight this)))))))
        (if (or (not (= (JR.length (JR.get-field f_values this)) _rows)) (not (= (JR.length (vector-ref (JR.get-field f_values this) 0)) _columns)))
            (begin
            (JR.set-field! f_values this (JR.newTypedArray #\D 0.0 _rows _columns)))
            (begin
            (let/ec jbreak (JR.forEach (JR.get-field f_values this) (lambda (_row)
                    (let/ec jcontinue
                (Arrays.jm_fill_2 _row 0.0)))))))
        (JR.set-field! f_dirty this #t)
        (JR.set-field! f_hitboxesDirty this #t))))
    (define/public (jm_stroke_7 _startX _startY _endX _endY _radius _cap _erase)
    (let ()
      (let/ec jreturn
        (JR.send this jm_stroke_8 _startX _startY _endX _endY _radius _cap _erase #f))))
    (define/public (jm_stroke_8 _startX _startY _endX _endY _radius _cap _erase _additive)
    (let ([_dx JR.null][_dy JR.null][_length2 JR.null][_r2 JR.null][_reach JR.null][_firstX JR.null][_lastX JR.null][_firstY JR.null][_lastY JR.null][_y JR.null][_x JR.null][_t JR.null][_a JR.null][_b JR.null][_d2 JR.null][_old JR.null][_strength JR.null][_value JR.null][_col JR.null][_row JR.null])
      (let/ec jreturn
        (when (or (<= _radius 0.0) (eq? this (GDMarchingField.jstatic_EMPTY)))
            (begin
            (jreturn (void))))
        (set! _dx (- _endX _startX))
        (set! _dy (- _endY _startY))
        (set! _length2 (+ (* _dx _dx) (* _dy _dy)))
        (set! _r2 (* _radius _radius))
        (set! _reach (if (<= _cap 0.0) (Double.jstatic_POSITIVE_INFINITY) (* _cap _radius)))
        (set! _firstX (max 0 (JR.castIntegral 'INT (ceil (JR.fdiv (- (min _startX _endX) _reach) (JR.get-field f_cellWidth this))))))
        (set! _lastX (min (JR.i32 (- (JR.length (vector-ref (JR.get-field f_values this) 0)) 1)) (JR.castIntegral 'INT (floor (JR.fdiv (+ (max _startX _endX) _reach) (JR.get-field f_cellWidth this))))))
        (set! _firstY (max 0 (JR.castIntegral 'INT (ceil (JR.fdiv (- (min _startY _endY) _reach) (JR.get-field f_cellHeight this))))))
        (set! _lastY (min (JR.i32 (- (JR.length (JR.get-field f_values this)) 1)) (JR.castIntegral 'INT (floor (JR.fdiv (+ (max _startY _endY) _reach) (JR.get-field f_cellHeight this))))))
        (begin
            (set! _row _firstY)
            (let/ec jbreak (let jloop () (when (<= _row _lastY)
                (let/ec jcontinue
            (set! _y (- (* (JR.toDouble _row) (JR.get-field f_cellHeight this)) _startY))
            (begin
                (set! _col _firstX)
                (let/ec jbreak (let jloop () (when (<= _col _lastX)
                    (let/ec jcontinue
                (set! _x (- (* (JR.toDouble _col) (JR.get-field f_cellWidth this)) _startX))
                (set! _t (if (= _length2 0.0) 0 (max 0 (min 1 (JR.fdiv (+ (* _x _dx) (* _y _dy)) _length2)))))
                (set! _a (- _x (* _t _dx)))
                (set! _b (- _y (* _t _dy)))
                (set! _d2 (+ (* _a _a) (* _b _b)))
                (when (and (> _cap 0.0) (> _d2 (* (* _cap _cap) _r2)))
                    (begin
                    (jcontinue (void))))
                (set! _old (vector-ref (vector-ref (JR.get-field f_values this) _row) _col))
                (set! _strength (JR.fdiv _r2 (max _d2 0.000001)))
                (set! _value (if _erase (min _old (JR.fdiv _d2 _r2)) (if _additive (+ _old _strength) (max _old _strength))))
                (when (not (= _old _value))
                    (begin
                    (vector-set! (vector-ref (JR.get-field f_values this) _row) _col _value)
                    (JR.set-field! f_dirty this #t)
                    (JR.set-field! f_hitboxesDirty this #t))))
                    (set! _col (JR.i32 (+ _col 1))) (jloop))))))
                (set! _row (JR.i32 (+ _row 1))) (jloop))))))))
    (define/public (jm_spans_1 _vertical)
    (let ([_across JR.null][_along JR.null][_step JR.null][_stride JR.null][_axis JR.null][_cells JR.null][_strips JR.null][_inverse JR.null][_result JR.null][_size JR.null][_index JR.null][_fraction JR.null][_start JR.null][_previous JR.null][_wasInside JR.null][_lo JR.null][_hi JR.null][_value JR.null][_inside JR.null][_edge JR.null][_end JR.null][_thickness JR.null][_i JR.null][_offset JR.null])
      (let/ec jreturn
        (set! _across (if _vertical (JR.get-field f_height this) (JR.get-field f_width this)))
        (set! _along (if _vertical (JR.get-field f_width this) (JR.get-field f_height this)))
        (set! _step (if _vertical (JR.get-field f_cellHeight this) (JR.get-field f_cellWidth this)))
        (set! _stride (if _vertical (JR.get-field f_cellWidth this) (JR.get-field f_cellHeight this)))
        (set! _axis (if _vertical 1 0))
        (set! _cells (JR.i32 (- (if _vertical (JR.length (JR.get-field f_values this)) (JR.length (vector-ref (JR.get-field f_values this) 0))) 1)))
        (set! _strips (JR.i32 (- (if _vertical (JR.length (vector-ref (JR.get-field f_values this) 0)) (JR.length (JR.get-field f_values this))) 1)))
        (set! _inverse (and (not _vertical) (JR.get-field f_outside this)))
        (set! _result (JR.newTypedArray #\I 0 128))
        (set! _size 0)
        (begin
            (set! _offset 0)
            (let/ec jbreak (let jloop () (when (< _offset _along)
                (let/ec jcontinue
            (set! _index (JR.castIntegral 'INT (JR.fdiv (JR.toDouble _offset) _stride)))
            (when (>= _index _strips)
                (begin
                (jbreak (void))))
            (set! _fraction (min 1 (JR.fdiv (+ (JR.frem (JR.toDouble _offset) _stride) 0.5) _stride)))
            (set! _start (JR.i32 (- 1)))
            (set! _previous 0.0)
            (set! _wasInside #f)
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (<= _i _cells)
                    (let/ec jcontinue
                (set! _lo (if _vertical (vector-ref (vector-ref (JR.get-field f_values this) _i) _index) (vector-ref (vector-ref (JR.get-field f_values this) _index) _i)))
                (set! _hi (if _vertical (vector-ref (vector-ref (JR.get-field f_values this) _i) (JR.i32 (+ _index 1))) (vector-ref (vector-ref (JR.get-field f_values this) (JR.i32 (+ _index 1))) _i)))
                (set! _value (+ _lo (* (- _hi _lo) _fraction)))
                (set! _inside (not (eq? _inverse (>= _value (JR.get-field f_threshold this)))))
                (when (or (not (eq? _inside _wasInside)) (and _inside (= _i _cells)))
                    (begin
                    (set! _edge 0)
                    (if (and _inside _wasInside)
                        (begin
                        (set! _edge _across))
                        (if (= _i 0)
                        (begin
                        (set! _edge 0))
                        (begin
                        (set! _edge (min _across (JR.castIntegral 'INT (JR.round JR.d2l (* (+ (JR.toDouble (JR.i32 (- _i 1))) (JR.fdiv (- (JR.get-field f_threshold this) _previous) (- _value _previous))) _step))))))))
                    (when (and _inside (not _wasInside))
                        (begin
                        (set! _start _edge)))
                    (set! _wasInside _inside)
                    (when (or (not _inside) (= _i _cells))
                        (begin
                        (when (> (JR.i32 (+ _size 4)) (JR.length _result))
                            (begin
                            (set! _result (Arrays.jm_copyOf_2 _result (JR.i32 (* (JR.length _result) 2))))))
                        (set! _end (if _inside _across _edge))
                        (set! _thickness (min 2 (JR.i32 (- _along _offset))))
                        (when (= _end _start)
                            (begin
                            (set! _previous _value)
                            (jcontinue (void))))
                        (when (and (and (and (>= _size 4) (= (vector-ref _result (JR.i32 (+ (JR.i32 (- _size 4)) _axis))) _start)) (= (vector-ref _result (JR.i32 (+ (JR.i32 (- _size 2)) _axis))) (JR.i32 (- _end _start)))) (= (JR.i32 (+ (vector-ref _result (JR.i32 (- (JR.i32 (- _size 3)) _axis))) (vector-ref _result (JR.i32 (- (JR.i32 (- _size 1)) _axis))))) _offset))
                            (begin
                            (JR.update! (vector-ref _result (JR.i32 (- (JR.i32 (- _size 1)) _axis))) jold (JR.i32 (+ jold _thickness)))
                            (set! _previous _value)
                            (jcontinue (void))))
                        (vector-set! _result (let ([jvalue _size]) (set! _size (JR.i32 (+ _size 1))) jvalue) (if _vertical _offset _start))
                        (vector-set! _result (let ([jvalue _size]) (set! _size (JR.i32 (+ _size 1))) jvalue) (if _vertical _start _offset))
                        (vector-set! _result (let ([jvalue _size]) (set! _size (JR.i32 (+ _size 1))) jvalue) (if _vertical _thickness (JR.i32 (- _end _start))))
                        (vector-set! _result (let ([jvalue _size]) (set! _size (JR.i32 (+ _size 1))) jvalue) (if _vertical (JR.i32 (- _end _start)) _thickness))))))
                (set! _previous _value))
                    (set! _i (JR.i32 (+ _i 1))) (jloop))))))
                (set! _offset (JR.i32 (+ _offset 2))) (jloop)))))
        (jreturn (Arrays.jm_copyOf_2 _result _size)))))
    (define/public (jm_draw_0)
    (let ([_top JR.null][_bottom JR.null][_start JR.null][_y JR.null][_i JR.null])
      (let/ec jreturn
        (when (JR.get-field f_dirty this)
            (begin
            (JR.set-field! f_runs this (JR.send this jm_spans_1 #f))
            (when (> (JR.length (JR.get-field f_pixels this)) 0)
                (begin
                (Arrays.jm_fill_2 (JR.get-field f_pixels this) 0)
                (JR.set-field! f_firstRow this (JR.get-field f_height this))
                (JR.set-field! f_lastRow this 0)
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.length (JR.get-field f_runs this)))
                        (let/ec jcontinue
                    (set! _top (vector-ref (JR.get-field f_runs this) (JR.i32 (+ _i 1))))
                    (set! _bottom (JR.i32 (+ _top (vector-ref (JR.get-field f_runs this) (JR.i32 (+ _i 3))))))
                    (JR.set-field! f_firstRow this (min (JR.get-field f_firstRow this) _top))
                    (JR.set-field! f_lastRow this (max (JR.get-field f_lastRow this) _bottom))
                    (begin
                        (set! _y _top)
                        (let/ec jbreak (let jloop () (when (< _y _bottom)
                            (let/ec jcontinue
                        (set! _start (JR.i32 (+ (JR.i32 (* (JR.get-field f_width this) _y)) (vector-ref (JR.get-field f_runs this) _i))))
                        (Arrays.jm_fill_4 (JR.get-field f_pixels this) _start (JR.i32 (+ _start (vector-ref (JR.get-field f_runs this) (JR.i32 (+ _i 2))))) (JR.get-field f_fill this)))
                            (set! _y (JR.i32 (+ _y 1))) (jloop))))))
                        (set! _i (JR.i32 (+ _i 4))) (jloop)))))))
            (JR.set-field! f_dirty this #f))))))
    (define/public (jm_updateHitboxes_0)
    (let ()
      (let/ec jreturn
        (when (JR.get-field f_hitboxesDirty this)
            (begin
            (JR.set-field! f_bounds this (JR.send this jm_spans_1 #t))
            (JR.set-field! f_hitboxesDirty this #f))))))
    (define/public (jm_hitboxes_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_bounds this)))))
    (define/public (jm_paintFill_1 _graphics)
    (let ()
      (let/ec jreturn
        (when (> (JR.get-field f_lastRow this) (JR.get-field f_firstRow this))
            (begin
            (JR.send _graphics jm_drawRGB_8 (JR.get-field f_pixels this) (JR.i32 (* (JR.get-field f_firstRow this) (JR.get-field f_width this))) (JR.get-field f_width this) 0 (JR.get-field f_firstRow this) (JR.get-field f_width this) (JR.i32 (- (JR.get-field f_lastRow this) (JR.get-field f_firstRow this))) #t))))))
    (define/public (jm_paint_4 _graphics _image _x _y)
    (let ([_spans JR.null][_i JR.null])
      (let/ec jreturn
        (set! _spans (JR.get-field f_runs this))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.length _spans))
                (let/ec jcontinue
            (JR.send _image jm_region_7 _graphics _x _y (vector-ref _spans _i) (vector-ref _spans (JR.i32 (+ _i 1))) (vector-ref _spans (JR.i32 (+ _i 2))) (vector-ref _spans (JR.i32 (+ _i 3)))))
                (set! _i (JR.i32 (+ _i 4))) (jloop))))))))))
(define (GDMarchingField.jclassValue) GDMarchingField%)
(JR.registerType "GDMarchingField" GDMarchingField%)

(define GDMarchingField.jcell_EMPTY 'jnone)
(define (GDMarchingField.jstatic_EMPTY)
  (when (eq? GDMarchingField.jcell_EMPTY 'jnone) (set! GDMarchingField.jcell_EMPTY (GDMarchingField.jnew_4 0 0 1 1)))
  GDMarchingField.jcell_EMPTY)
(define (GDMarchingField.jsetstatic_EMPTY value) (set! GDMarchingField.jcell_EMPTY value))

(define (GDMarchingField.jinit_4 this _width _height _cellWidth _cellHeight)
    
    
    (set-field! f_threshold this 1.0)
    
    
    (set-field! f_territoryBorder this 19.0)
    
    
    
    (set-field! f_runs this (JR.newTypedArray #\I 0 0))
    (set-field! f_bounds this (JR.newTypedArray #\I 0 0))
    
    
    (set-field! f_pixels this (JR.newTypedArray #\I 0 0))
    
    
    
    (set-field! f_floodQueue this (JR.newTypedArray #\I 0 0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width this _width)
        (JR.set-field! f_height this _height)
        (JR.set-field! f_cellWidth this (max 1 _cellWidth))
        (JR.set-field! f_cellHeight this (max 1 _cellHeight))
        (JR.set-field! f_values this (JR.newTypedArray #\D 0.0 (JR.i32 (+ 1 (JR.castIntegral 'INT (ceil (JR.fdiv (JR.toDouble _height) (JR.get-field f_cellHeight this)))))) (JR.i32 (+ 1 (JR.castIntegral 'INT (ceil (JR.fdiv (JR.toDouble _width) (JR.get-field f_cellWidth this)))))))))))
(define (GDMarchingField.jnew_4 _width _height _cellWidth _cellHeight)
  (define this (new GDMarchingField% [jclass "GDMarchingField"]))
  (GDMarchingField.jinit_4 this _width _height _cellWidth _cellHeight)
  this)

(define (GDMarchingField.jm_combine_3 _old _value _operation)
    (let ()
      (let/ec jreturn
        (let ([jswitch _operation]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (+ _old _value)) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (- _old _value)) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (* _old _value)) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (min _old _value)) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn (max _old _value)))]) (cond
        [(or (equal? jswitch "Addition")) (jcase1)]
        [(or (equal? jswitch "Subtraction")) (jcase2)]
        [(or (equal? jswitch "Multiplication")) (jcase3)]
        [(or (equal? jswitch "Minimum")) (jcase4)] [else (jcase5)])))))))



