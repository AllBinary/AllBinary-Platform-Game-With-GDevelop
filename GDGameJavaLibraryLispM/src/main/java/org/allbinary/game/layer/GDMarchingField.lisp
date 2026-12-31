;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Inverse-square samples in scene space. Render and collision share the same threshold contour. 
(defclass GDMarchingField (JObject)
  ((f_cellWidth :initform 0.0d0)
   (f_cellHeight :initform 0.0d0)
   (f_threshold :initform 0.0d0)
   (f_outside :initform nil)
   (f_interpolated :initform nil)
   (f_territoryBorder :initform 0.0d0)
   (f_values :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_runs :initform nil)
   (f_bounds :initform nil)
   (f_dirty :initform nil)
   (f_hitboxesDirty :initform nil)
   (f_pixels :initform nil)
   (f_fill :initform 0)
   (f_firstRow :initform 0)
   (f_lastRow :initform 0)
   (f_floodQueue :initform nil)))

(defvar GDMarchingField.jcell_EMPTY :jnone)
(defun GDMarchingField.jstatic_EMPTY ()
  (when (eq GDMarchingField.jcell_EMPTY :jnone) (setf GDMarchingField.jcell_EMPTY (GDMarchingField.jnew_4 0 0 1 1)))
  GDMarchingField.jcell_EMPTY)
(defun (setf GDMarchingField.jstatic_EMPTY) (value) (setf GDMarchingField.jcell_EMPTY value))

    
(unless (fboundp 'jm_setFill_4) (defgeneric jm_setFill_4 (this p1 p2 p3 p4)))
(defmethod jm_setFill_4 ((this GDMarchingField) _red _green _blue _alpha)
  (declare (ignorable this _red _green _blue _alpha))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_fill) (logior (logior (logior (JR.i32 (ash _alpha (logand 24 31))) (JR.i32 (ash _red (logand 16 31)))) (JR.i32 (ash _green (logand 8 31)))) _blue))
        (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))))
        (setf (JR.lexicalField this 'f_dirty) t))))

    
(unless (fboundp 'jm_fillOpacity_0) (defgeneric jm_fillOpacity_0 (this)))
(defmethod jm_fillOpacity_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.urshift (JR.lexicalField this 'f_fill) 24)))))

    
(unless (fboundp 'jm_setFillColor_1) (defgeneric jm_setFillColor_1 (this p1)))
(defmethod jm_setFillColor_1 ((this GDMarchingField) _color)
  (declare (ignorable this _color))
  (let (_next)
  (declare (ignorable _next))
    (block jreturn
        (setf _next (logior (logand (JR.lexicalField this 'f_fill) (JR.i32 #xff000000)) (logand _color #xffffff)))
        (if (and (/= (JR.lexicalField this 'f_fill) _next) (not (eq this (GDMarchingField.jstatic_EMPTY))))
            (progn
            (setf (JR.lexicalField this 'f_fill) _next)
            (setf (JR.lexicalField this 'f_dirty) t))))))

    
(unless (fboundp 'jm_setFillOpacity_1) (defgeneric jm_setFillOpacity_1 (this p1)))
(defmethod jm_setFillOpacity_1 ((this GDMarchingField) _opacity)
  (declare (ignorable this _opacity))
  (let (_next)
  (declare (ignorable _next))
    (block jreturn
        (setf _next (logior (logand (JR.lexicalField this 'f_fill) #xffffff) (JR.i32 (ash (max 0 (min 255 _opacity)) (logand 24 31)))))
        (if (and (/= (JR.lexicalField this 'f_fill) _next) (not (eq this (GDMarchingField.jstatic_EMPTY))))
            (progn
            (setf (JR.lexicalField this 'f_fill) _next)
            (setf (JR.lexicalField this 'f_dirty) t))))))

    
(unless (fboundp 'jm_threshold_0) (defgeneric jm_threshold_0 (this)))
(defmethod jm_threshold_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_threshold)))))

    
(unless (fboundp 'jm_cellWidth_0) (defgeneric jm_cellWidth_0 (this)))
(defmethod jm_cellWidth_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_cellWidth)))))

    
(unless (fboundp 'jm_cellHeight_0) (defgeneric jm_cellHeight_0 (this)))
(defmethod jm_cellHeight_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_cellHeight)))))

    
(unless (fboundp 'jm_fillOutside_0) (defgeneric jm_fillOutside_0 (this)))
(defmethod jm_fillOutside_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_outside)))))

    
(unless (fboundp 'jm_setInterpolated_1) (defgeneric jm_setInterpolated_1 (this p1)))
(defmethod jm_setInterpolated_1 ((this GDMarchingField) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_interpolated) _value))))

    
(unless (fboundp 'jm_setThreshold_1) (defgeneric jm_setThreshold_1 (this p1)))
(defmethod jm_setThreshold_1 ((this GDMarchingField) _threshold)
  (declare (ignorable this _threshold))
  (let ()
    (block jreturn
        (if (and (not (eq this (GDMarchingField.jstatic_EMPTY))) (/= (JR.lexicalField this 'f_threshold) _threshold))
            (progn
            (setf (JR.lexicalField this 'f_threshold) _threshold)
            (setf (JR.lexicalField this 'f_dirty) t)
            (setf (JR.lexicalField this 'f_hitboxesDirty) t))))))

    
(unless (fboundp 'jm_setFillOutside_1) (defgeneric jm_setFillOutside_1 (this p1)))
(defmethod jm_setFillOutside_1 ((this GDMarchingField) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (if (and (not (eq this (GDMarchingField.jstatic_EMPTY))) (not (eq (JR.lexicalField this 'f_outside) _value)))
            (progn
            (setf (JR.lexicalField this 'f_outside) _value)
            (setf (JR.lexicalField this 'f_dirty) t))))))

    
(unless (fboundp 'jm_setCellSize_2) (defgeneric jm_setCellSize_2 (this p1 p2)))
(defmethod jm_setCellSize_2 ((this GDMarchingField) _width _height)
  (declare (ignorable this _width _height))
  (let ()
    (block jreturn
        (if (or (or (or (or (eq this (GDMarchingField.jstatic_EMPTY)) (< _width 1.0d0)) (< _height 1.0d0)) (Double.jm_isNaN_1 _width)) (Double.jm_isNaN_1 _height))
            (progn
            (return-from jreturn)))
        (if (or (/= _width (JR.lexicalField this 'f_cellWidth)) (/= _height (JR.lexicalField this 'f_cellHeight)))
            (progn
            (setf (JR.lexicalField this 'f_cellWidth) _width)
            (setf (JR.lexicalField this 'f_cellHeight) _height)
            (if (JR.lexicalField this 'f_interpolated)
                (progn
                (jm_clear_0 this)))
            (setf (JR.lexicalField this 'f_dirty) t)
            (setf (JR.lexicalField this 'f_hitboxesDirty) t))))))

    
(unless (fboundp 'jm_valueAt_2) (defgeneric jm_valueAt_2 (this p1 p2)))
(defmethod jm_valueAt_2 ((this GDMarchingField) _x _y)
  (declare (ignorable this _x _y))
  (let (_column _row _gridX _gridY _weighted _total _distance _u _v)
  (declare (ignorable _column _row _gridX _gridY _weighted _total _distance _u _v))
    (block jreturn
        (setf _column (JR.i32 (ffloor (/ _x (JR.lexicalField this 'f_cellWidth)))))
        (setf _row (JR.i32 (ffloor (/ _y (JR.lexicalField this 'f_cellHeight)))))
        (if (or (or (or (< _row 0) (< _column 0)) (>= _row (length (JR.lexicalField this 'f_values)))) (>= _column (length (aref (JR.lexicalField this 'f_values) 0))))
            (progn
            (return-from jreturn 0.0d0)))
        (if (not (JR.lexicalField this 'f_interpolated))
            (progn
            (return-from jreturn (aref (aref (JR.lexicalField this 'f_values) _row) _column))))
        (if (or (>= (JR.i32 (+ _row 1)) (jm_rows_0 this)) (>= (JR.i32 (+ _column 1)) (jm_columns_0 this)))
            (progn
            (return-from jreturn 0.0d0)))
        (setf _gridX (/ _x (JR.lexicalField this 'f_cellWidth)))
        (setf _gridY (/ _y (JR.lexicalField this 'f_cellHeight)))
        (setf _weighted 0.0d0)
        (setf _total 0.0d0)
        (progn
            (setf _v _row)
            (block jbreak (loop while (<= _v (JR.i32 (+ _row 1))) do
                (block jcontinue
            (progn
                (setf _u _column)
                (block jbreak (loop while (<= _u (JR.i32 (+ _column 1))) do
                    (block jcontinue
                (setf _distance (JR.hypot (- (coerce _u 'double-float) _gridX) (- (coerce _v 'double-float) _gridY)))
                (if (= _distance 0.0d0)
                    (progn
                    (return-from jreturn (aref (aref (JR.lexicalField this 'f_values) _v) _u))))
                (setf _weighted (+ _weighted (/ (aref (aref (JR.lexicalField this 'f_values) _v) _u) _distance)))
                (setf _total (+ _total (/ 1.0d0 _distance))))
                    (setf _u (JR.i32 (+ _u 1)))))))
                (setf _v (JR.i32 (+ _v 1))))))
        (return-from jreturn (/ _weighted _total)))))

    
(unless (fboundp 'jm_contains_2) (defgeneric jm_contains_2 (this p1 p2)))
(defmethod jm_contains_2 ((this GDMarchingField) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
        (if (and (JR.lexicalField this 'f_interpolated) (JR.lexicalField this 'f_outside))
            (progn
            (return-from jreturn (< (jm_valueAt_2 this _x _y) (JR.lexicalField this 'f_threshold)))))
        (return-from jreturn (> (jm_valueAt_2 this _x _y) (JR.lexicalField this 'f_threshold))))))

    
(unless (fboundp 'jm_initializeTerritory_1) (defgeneric jm_initializeTerritory_1 (this p1)))
(defmethod jm_initializeTerritory_1 ((this GDMarchingField) _border)
  (declare (ignorable this _border))
  (let ()
    (block jreturn
        (if (eq this (GDMarchingField.jstatic_EMPTY))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_territoryBorder) _border)
        (jm_clear_0 this)
        (jm_stroke_7 this 0 0 (JR.lexicalField this 'f_width) 0 _border 1.5d0 nil)
        (jm_stroke_7 this (JR.lexicalField this 'f_width) 0 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) _border 1.5d0 nil)
        (jm_stroke_7 this (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) 0 (JR.lexicalField this 'f_height) _border 1.5d0 nil)
        (jm_stroke_7 this 0 (JR.lexicalField this 'f_height) 0 0 _border 1.5d0 nil)
        (jm_draw_0 this)
        (jm_updateHitboxes_0 this))))

    
(unless (fboundp 'jm_completion_0) (defgeneric jm_completion_0 (this)))
(defmethod jm_completion_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let (_start _strideX _strideY _count _x _y)
  (declare (ignorable _start _strideX _strideY _count _x _y))
    (block jreturn
        (setf _start (* (JR.lexicalField this 'f_territoryBorder) 1.5d0))
        (setf _strideX (/ (- (coerce (JR.lexicalField this 'f_width) 'double-float) (* 2.0d0 _start)) 9.0d0))
        (setf _strideY (/ (- (coerce (JR.lexicalField this 'f_height) 'double-float) (* 2.0d0 _start)) 9.0d0))
        (setf _count 0)
        (progn
            (setf _y 0)
            (block jbreak (loop while (< _y 10) do
                (block jcontinue
            (progn
                (setf _x 0)
                (block jbreak (loop while (< _x 10) do
                    (block jcontinue
                (if (> (jm_valueAt_2 this (+ _start (* (coerce _x 'double-float) _strideX)) (+ _start (* (coerce _y 'double-float) _strideY))) 1.0d0)
                    (progn
                    (setf _count (JR.i32 (+ _count 1))))))
                    (setf _x (JR.i32 (+ _x 1)))))))
                (setf _y (JR.i32 (+ _y 1))))))
        (return-from jreturn _count))))

    
(unless (fboundp 'jm_visit_6) (defgeneric jm_visit_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_visit_6 ((this GDMarchingField) _x _y _threshold _fillValue _erase _count)
  (declare (ignorable this _x _y _threshold _fillValue _erase _count))
  (let (_old)
  (declare (ignorable _old))
    (block jreturn
        (if (or (or (or (< _x 0) (>= _x (jm_columns_0 this))) (< _y 0)) (>= _y (jm_rows_0 this)))
            (progn
            (return-from jreturn _count)))
        (setf _old (aref (aref (JR.lexicalField this 'f_values) _y) _x))
        (if (or (= _old _fillValue) (if _erase (<= _old _threshold) (>= _old _threshold)))
            (progn
            (return-from jreturn _count)))
        (setf (aref (aref (JR.lexicalField this 'f_values) _y) _x) _fillValue)
        (setf (aref (JR.lexicalField this 'f_floodQueue) _count) (JR.i32 (+ (JR.i32 (* _y (jm_columns_0 this))) _x)))
        (return-from jreturn (JR.i32 (+ _count 1))))))

    
(unless (fboundp 'jm_flood_6) (defgeneric jm_flood_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_flood_6 ((this GDMarchingField) _originX _originY _limit _thickness _cappingRatio _erase)
  (declare (ignorable this _originX _originY _limit _thickness _cappingRatio _erase))
  (let (_columns _rows _radius _fillValue _count _x _y _i)
  (declare (ignorable _columns _rows _radius _fillValue _count _x _y _i))
    (block jreturn
        (if (eq this (GDMarchingField.jstatic_EMPTY))
            (progn
            (return-from jreturn)))
        (setf _columns (jm_columns_0 this))
        (setf _rows (jm_rows_0 this))
        (if (< (length (JR.lexicalField this 'f_floodQueue)) (JR.i32 (* _rows _columns)))
            (progn
            (setf (JR.lexicalField this 'f_floodQueue) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _rows _columns)))))))
        (setf _radius (/ _thickness (JR.lexicalField this 'f_cellWidth)))
        (setf _fillValue (if _erase 0 (max _limit (* (* (* _radius _radius) 1024.0d0) 1024.0d0))))
        (setf _count (jm_visit_6 this (JR.i32 (JR.round (/ _originX (JR.lexicalField this 'f_cellWidth)))) (JR.i32 (JR.round (/ _originY (JR.lexicalField this 'f_cellHeight)))) _limit _fillValue _erase 0))
        (if (= _count 0)
            (progn
            (return-from jreturn)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _count) do
                (block jcontinue
            (setf _x (rem (aref (JR.lexicalField this 'f_floodQueue) _i) _columns))
            (setf _y (JR.idiv (aref (JR.lexicalField this 'f_floodQueue) _i) _columns))
            (setf _count (jm_visit_6 this (JR.i32 (- _x 1)) _y _limit _fillValue _erase _count))
            (setf _count (jm_visit_6 this (JR.i32 (+ _x 1)) _y _limit _fillValue _erase _count))
            (setf _count (jm_visit_6 this _x (JR.i32 (- _y 1)) _limit _fillValue _erase _count))
            (setf _count (jm_visit_6 this _x (JR.i32 (+ _y 1)) _limit _fillValue _erase _count)))
                (setf _i (JR.i32 (+ _i 1))))))
        (if (and (> _cappingRatio 0.0d0) (> _thickness 0.0d0))
            (progn
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i _count) do
                    (block jcontinue
                (setf _x (rem (aref (JR.lexicalField this 'f_floodQueue) _i) _columns))
                (setf _y (JR.idiv (aref (JR.lexicalField this 'f_floodQueue) _i) _columns))
                (if (or (or (or (and (> _x 0) (not (eq (aref (aref (JR.lexicalField this 'f_values) _y) (JR.i32 (- _x 1))) _fillValue))) (and (< (JR.i32 (+ _x 1)) _columns) (not (eq (aref (aref (JR.lexicalField this 'f_values) _y) (JR.i32 (+ _x 1))) _fillValue)))) (and (> _y 0) (not (eq (aref (aref (JR.lexicalField this 'f_values) (JR.i32 (- _y 1))) _x) _fillValue)))) (and (< (JR.i32 (+ _y 1)) _rows) (not (eq (aref (aref (JR.lexicalField this 'f_values) (JR.i32 (+ _y 1))) _x) _fillValue))))
                    (progn
                    (jm_stroke_7 this (* (coerce _x 'double-float) (JR.lexicalField this 'f_cellWidth)) (* (coerce _y 'double-float) (JR.lexicalField this 'f_cellHeight)) (* (coerce _x 'double-float) (JR.lexicalField this 'f_cellWidth)) (* (coerce _y 'double-float) (JR.lexicalField this 'f_cellHeight)) _thickness _cappingRatio _erase)
                    (setf (aref (aref (JR.lexicalField this 'f_values) _y) _x) _fillValue))))
                    (setf _i (JR.i32 (+ _i 1))))))))
        (setf (JR.lexicalField this 'f_dirty) t)
        (setf (JR.lexicalField this 'f_hitboxesDirty) t))))

    
(unless (fboundp 'jm_width_0) (defgeneric jm_width_0 (this)))
(defmethod jm_width_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_height_0) (defgeneric jm_height_0 (this)))
(defmethod jm_height_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_columns_0) (defgeneric jm_columns_0 (this)))
(defmethod jm_columns_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (length (aref (JR.lexicalField this 'f_values) 0))))))

    
(unless (fboundp 'jm_rows_0) (defgeneric jm_rows_0 (this)))
(defmethod jm_rows_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (length (JR.lexicalField this 'f_values))))))

    
(unless (fboundp 'jm_setGridValue_3) (defgeneric jm_setGridValue_3 (this p1 p2 p3)))
(defmethod jm_setGridValue_3 ((this GDMarchingField) _column _row _value)
  (declare (ignorable this _column _row _value))
  (let ()
    (block jreturn
        (if (or (or (or (or (eq this (GDMarchingField.jstatic_EMPTY)) (< _column 0)) (< _row 0)) (>= _column (jm_columns_0 this))) (>= _row (jm_rows_0 this)))
            (progn
            (return-from jreturn)))
        (if (not (eq (aref (aref (JR.lexicalField this 'f_values) _row) _column) _value))
            (progn
            (setf (aref (aref (JR.lexicalField this 'f_values) _row) _column) _value)
            (setf (JR.lexicalField this 'f_dirty) t)
            (setf (JR.lexicalField this 'f_hitboxesDirty) t))))))

    
(unless (fboundp 'jm_transform_2) (defgeneric jm_transform_2 (this p1 p2)))
(defmethod jm_transform_2 ((this GDMarchingField) _coefficient _offset)
  (declare (ignorable this _coefficient _offset))
  (let (_x _row)
  (declare (ignorable _x _row))
    (block jreturn
        (if (eq this (GDMarchingField.jstatic_EMPTY))
            (progn
            (return-from jreturn)))
        (let* ((jitems (JR.lexicalField this 'f_values)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_row (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (progn
                (setf _x 0)
                (block jbreak (loop while (< _x (length _row)) do
                    (block jcontinue
                (setf (aref _row _x) (if (= _coefficient 0.0d0) _offset (+ (* _coefficient (aref _row _x)) _offset))))
                    (setf _x (JR.i32 (+ _x 1)))))))))))
        (setf (JR.lexicalField this 'f_dirty) t)
        (setf (JR.lexicalField this 'f_hitboxesDirty) t))))

    
(unless (fboundp 'jm_clamp_2) (defgeneric jm_clamp_2 (this p1 p2)))
(defmethod jm_clamp_2 ((this GDMarchingField) _minimum _maximum)
  (declare (ignorable this _minimum _maximum))
  (let (_x _row)
  (declare (ignorable _x _row))
    (block jreturn
        (if (eq this (GDMarchingField.jstatic_EMPTY))
            (progn
            (return-from jreturn)))
        (let* ((jitems (JR.lexicalField this 'f_values)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_row (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (progn
                (setf _x 0)
                (block jbreak (loop while (< _x (length _row)) do
                    (block jcontinue
                (setf (aref _row _x) (max _minimum (min _maximum (aref _row _x)))))
                    (setf _x (JR.i32 (+ _x 1)))))))))))
        (setf (JR.lexicalField this 'f_dirty) t)
        (setf (JR.lexicalField this 'f_hitboxesDirty) t))))

    
(defun GDMarchingField.jm_combine_3 (_old _value _operation)
  (declare (ignorable _old _value _operation))
  (let ()
    (block jreturn
        (let ((jswitch _operation))
            (cond
                ((or (equal jswitch "Addition"))
                (return-from jreturn (+ _old _value)))
                ((or (equal jswitch "Subtraction"))
                (return-from jreturn (- _old _value)))
                ((or (equal jswitch "Multiplication"))
                (return-from jreturn (* _old _value)))
                ((or (equal jswitch "Minimum"))
                (return-from jreturn (min _old _value)))
                (t
                (return-from jreturn (max _old _value))))))))

    
(unless (fboundp 'jm_hill_7) (defgeneric jm_hill_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_hill_7 ((this GDMarchingField) _centerX _centerY _height _radius _opacity _cappingRatio _operation)
  (declare (ignorable this _centerX _centerY _height _radius _opacity _cappingRatio _operation))
  (let (_peak _scale _reach _firstX _lastX _firstY _lastY _dy _dx _distanceSquared _strength _x _y)
  (declare (ignorable _peak _scale _reach _firstX _lastX _firstY _lastY _dy _dx _distanceSquared _strength _x _y))
    (block jreturn
        (if (or (eq this (GDMarchingField.jstatic_EMPTY)) (<= _radius 0.0d0))
            (progn
            (return-from jreturn)))
        (setf _peak (max 1 _height))
        (setf _scale (/ (* (* (log _peak) (JR.lexicalField this 'f_cellWidth)) (JR.lexicalField this 'f_cellWidth)) (* _radius _radius)))
        (setf _reach (* _radius _cappingRatio))
        (setf _firstX (max 0 (JR.i32 (ffloor (/ (- _centerX _reach) (JR.lexicalField this 'f_cellWidth))))))
        (setf _lastX (min (JR.i32 (- (jm_columns_0 this) 1)) (JR.i32 (fceiling (/ (+ _centerX _reach) (JR.lexicalField this 'f_cellWidth))))))
        (setf _firstY (max 0 (JR.i32 (ffloor (/ (- _centerY _reach) (JR.lexicalField this 'f_cellHeight))))))
        (setf _lastY (min (JR.i32 (- (jm_rows_0 this) 1)) (JR.i32 (fceiling (/ (+ _centerY _reach) (JR.lexicalField this 'f_cellHeight))))))
        (progn
            (setf _y _firstY)
            (block jbreak (loop while (<= _y _lastY) do
                (block jcontinue
            (setf _dy (- (coerce _y 'double-float) (/ _centerY (JR.lexicalField this 'f_cellHeight))))
            (progn
                (setf _x _firstX)
                (block jbreak (loop while (<= _x _lastX) do
                    (block jcontinue
                (setf _dx (- (coerce _x 'double-float) (/ _centerX (JR.lexicalField this 'f_cellWidth))))
                (setf _distanceSquared (max (/ 1.0d0 (coerce (JR.i32 (* 1024 1024)) 'double-float)) (+ (* _dx _dx) (* _dy _dy))))
                (setf _strength (* (* _opacity _peak) (exp (* (- _distanceSquared) _scale))))
                (jm_setGridValue_3 this _x _y (GDMarchingField.jm_combine_3 (aref (aref (JR.lexicalField this 'f_values) _y) _x) _strength _operation)))
                    (setf _x (JR.i32 (+ _x 1)))))))
                (setf _y (JR.i32 (+ _y 1)))))))))

    
(unless (fboundp 'jm_normal_3) (defgeneric jm_normal_3 (this p1 p2 p3)))
(defmethod jm_normal_3 ((this GDMarchingField) _pointX _pointY _component)
  (declare (ignorable this _pointX _pointY _component))
  (let (_gridX _gridY _column _row _nx _ny _nz _z _left _right _top _bottom _l _r _t _b _distance _weight _x _y _length)
  (declare (ignorable _gridX _gridY _column _row _nx _ny _nz _z _left _right _top _bottom _l _r _t _b _distance _weight _x _y _length))
    (block jreturn
        (if (or (or (or (< _pointX 0.0d0) (< _pointY 0.0d0)) (> _pointX (coerce (JR.lexicalField this 'f_width) 'double-float))) (> _pointY (coerce (JR.lexicalField this 'f_height) 'double-float)))
            (progn
            (return-from jreturn 0.0d0)))
        (if (or (< (jm_rows_0 this) 3) (< (jm_columns_0 this) 3))
            (progn
            (return-from jreturn (coerce (if (= _component 2) 1 0) 'double-float))))
        (setf _gridX (max 1 (min (JR.i32 (- (jm_columns_0 this) 2)) (/ _pointX (JR.lexicalField this 'f_cellWidth)))))
        (setf _gridY (max 1 (min (JR.i32 (- (jm_rows_0 this) 2)) (/ _pointY (JR.lexicalField this 'f_cellHeight)))))
        (setf _column (JR.i32 _gridX))
        (setf _row (JR.i32 _gridY))
        (setf _nx 0.0d0)
        (setf _ny 0.0d0)
        (setf _nz 0.0d0)
        (progn
            (setf _y _row)
            (block jbreak (loop while (<= (coerce _y 'double-float) (fceiling _gridY)) do
                (block jcontinue
            (progn
                (setf _x _column)
                (block jbreak (loop while (<= (coerce _x 'double-float) (fceiling _gridX)) do
                    (block jcontinue
                (setf _z (aref (aref (JR.lexicalField this 'f_values) _y) _x))
                (setf _left (- (aref (aref (JR.lexicalField this 'f_values) _y) (JR.i32 (- _x 1))) _z))
                (setf _right (- (aref (aref (JR.lexicalField this 'f_values) _y) (JR.i32 (+ _x 1))) _z))
                (setf _top (- (aref (aref (JR.lexicalField this 'f_values) (JR.i32 (- _y 1))) _x) _z))
                (setf _bottom (- (aref (aref (JR.lexicalField this 'f_values) (JR.i32 (+ _y 1))) _x) _z))
                (setf _l (/ 1.0d0 (JR.hypot 1 _left)))
                (setf _r (/ 1.0d0 (JR.hypot 1 _right)))
                (setf _t (/ 1.0d0 (JR.hypot 1 _top)))
                (setf _b (/ 1.0d0 (JR.hypot 1 _bottom)))
                (setf _distance (JR.hypot (- _gridX (coerce _x 'double-float)) (- _gridY (coerce _y 'double-float))))
                (setf _weight (if (= _distance 0.0d0) 1 (/ 1.0d0 _distance)))
                (setf _nx (+ _nx (* (* (- (* _left _l) (* _right _r)) (+ _t _b)) _weight)))
                (setf _ny (+ _ny (* (* (- (* _top _t) (* _bottom _b)) (+ _l _r)) _weight)))
                (setf _nz (+ _nz (* (* (+ _l _r) (+ _t _b)) _weight))))
                    (setf _x (JR.i32 (+ _x 1)))))))
                (setf _y (JR.i32 (+ _y 1))))))
        (setf _length (sqrt (+ (+ (* _nx _nx) (* _ny _ny)) (* _nz _nz))))
        (if (= _length 0.0d0)
            (progn
            (return-from jreturn (coerce (if (= _component 2) 1 0) 'double-float))))
        (return-from jreturn (/ (if (= _component 0) _nx (if (= _component 1) _ny _nz)) _length)))))

    
(unless (fboundp 'jm_merge_2) (defgeneric jm_merge_2 (this p1 p2)))
(defmethod jm_merge_2 ((this GDMarchingField) _source _operation)
  (declare (ignorable this _source _operation))
  (let (_rows _columns _output _input _old _value _column _row)
  (declare (ignorable _rows _columns _output _input _old _value _column _row))
    (block jreturn
        (if (or (eq this (GDMarchingField.jstatic_EMPTY)) (eq _source (GDMarchingField.jstatic_EMPTY)))
            (progn
            (return-from jreturn)))
        (setf _rows (min (length (JR.lexicalField this 'f_values)) (length (slot-value _source 'f_values))))
        (setf _columns (min (length (aref (JR.lexicalField this 'f_values) 0)) (length (aref (slot-value _source 'f_values) 0))))
        (progn
            (setf _row 0)
            (block jbreak (loop while (< _row _rows) do
                (block jcontinue
            (setf _output (aref (JR.lexicalField this 'f_values) _row))
            (setf _input (aref (slot-value _source 'f_values) _row))
            (progn
                (setf _column 0)
                (block jbreak (loop while (< _column _columns) do
                    (block jcontinue
                (setf _old (aref _output _column))
                (setf _value (aref _input _column))
                (setf (aref _output _column) (GDMarchingField.jm_combine_3 _old _value _operation))
                (if (/= (aref _output _column) _old)
                    (progn
                    (setf (JR.lexicalField this 'f_dirty) t)
                    (setf (JR.lexicalField this 'f_hitboxesDirty) t))))
                    (setf _column (JR.i32 (+ _column 1)))))))
                (setf _row (JR.i32 (+ _row 1)))))))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let (_columns _rows _row)
  (declare (ignorable _columns _rows _row))
    (block jreturn
        (setf _columns (JR.i32 (+ 1 (JR.i32 (fceiling (/ (coerce (JR.lexicalField this 'f_width) 'double-float) (JR.lexicalField this 'f_cellWidth)))))))
        (setf _rows (JR.i32 (+ 1 (JR.i32 (fceiling (/ (coerce (JR.lexicalField this 'f_height) 'double-float) (JR.lexicalField this 'f_cellHeight)))))))
        (if (or (/= (length (JR.lexicalField this 'f_values)) _rows) (/= (length (aref (JR.lexicalField this 'f_values) 0)) _columns))
            (progn
            (setf (JR.lexicalField this 'f_values) (JR.newArray 0.0d0 _rows _columns)))
            (progn
            (let* ((jitems (JR.lexicalField this 'f_values)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_row (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (Arrays.jm_fill_2 _row 0.0d0))))))))
        (setf (JR.lexicalField this 'f_dirty) t)
        (setf (JR.lexicalField this 'f_hitboxesDirty) t))))

    
(defun GDMarchingField.jnew_4 (_width _height _cellWidth _cellHeight)
  (declare (ignorable _width _height _cellWidth _cellHeight))
  (let ((this (make-instance 'GDMarchingField)))
    (GDMarchingField.jinit_4 this _width _height _cellWidth _cellHeight)
    this))

(defun GDMarchingField.jinit_4 (this _width _height _cellWidth _cellHeight)
  (declare (ignorable this _width _height _cellWidth _cellHeight))
    
    
    (setf (slot-value this 'f_threshold) 1.0d0)
    
    
    (setf (slot-value this 'f_territoryBorder) 19.0d0)
    
    
    
    (setf (slot-value this 'f_runs) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_bounds) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    (setf (slot-value this 'f_floodQueue) (JR.tagArray "I" (JR.newArray 0 0)))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_cellWidth) (max 1 _cellWidth))
        (setf (JR.lexicalField this 'f_cellHeight) (max 1 _cellHeight))
        (setf (JR.lexicalField this 'f_values) (JR.newArray 0.0d0 (JR.i32 (+ 1 (JR.i32 (fceiling (/ (coerce _height 'double-float) (JR.lexicalField this 'f_cellHeight)))))) (JR.i32 (+ 1 (JR.i32 (fceiling (/ (coerce _width 'double-float) (JR.lexicalField this 'f_cellWidth))))))))))
  this)

    
(unless (fboundp 'jm_stroke_7) (defgeneric jm_stroke_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_stroke_7 ((this GDMarchingField) _startX _startY _endX _endY _radius _cap _erase)
  (declare (ignorable this _startX _startY _endX _endY _radius _cap _erase))
  (let ()
    (block jreturn
        (jm_stroke_8 this _startX _startY _endX _endY _radius _cap _erase nil))))

    
(unless (fboundp 'jm_stroke_8) (defgeneric jm_stroke_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_stroke_8 ((this GDMarchingField) _startX _startY _endX _endY _radius _cap _erase _additive)
  (declare (ignorable this _startX _startY _endX _endY _radius _cap _erase _additive))
  (let (_dx _dy _length2 _r2 _reach _firstX _lastX _firstY _lastY _y _x _t _a _b _d2 _old _strength _value _col _row)
  (declare (ignorable _dx _dy _length2 _r2 _reach _firstX _lastX _firstY _lastY _y _x _t _a _b _d2 _old _strength _value _col _row))
    (block jreturn
        (if (or (<= _radius 0.0d0) (eq this (GDMarchingField.jstatic_EMPTY)))
            (progn
            (return-from jreturn)))
        (setf _dx (- _endX _startX))
        (setf _dy (- _endY _startY))
        (setf _length2 (+ (* _dx _dx) (* _dy _dy)))
        (setf _r2 (* _radius _radius))
        (setf _reach (if (<= _cap 0.0d0) (Double.jstatic_POSITIVE_INFINITY) (* _cap _radius)))
        (setf _firstX (max 0 (JR.i32 (fceiling (/ (- (min _startX _endX) _reach) (JR.lexicalField this 'f_cellWidth))))))
        (setf _lastX (min (JR.i32 (- (length (aref (JR.lexicalField this 'f_values) 0)) 1)) (JR.i32 (ffloor (/ (+ (max _startX _endX) _reach) (JR.lexicalField this 'f_cellWidth))))))
        (setf _firstY (max 0 (JR.i32 (fceiling (/ (- (min _startY _endY) _reach) (JR.lexicalField this 'f_cellHeight))))))
        (setf _lastY (min (JR.i32 (- (length (JR.lexicalField this 'f_values)) 1)) (JR.i32 (ffloor (/ (+ (max _startY _endY) _reach) (JR.lexicalField this 'f_cellHeight))))))
        (progn
            (setf _row _firstY)
            (block jbreak (loop while (<= _row _lastY) do
                (block jcontinue
            (setf _y (- (* (coerce _row 'double-float) (JR.lexicalField this 'f_cellHeight)) _startY))
            (progn
                (setf _col _firstX)
                (block jbreak (loop while (<= _col _lastX) do
                    (block jcontinue
                (setf _x (- (* (coerce _col 'double-float) (JR.lexicalField this 'f_cellWidth)) _startX))
                (setf _t (if (= _length2 0.0d0) 0 (max 0 (min 1 (/ (+ (* _x _dx) (* _y _dy)) _length2)))))
                (setf _a (- _x (* _t _dx)))
                (setf _b (- _y (* _t _dy)))
                (setf _d2 (+ (* _a _a) (* _b _b)))
                (if (and (> _cap 0.0d0) (> _d2 (* (* _cap _cap) _r2)))
                    (progn
                    (return-from jcontinue)))
                (setf _old (aref (aref (JR.lexicalField this 'f_values) _row) _col))
                (setf _strength (/ _r2 (max _d2 0.000001d0)))
                (setf _value (if _erase (min _old (/ _d2 _r2)) (if _additive (+ _old _strength) (max _old _strength))))
                (if (/= _old _value)
                    (progn
                    (setf (aref (aref (JR.lexicalField this 'f_values) _row) _col) _value)
                    (setf (JR.lexicalField this 'f_dirty) t)
                    (setf (JR.lexicalField this 'f_hitboxesDirty) t))))
                    (setf _col (JR.i32 (+ _col 1)))))))
                (setf _row (JR.i32 (+ _row 1)))))))))

    
(unless (fboundp 'jm_spans_1) (defgeneric jm_spans_1 (this p1)))
(defmethod jm_spans_1 ((this GDMarchingField) _vertical)
  (declare (ignorable this _vertical))
  (let (_across _along _step _stride _axis _cells _strips _inverse _result _size _index _fraction _start _previous _wasInside _lo _hi _value _inside _edge _end _thickness _i _offset)
  (declare (ignorable _across _along _step _stride _axis _cells _strips _inverse _result _size _index _fraction _start _previous _wasInside _lo _hi _value _inside _edge _end _thickness _i _offset))
    (block jreturn
        (setf _across (if _vertical (JR.lexicalField this 'f_height) (JR.lexicalField this 'f_width)))
        (setf _along (if _vertical (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height)))
        (setf _step (if _vertical (JR.lexicalField this 'f_cellHeight) (JR.lexicalField this 'f_cellWidth)))
        (setf _stride (if _vertical (JR.lexicalField this 'f_cellWidth) (JR.lexicalField this 'f_cellHeight)))
        (setf _axis (if _vertical 1 0))
        (setf _cells (JR.i32 (- (if _vertical (length (JR.lexicalField this 'f_values)) (length (aref (JR.lexicalField this 'f_values) 0))) 1)))
        (setf _strips (JR.i32 (- (if _vertical (length (aref (JR.lexicalField this 'f_values) 0)) (length (JR.lexicalField this 'f_values))) 1)))
        (setf _inverse (and (not _vertical) (JR.lexicalField this 'f_outside)))
        (setf _result (JR.tagArray "I" (JR.newArray 0 128)))
        (setf _size 0)
        (progn
            (setf _offset 0)
            (block jbreak (loop while (< _offset _along) do
                (block jcontinue
            (setf _index (JR.i32 (/ (coerce _offset 'double-float) _stride)))
            (if (>= _index _strips)
                (progn
                (return-from jbreak)))
            (setf _fraction (min 1 (/ (+ (rem (coerce _offset 'double-float) _stride) 0.5d0) _stride)))
            (setf _start (JR.i32 (- 1)))
            (setf _previous 0.0d0)
            (setf _wasInside nil)
            (progn
                (setf _i 0)
                (block jbreak (loop while (<= _i _cells) do
                    (block jcontinue
                (setf _lo (if _vertical (aref (aref (JR.lexicalField this 'f_values) _i) _index) (aref (aref (JR.lexicalField this 'f_values) _index) _i)))
                (setf _hi (if _vertical (aref (aref (JR.lexicalField this 'f_values) _i) (JR.i32 (+ _index 1))) (aref (aref (JR.lexicalField this 'f_values) (JR.i32 (+ _index 1))) _i)))
                (setf _value (+ _lo (* (- _hi _lo) _fraction)))
                (setf _inside (not (eq _inverse (>= _value (JR.lexicalField this 'f_threshold)))))
                (if (or (not (eq _inside _wasInside)) (and _inside (= _i _cells)))
                    (progn
                    (setf _edge 0)
                    (if (and _inside _wasInside)
                        (progn
                        (setf _edge _across))
                        (if (= _i 0)
                        (progn
                        (setf _edge 0))
                        (progn
                        (setf _edge (min _across (JR.i32 (JR.round (* (+ (coerce (JR.i32 (- _i 1)) 'double-float) (/ (- (JR.lexicalField this 'f_threshold) _previous) (- _value _previous))) _step))))))))
                    (if (and _inside (not _wasInside))
                        (progn
                        (setf _start _edge)))
                    (setf _wasInside _inside)
                    (if (or (not _inside) (= _i _cells))
                        (progn
                        (if (> (JR.i32 (+ _size 4)) (length _result))
                            (progn
                            (setf _result (Arrays.jm_copyOf_2 _result (JR.i32 (* (length _result) 2))))))
                        (setf _end (if _inside _across _edge))
                        (setf _thickness (min 2 (JR.i32 (- _along _offset))))
                        (if (= _end _start)
                            (progn
                            (setf _previous _value)
                            (return-from jcontinue)))
                        (if (and (and (and (>= _size 4) (= (aref _result (JR.i32 (+ (JR.i32 (- _size 4)) _axis))) _start)) (= (aref _result (JR.i32 (+ (JR.i32 (- _size 2)) _axis))) (JR.i32 (- _end _start)))) (= (JR.i32 (+ (aref _result (JR.i32 (- (JR.i32 (- _size 3)) _axis))) (aref _result (JR.i32 (- (JR.i32 (- _size 1)) _axis))))) _offset))
                            (progn
                            (setf (aref _result (JR.i32 (- (JR.i32 (- _size 1)) _axis))) (JR.i32 (+ (aref _result (JR.i32 (- (JR.i32 (- _size 1)) _axis))) _thickness)))
                            (setf _previous _value)
                            (return-from jcontinue)))
                        (setf (aref _result (prog1 _size (setf _size (JR.i32 (+ _size 1))))) (if _vertical _offset _start))
                        (setf (aref _result (prog1 _size (setf _size (JR.i32 (+ _size 1))))) (if _vertical _start _offset))
                        (setf (aref _result (prog1 _size (setf _size (JR.i32 (+ _size 1))))) (if _vertical _thickness (JR.i32 (- _end _start))))
                        (setf (aref _result (prog1 _size (setf _size (JR.i32 (+ _size 1))))) (if _vertical (JR.i32 (- _end _start)) _thickness))))))
                (setf _previous _value))
                    (setf _i (JR.i32 (+ _i 1)))))))
                (setf _offset (JR.i32 (+ _offset 2))))))
        (return-from jreturn (Arrays.jm_copyOf_2 _result _size)))))

    
(unless (fboundp 'jm_draw_0) (defgeneric jm_draw_0 (this)))
(defmethod jm_draw_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let (_top _bottom _start _y _i)
  (declare (ignorable _top _bottom _start _y _i))
    (block jreturn
        (if (JR.lexicalField this 'f_dirty)
            (progn
            (setf (JR.lexicalField this 'f_runs) (jm_spans_1 this nil))
            (if (> (length (JR.lexicalField this 'f_pixels)) 0)
                (progn
                (Arrays.jm_fill_2 (JR.lexicalField this 'f_pixels) 0)
                (setf (JR.lexicalField this 'f_firstRow) (JR.lexicalField this 'f_height))
                (setf (JR.lexicalField this 'f_lastRow) 0)
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_runs))) do
                        (block jcontinue
                    (setf _top (aref (JR.lexicalField this 'f_runs) (JR.i32 (+ _i 1))))
                    (setf _bottom (JR.i32 (+ _top (aref (JR.lexicalField this 'f_runs) (JR.i32 (+ _i 3))))))
                    (setf (JR.lexicalField this 'f_firstRow) (min (JR.lexicalField this 'f_firstRow) _top))
                    (setf (JR.lexicalField this 'f_lastRow) (max (JR.lexicalField this 'f_lastRow) _bottom))
                    (progn
                        (setf _y _top)
                        (block jbreak (loop while (< _y _bottom) do
                            (block jcontinue
                        (setf _start (JR.i32 (+ (JR.i32 (* (JR.lexicalField this 'f_width) _y)) (aref (JR.lexicalField this 'f_runs) _i))))
                        (Arrays.jm_fill_4 (JR.lexicalField this 'f_pixels) _start (JR.i32 (+ _start (aref (JR.lexicalField this 'f_runs) (JR.i32 (+ _i 2))))) (JR.lexicalField this 'f_fill)))
                            (setf _y (JR.i32 (+ _y 1)))))))
                        (setf _i (JR.i32 (+ _i 4))))))))
            (setf (JR.lexicalField this 'f_dirty) nil))))))

    
(unless (fboundp 'jm_updateHitboxes_0) (defgeneric jm_updateHitboxes_0 (this)))
(defmethod jm_updateHitboxes_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (JR.lexicalField this 'f_hitboxesDirty)
            (progn
            (setf (JR.lexicalField this 'f_bounds) (jm_spans_1 this t))
            (setf (JR.lexicalField this 'f_hitboxesDirty) nil))))))

    
(unless (fboundp 'jm_hitboxes_0) (defgeneric jm_hitboxes_0 (this)))
(defmethod jm_hitboxes_0 ((this GDMarchingField))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_bounds)))))

    
(unless (fboundp 'jm_paintFill_1) (defgeneric jm_paintFill_1 (this p1)))
(defmethod jm_paintFill_1 ((this GDMarchingField) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (if (> (JR.lexicalField this 'f_lastRow) (JR.lexicalField this 'f_firstRow))
            (progn
            (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) (JR.i32 (* (JR.lexicalField this 'f_firstRow) (JR.lexicalField this 'f_width))) (JR.lexicalField this 'f_width) 0 (JR.lexicalField this 'f_firstRow) (JR.lexicalField this 'f_width) (JR.i32 (- (JR.lexicalField this 'f_lastRow) (JR.lexicalField this 'f_firstRow))) t))))))

    
(unless (fboundp 'jm_paint_4) (defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(defmethod jm_paint_4 ((this GDMarchingField) _graphics _image _x _y)
  (declare (ignorable this _graphics _image _x _y))
  (let (_spans _i)
  (declare (ignorable _spans _i))
    (block jreturn
        (setf _spans (JR.lexicalField this 'f_runs))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _spans)) do
                (block jcontinue
            (jm_region_7 _image _graphics _x _y (aref _spans _i) (aref _spans (JR.i32 (+ _i 1))) (aref _spans (JR.i32 (+ _i 2))) (aref _spans (JR.i32 (+ _i 3)))))
                (setf _i (JR.i32 (+ _i 4)))))))))


(JR.classPackage "GDMarchingField" "org.allbinary.game.layer")

