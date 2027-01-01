;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Inverse-square samples in scene space. Render and collision share the same threshold contour. 
(ns GDMarchingField)

(JR/register 'GDMarchingField nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDMarchingField/jnew_4 0 0 1 1))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :cellWidth 0.0)
  (JR/fdefault this :cellHeight 0.0)
  (JR/fdefault this :threshold 0.0)
  (JR/fdefault this :outside false)
  (JR/fdefault this :interpolated false)
  (JR/fdefault this :territoryBorder 0.0)
  (JR/fdefault this :values nil)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :runs nil)
  (JR/fdefault this :bounds nil)
  (JR/fdefault this :dirty false)
  (JR/fdefault this :hitboxesDirty false)
  (JR/fdefault this :pixels nil)
  (JR/fdefault this :fill 0)
  (JR/fdefault this :firstRow 0)
  (JR/fdefault this :lastRow 0)
  (JR/fdefault this :floodQueue nil)
    (JR/fset this :threshold 1.0)
    (JR/fset this :territoryBorder 19.0)
    (JR/fset this :runs (JR/anew "INT" 1 0))
    (JR/fset this :bounds (JR/anew "INT" 1 0))
    (JR/fset this :pixels (JR/anew "INT" 1 0))
    (JR/fset this :floodQueue (JR/anew "INT" 1 0))
  this)

    
(defn jm_setFill_4 [this p_red p_green p_blue p_alpha]
  (let [ l_red p_red l_green p_green l_blue p_blue l_alpha p_alpha]
        (JR/fset this :fill (bit-or (bit-or (bit-or (JR/ishl l_alpha 24) (JR/ishl l_red 16)) (JR/ishl l_green 8)) l_blue))
        (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
        (JR/fset this :dirty true)))
(JR/signature 'GDMarchingField :jm_setFill_4 "IIII" 'jm_setFill_4)

    
(defn jm_fillOpacity_0 [this]
  (let []
        (JR/urshift (JR/fget this :fill) 24)))

    
(defn jm_setFillColor_1 [this p_color]
  (let [ l_color p_color l_next (volatile! nil)]
        (vreset! l_next (bit-or (bit-and (JR/fget this :fill) (unchecked-int 0xff000000)) (bit-and l_color (unchecked-int 0xffffff))))
        (if (and (not (== (JR/fget this :fill) @l_next)) (not (JR/eq this (GDMarchingField/jstatic_EMPTY))))
            (do
            (JR/fset this :fill @l_next)
            (JR/fset this :dirty true)))))
(JR/signature 'GDMarchingField :jm_setFillColor_1 "I" 'jm_setFillColor_1)

    
(defn jm_setFillOpacity_1 [this p_opacity]
  (let [ l_opacity p_opacity l_next (volatile! nil)]
        (vreset! l_next (bit-or (bit-and (JR/fget this :fill) (unchecked-int 0xffffff)) (JR/ishl (max 0 (min 255 l_opacity)) 24)))
        (if (and (not (== (JR/fget this :fill) @l_next)) (not (JR/eq this (GDMarchingField/jstatic_EMPTY))))
            (do
            (JR/fset this :fill @l_next)
            (JR/fset this :dirty true)))))
(JR/signature 'GDMarchingField :jm_setFillOpacity_1 "I" 'jm_setFillOpacity_1)

    
(defn jm_threshold_0 [this]
  (let []
        (JR/fget this :threshold)))

    
(defn jm_cellWidth_0 [this]
  (let []
        (JR/fget this :cellWidth)))

    
(defn jm_cellHeight_0 [this]
  (let []
        (JR/fget this :cellHeight)))

    
(defn jm_fillOutside_0 [this]
  (let []
        (JR/fget this :outside)))

    
(defn jm_setInterpolated_1 [this p_value]
  (let [ l_value p_value]
        (JR/fset this :interpolated l_value)))
(JR/signature 'GDMarchingField :jm_setInterpolated_1 "Z" 'jm_setInterpolated_1)

    
(defn jm_setThreshold_1 [this p_threshold]
  (let [ l_threshold p_threshold]
        (if (and (not (JR/eq this (GDMarchingField/jstatic_EMPTY))) (not (== (JR/fget this :threshold) l_threshold)))
            (do
            (JR/fset this :threshold l_threshold)
            (JR/fset this :dirty true)
            (JR/fset this :hitboxesDirty true)))))
(JR/signature 'GDMarchingField :jm_setThreshold_1 "D" 'jm_setThreshold_1)

    
(defn jm_setFillOutside_1 [this p_value]
  (let [ l_value p_value]
        (if (and (not (JR/eq this (GDMarchingField/jstatic_EMPTY))) (not= (JR/fget this :outside) l_value))
            (do
            (JR/fset this :outside l_value)
            (JR/fset this :dirty true)))))
(JR/signature 'GDMarchingField :jm_setFillOutside_1 "Z" 'jm_setFillOutside_1)

    
(defn jm_setCellSize_2 [this p_width p_height]
  (let [ l_width p_width l_height p_height](JR/method
        (if (or (or (or (or (JR/eq this (GDMarchingField/jstatic_EMPTY)) (< l_width 1.0)) (< l_height 1.0)) (java.lang.Double/isNaN l_width)) (java.lang.Double/isNaN l_height))
            (do
            (JR/jreturn)))
        (if (or (not (== l_width (JR/fget this :cellWidth))) (not (== l_height (JR/fget this :cellHeight))))
            (do
            (JR/fset this :cellWidth l_width)
            (JR/fset this :cellHeight l_height)
            (if (JR/fget this :interpolated)
                (do
                (GDMarchingField/jm_clear_0 this)))
            (JR/fset this :dirty true)
            (JR/fset this :hitboxesDirty true))))))
(JR/signature 'GDMarchingField :jm_setCellSize_2 "DD" 'jm_setCellSize_2)

    
(defn jm_valueAt_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_column (volatile! nil) l_row (volatile! nil) l_gridX (volatile! nil) l_gridY (volatile! nil) l_weighted (volatile! nil) l_total (volatile! nil) l_distance (volatile! nil) l_u (volatile! nil) l_v (volatile! nil)](JR/method
        (vreset! l_column (JR/d2i (java.lang.Math/floor (double (/ (double l_x) (JR/fget this :cellWidth))))))
        (vreset! l_row (JR/d2i (java.lang.Math/floor (double (/ (double l_y) (JR/fget this :cellHeight))))))
        (if (or (or (or (< @l_row 0) (< @l_column 0)) (>= @l_row (JR/alen (JR/fget this :values)))) (>= @l_column (JR/alen (JR/aget* (JR/fget this :values) 0))))
            (do
            (JR/jreturn 0.0)))
        (if (not (JR/fget this :interpolated))
            (do
            (JR/jreturn (JR/aget* (JR/aget* (JR/fget this :values) @l_row) @l_column))))
        (if (or (>= (unchecked-int (unchecked-add @l_row 1)) (GDMarchingField/jm_rows_0 this)) (>= (unchecked-int (unchecked-add @l_column 1)) (GDMarchingField/jm_columns_0 this)))
            (do
            (JR/jreturn 0.0)))
        (vreset! l_gridX (/ (double l_x) (JR/fget this :cellWidth)))
        (vreset! l_gridY (/ (double l_y) (JR/fget this :cellHeight)))
        (vreset! l_weighted 0.0)
        (vreset! l_total 0.0)
        (do (vreset! l_v @l_row)
            (JR/jfor false false (<= @l_v (unchecked-int (unchecked-add @l_row 1))) (do (JR/vinc l_v 1 :int false))
            (do (vreset! l_u @l_column)
                (JR/jfor false false (<= @l_u (unchecked-int (unchecked-add @l_column 1))) (do (JR/vinc l_u 1 :int false))
                (vreset! l_distance (java.lang.Math/hypot (double (- (double (JR/c2i @l_u)) @l_gridX)) (double (- (double (JR/c2i @l_v)) @l_gridY))))
                (if (== @l_distance 0.0)
                    (do
                    (JR/jreturn (JR/aget* (JR/aget* (JR/fget this :values) @l_v) @l_u))))
                (vreset! l_weighted (JR/add @l_weighted (/ (double (JR/aget* (JR/aget* (JR/fget this :values) @l_v) @l_u)) @l_distance)))
                (vreset! l_total (JR/add @l_total (/ (double 1.0) @l_distance)))))))
        (/ (double @l_weighted) @l_total))))
(JR/signature 'GDMarchingField :jm_valueAt_2 "DD" 'jm_valueAt_2)

    
(defn jm_contains_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y](JR/method
        (if (and (JR/fget this :interpolated) (JR/fget this :outside))
            (do
            (JR/jreturn (< (GDMarchingField/jm_valueAt_2 this l_x l_y) (JR/fget this :threshold)))))
        (> (GDMarchingField/jm_valueAt_2 this l_x l_y) (JR/fget this :threshold)))))
(JR/signature 'GDMarchingField :jm_contains_2 "DD" 'jm_contains_2)

    
(defn jm_initializeTerritory_1 [this p_border]
  (let [ l_border p_border](JR/method
        (if (JR/eq this (GDMarchingField/jstatic_EMPTY))
            (do
            (JR/jreturn)))
        (JR/fset this :territoryBorder l_border)
        (GDMarchingField/jm_clear_0 this)
        (GDMarchingField/jm_stroke_7 this 0 0 (JR/fget this :width) 0 l_border 1.5 false)
        (GDMarchingField/jm_stroke_7 this (JR/fget this :width) 0 (JR/fget this :width) (JR/fget this :height) l_border 1.5 false)
        (GDMarchingField/jm_stroke_7 this (JR/fget this :width) (JR/fget this :height) 0 (JR/fget this :height) l_border 1.5 false)
        (GDMarchingField/jm_stroke_7 this 0 (JR/fget this :height) 0 0 l_border 1.5 false)
        (GDMarchingField/jm_draw_0 this)
        (GDMarchingField/jm_updateHitboxes_0 this))))
(JR/signature 'GDMarchingField :jm_initializeTerritory_1 "D" 'jm_initializeTerritory_1)

    
(defn jm_completion_0 [this]
  (let [ l_start (volatile! nil) l_strideX (volatile! nil) l_strideY (volatile! nil) l_count (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)]
        (vreset! l_start (* (JR/fget this :territoryBorder) 1.5))
        (vreset! l_strideX (/ (double (- (double (JR/c2i (JR/fget this :width))) (* 2.0 @l_start))) 9.0))
        (vreset! l_strideY (/ (double (- (double (JR/c2i (JR/fget this :height))) (* 2.0 @l_start))) 9.0))
        (vreset! l_count 0)
        (do (vreset! l_y 0)
            (JR/jfor false false (< @l_y 10) (do (JR/vinc l_y 1 :int false))
            (do (vreset! l_x 0)
                (JR/jfor false false (< @l_x 10) (do (JR/vinc l_x 1 :int false))
                (if (> (GDMarchingField/jm_valueAt_2 this (JR/add @l_start (* (double (JR/c2i @l_x)) @l_strideX)) (JR/add @l_start (* (double (JR/c2i @l_y)) @l_strideY))) 1.0)
                    (do
                    (JR/vinc l_count 1 :int false)))))))
        @l_count))

    
(defn jm_visit_6 [this p_x p_y p_threshold p_fillValue p_erase p_count]
  (let [ l_x p_x l_y p_y l_threshold p_threshold l_fillValue p_fillValue l_erase p_erase l_count p_count l_old (volatile! nil)](JR/method
        (if (or (or (or (< l_x 0) (>= l_x (GDMarchingField/jm_columns_0 this))) (< l_y 0)) (>= l_y (GDMarchingField/jm_rows_0 this)))
            (do
            (JR/jreturn l_count)))
        (vreset! l_old (JR/aget* (JR/aget* (JR/fget this :values) l_y) l_x))
        (if (or (== @l_old l_fillValue) (if l_erase (<= @l_old l_threshold) (>= @l_old l_threshold)))
            (do
            (JR/jreturn l_count)))
        (JR/aset* (JR/aget* (JR/fget this :values) l_y) l_x l_fillValue)
        (JR/aset* (JR/fget this :floodQueue) l_count (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply l_y (GDMarchingField/jm_columns_0 this))) l_x)))
        (unchecked-int (unchecked-add l_count 1)))))
(JR/signature 'GDMarchingField :jm_visit_6 "IIDDZI" 'jm_visit_6)

    
(defn jm_flood_6 [this p_originX p_originY p_limit p_thickness p_cappingRatio p_erase]
  (let [ l_originX p_originX l_originY p_originY l_limit p_limit l_thickness p_thickness l_cappingRatio p_cappingRatio l_erase p_erase l_columns (volatile! nil) l_rows (volatile! nil) l_radius (volatile! nil) l_fillValue (volatile! nil) l_count (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_i (volatile! nil)](JR/method
        (if (JR/eq this (GDMarchingField/jstatic_EMPTY))
            (do
            (JR/jreturn)))
        (vreset! l_columns (GDMarchingField/jm_columns_0 this))
        (vreset! l_rows (GDMarchingField/jm_rows_0 this))
        (if (< (JR/alen (JR/fget this :floodQueue)) (unchecked-int (unchecked-multiply @l_rows @l_columns)))
            (do
            (JR/fset this :floodQueue (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_rows @l_columns))))))
        (vreset! l_radius (/ (double l_thickness) (JR/fget this :cellWidth)))
        (vreset! l_fillValue (if l_erase 0 (max l_limit (* (* (* @l_radius @l_radius) 1024.0) 1024.0))))
        (vreset! l_count (GDMarchingField/jm_visit_6 this (JR/i32 (java.lang.Math/round (double (/ (double l_originX) (JR/fget this :cellWidth))))) (JR/i32 (java.lang.Math/round (double (/ (double l_originY) (JR/fget this :cellHeight))))) l_limit @l_fillValue l_erase 0))
        (if (== @l_count 0)
            (do
            (JR/jreturn)))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i @l_count) (do (JR/vinc l_i 1 :int false))
            (vreset! l_x (rem (JR/aget* (JR/fget this :floodQueue) @l_i) @l_columns))
            (vreset! l_y (JR/idiv (JR/aget* (JR/fget this :floodQueue) @l_i) @l_columns))
            (vreset! l_count (GDMarchingField/jm_visit_6 this (unchecked-int (unchecked-subtract @l_x 1)) @l_y l_limit @l_fillValue l_erase @l_count))
            (vreset! l_count (GDMarchingField/jm_visit_6 this (unchecked-int (unchecked-add @l_x 1)) @l_y l_limit @l_fillValue l_erase @l_count))
            (vreset! l_count (GDMarchingField/jm_visit_6 this @l_x (unchecked-int (unchecked-subtract @l_y 1)) l_limit @l_fillValue l_erase @l_count))
            (vreset! l_count (GDMarchingField/jm_visit_6 this @l_x (unchecked-int (unchecked-add @l_y 1)) l_limit @l_fillValue l_erase @l_count))))
        (if (and (> l_cappingRatio 0.0) (> l_thickness 0.0))
            (do
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i @l_count) (do (JR/vinc l_i 1 :int false))
                (vreset! l_x (rem (JR/aget* (JR/fget this :floodQueue) @l_i) @l_columns))
                (vreset! l_y (JR/idiv (JR/aget* (JR/fget this :floodQueue) @l_i) @l_columns))
                (if (or (or (or (and (> @l_x 0) (not (== (JR/aget* (JR/aget* (JR/fget this :values) @l_y) (unchecked-int (unchecked-subtract @l_x 1))) @l_fillValue))) (and (< (unchecked-int (unchecked-add @l_x 1)) @l_columns) (not (== (JR/aget* (JR/aget* (JR/fget this :values) @l_y) (unchecked-int (unchecked-add @l_x 1))) @l_fillValue)))) (and (> @l_y 0) (not (== (JR/aget* (JR/aget* (JR/fget this :values) (unchecked-int (unchecked-subtract @l_y 1))) @l_x) @l_fillValue)))) (and (< (unchecked-int (unchecked-add @l_y 1)) @l_rows) (not (== (JR/aget* (JR/aget* (JR/fget this :values) (unchecked-int (unchecked-add @l_y 1))) @l_x) @l_fillValue))))
                    (do
                    (GDMarchingField/jm_stroke_7 this (* (double (JR/c2i @l_x)) (JR/fget this :cellWidth)) (* (double (JR/c2i @l_y)) (JR/fget this :cellHeight)) (* (double (JR/c2i @l_x)) (JR/fget this :cellWidth)) (* (double (JR/c2i @l_y)) (JR/fget this :cellHeight)) l_thickness l_cappingRatio l_erase)
                    (JR/aset* (JR/aget* (JR/fget this :values) @l_y) @l_x @l_fillValue)))))))
        (JR/fset this :dirty true)
        (JR/fset this :hitboxesDirty true))))
(JR/signature 'GDMarchingField :jm_flood_6 "DDDDDZ" 'jm_flood_6)

    
(defn jm_width_0 [this]
  (let []
        (JR/fget this :width)))

    
(defn jm_height_0 [this]
  (let []
        (JR/fget this :height)))

    
(defn jm_columns_0 [this]
  (let []
        (JR/alen (JR/aget* (JR/fget this :values) 0))))

    
(defn jm_rows_0 [this]
  (let []
        (JR/alen (JR/fget this :values))))

    
(defn jm_setGridValue_3 [this p_column p_row p_value]
  (let [ l_column p_column l_row p_row l_value p_value](JR/method
        (if (or (or (or (or (JR/eq this (GDMarchingField/jstatic_EMPTY)) (< l_column 0)) (< l_row 0)) (>= l_column (GDMarchingField/jm_columns_0 this))) (>= l_row (GDMarchingField/jm_rows_0 this)))
            (do
            (JR/jreturn)))
        (if (not (== (JR/aget* (JR/aget* (JR/fget this :values) l_row) l_column) l_value))
            (do
            (JR/aset* (JR/aget* (JR/fget this :values) l_row) l_column l_value)
            (JR/fset this :dirty true)
            (JR/fset this :hitboxesDirty true))))))
(JR/signature 'GDMarchingField :jm_setGridValue_3 "IID" 'jm_setGridValue_3)

    
(defn jm_transform_2 [this p_coefficient p_offset]
  (let [ l_coefficient p_coefficient l_offset p_offset l_x (volatile! nil) l_ (volatile! nil) l_row (volatile! nil)](JR/method
        (if (JR/eq this (GDMarchingField/jstatic_EMPTY))
            (do
            (JR/jreturn)))
        (let [jfe_N76363 (JR/fget this :values) jfi_N76363 (volatile! 0)]
            (JR/jfor false false (< @jfi_N76363 (JR/alen jfe_N76363)) (vswap! jfi_N76363 inc) (vreset! l_row (JR/aget* jfe_N76363 @jfi_N76363))
            (do (vreset! l_x 0)
                (JR/jfor false false (< @l_x (JR/alen @l_row)) (do (JR/vinc l_x 1 :int false))
                (JR/aset* @l_row @l_x (if (== l_coefficient 0.0) l_offset (JR/add (* l_coefficient (JR/aget* @l_row @l_x)) l_offset)))))))
        (JR/fset this :dirty true)
        (JR/fset this :hitboxesDirty true))))
(JR/signature 'GDMarchingField :jm_transform_2 "DD" 'jm_transform_2)

    
(defn jm_clamp_2 [this p_minimum p_maximum]
  (let [ l_minimum p_minimum l_maximum p_maximum l_x (volatile! nil) l_ (volatile! nil) l_row (volatile! nil)](JR/method
        (if (JR/eq this (GDMarchingField/jstatic_EMPTY))
            (do
            (JR/jreturn)))
        (let [jfe_N76756 (JR/fget this :values) jfi_N76756 (volatile! 0)]
            (JR/jfor false false (< @jfi_N76756 (JR/alen jfe_N76756)) (vswap! jfi_N76756 inc) (vreset! l_row (JR/aget* jfe_N76756 @jfi_N76756))
            (do (vreset! l_x 0)
                (JR/jfor false false (< @l_x (JR/alen @l_row)) (do (JR/vinc l_x 1 :int false))
                (JR/aset* @l_row @l_x (max l_minimum (min l_maximum (JR/aget* @l_row @l_x))))))))
        (JR/fset this :dirty true)
        (JR/fset this :hitboxesDirty true))))
(JR/signature 'GDMarchingField :jm_clamp_2 "DD" 'jm_clamp_2)

    
(defn jm_combine_3 [p_old p_value p_operation]
  (let [this nil l_old p_old l_value p_value l_operation p_operation](JR/method
        (let [jswitch l_operation]
            (cond
            (or (JR/case-eq jswitch "Addition")) (do
                (JR/jreturn (JR/add l_old l_value)))
            (or (JR/case-eq jswitch "Subtraction")) (do
                (JR/jreturn (- l_old l_value)))
            (or (JR/case-eq jswitch "Multiplication")) (do
                (JR/jreturn (* l_old l_value)))
            (or (JR/case-eq jswitch "Minimum")) (do
                (JR/jreturn (min l_old l_value)))
            :else (do
                (JR/jreturn (max l_old l_value))))))))

    
(defn jm_hill_7 [this p_centerX p_centerY p_height p_radius p_opacity p_cappingRatio p_operation]
  (let [ l_centerX p_centerX l_centerY p_centerY l_height p_height l_radius p_radius l_opacity p_opacity l_cappingRatio p_cappingRatio l_operation p_operation l_peak (volatile! nil) l_scale (volatile! nil) l_reach (volatile! nil) l_firstX (volatile! nil) l_lastX (volatile! nil) l_firstY (volatile! nil) l_lastY (volatile! nil) l_dy (volatile! nil) l_dx (volatile! nil) l_distanceSquared (volatile! nil) l_strength (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)](JR/method
        (if (or (JR/eq this (GDMarchingField/jstatic_EMPTY)) (<= l_radius 0.0))
            (do
            (JR/jreturn)))
        (vreset! l_peak (max 1 l_height))
        (vreset! l_scale (/ (double (* (* (java.lang.Math/log (double @l_peak)) (JR/fget this :cellWidth)) (JR/fget this :cellWidth))) (* l_radius l_radius)))
        (vreset! l_reach (* l_radius l_cappingRatio))
        (vreset! l_firstX (max 0 (JR/d2i (java.lang.Math/floor (double (/ (double (- l_centerX @l_reach)) (JR/fget this :cellWidth)))))))
        (vreset! l_lastX (min (unchecked-int (unchecked-subtract (GDMarchingField/jm_columns_0 this) 1)) (JR/d2i (java.lang.Math/ceil (double (/ (double (JR/add l_centerX @l_reach)) (JR/fget this :cellWidth)))))))
        (vreset! l_firstY (max 0 (JR/d2i (java.lang.Math/floor (double (/ (double (- l_centerY @l_reach)) (JR/fget this :cellHeight)))))))
        (vreset! l_lastY (min (unchecked-int (unchecked-subtract (GDMarchingField/jm_rows_0 this) 1)) (JR/d2i (java.lang.Math/ceil (double (/ (double (JR/add l_centerY @l_reach)) (JR/fget this :cellHeight)))))))
        (do (vreset! l_y @l_firstY)
            (JR/jfor false false (<= @l_y @l_lastY) (do (JR/vinc l_y 1 :int false))
            (vreset! l_dy (- (double (JR/c2i @l_y)) (/ (double l_centerY) (JR/fget this :cellHeight))))
            (do (vreset! l_x @l_firstX)
                (JR/jfor false false (<= @l_x @l_lastX) (do (JR/vinc l_x 1 :int false))
                (vreset! l_dx (- (double (JR/c2i @l_x)) (/ (double l_centerX) (JR/fget this :cellWidth))))
                (vreset! l_distanceSquared (max (/ (double 1.0) (double (JR/c2i (unchecked-int (unchecked-multiply 1024 1024))))) (JR/add (* @l_dx @l_dx) (* @l_dy @l_dy))))
                (vreset! l_strength (* (* l_opacity @l_peak) (java.lang.Math/exp (double (* (- @l_distanceSquared) @l_scale)))))
                (GDMarchingField/jm_setGridValue_3 this @l_x @l_y (GDMarchingField/jm_combine_3 (JR/aget* (JR/aget* (JR/fget this :values) @l_y) @l_x) @l_strength l_operation)))))))))
(JR/signature 'GDMarchingField :jm_hill_7 "DDDDDDLjava/lang/String;" 'jm_hill_7)

    
(defn jm_normal_3 [this p_pointX p_pointY p_component]
  (let [ l_pointX p_pointX l_pointY p_pointY l_component p_component l_gridX (volatile! nil) l_gridY (volatile! nil) l_column (volatile! nil) l_row (volatile! nil) l_nx (volatile! nil) l_ny (volatile! nil) l_nz (volatile! nil) l_z (volatile! nil) l_left (volatile! nil) l_right (volatile! nil) l_top (volatile! nil) l_bottom (volatile! nil) l_l (volatile! nil) l_r (volatile! nil) l_t (volatile! nil) l_b (volatile! nil) l_distance (volatile! nil) l_weight (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_length (volatile! nil)](JR/method
        (if (or (or (or (< l_pointX 0.0) (< l_pointY 0.0)) (> l_pointX (double (JR/c2i (JR/fget this :width))))) (> l_pointY (double (JR/c2i (JR/fget this :height)))))
            (do
            (JR/jreturn 0.0)))
        (if (or (< (GDMarchingField/jm_rows_0 this) 3) (< (GDMarchingField/jm_columns_0 this) 3))
            (do
            (JR/jreturn (double (JR/c2i (if (== l_component 2) 1 0))))))
        (vreset! l_gridX (max 1 (min (unchecked-int (unchecked-subtract (GDMarchingField/jm_columns_0 this) 2)) (/ (double l_pointX) (JR/fget this :cellWidth)))))
        (vreset! l_gridY (max 1 (min (unchecked-int (unchecked-subtract (GDMarchingField/jm_rows_0 this) 2)) (/ (double l_pointY) (JR/fget this :cellHeight)))))
        (vreset! l_column (JR/d2i @l_gridX))
        (vreset! l_row (JR/d2i @l_gridY))
        (vreset! l_nx 0.0)
        (vreset! l_ny 0.0)
        (vreset! l_nz 0.0)
        (do (vreset! l_y @l_row)
            (JR/jfor false false (<= (double (JR/c2i @l_y)) (java.lang.Math/ceil (double @l_gridY))) (do (JR/vinc l_y 1 :int false))
            (do (vreset! l_x @l_column)
                (JR/jfor false false (<= (double (JR/c2i @l_x)) (java.lang.Math/ceil (double @l_gridX))) (do (JR/vinc l_x 1 :int false))
                (vreset! l_z (JR/aget* (JR/aget* (JR/fget this :values) @l_y) @l_x))
                (vreset! l_left (- (JR/aget* (JR/aget* (JR/fget this :values) @l_y) (unchecked-int (unchecked-subtract @l_x 1))) @l_z))
                (vreset! l_right (- (JR/aget* (JR/aget* (JR/fget this :values) @l_y) (unchecked-int (unchecked-add @l_x 1))) @l_z))
                (vreset! l_top (- (JR/aget* (JR/aget* (JR/fget this :values) (unchecked-int (unchecked-subtract @l_y 1))) @l_x) @l_z))
                (vreset! l_bottom (- (JR/aget* (JR/aget* (JR/fget this :values) (unchecked-int (unchecked-add @l_y 1))) @l_x) @l_z))
                (vreset! l_l (/ (double 1.0) (java.lang.Math/hypot (double 1) (double @l_left))))
                (vreset! l_r (/ (double 1.0) (java.lang.Math/hypot (double 1) (double @l_right))))
                (vreset! l_t (/ (double 1.0) (java.lang.Math/hypot (double 1) (double @l_top))))
                (vreset! l_b (/ (double 1.0) (java.lang.Math/hypot (double 1) (double @l_bottom))))
                (vreset! l_distance (java.lang.Math/hypot (double (- @l_gridX (double (JR/c2i @l_x)))) (double (- @l_gridY (double (JR/c2i @l_y))))))
                (vreset! l_weight (if (== @l_distance 0.0) 1 (/ (double 1.0) @l_distance)))
                (vreset! l_nx (JR/add @l_nx (* (* (- (* @l_left @l_l) (* @l_right @l_r)) (JR/add @l_t @l_b)) @l_weight)))
                (vreset! l_ny (JR/add @l_ny (* (* (- (* @l_top @l_t) (* @l_bottom @l_b)) (JR/add @l_l @l_r)) @l_weight)))
                (vreset! l_nz (JR/add @l_nz (* (* (JR/add @l_l @l_r) (JR/add @l_t @l_b)) @l_weight)))))))
        (vreset! l_length (java.lang.Math/sqrt (double (JR/add (JR/add (* @l_nx @l_nx) (* @l_ny @l_ny)) (* @l_nz @l_nz)))))
        (if (== @l_length 0.0)
            (do
            (JR/jreturn (double (JR/c2i (if (== l_component 2) 1 0))))))
        (/ (double (if (== l_component 0) @l_nx (if (== l_component 1) @l_ny @l_nz))) @l_length))))
(JR/signature 'GDMarchingField :jm_normal_3 "DDI" 'jm_normal_3)

    
(defn jm_merge_2 [this p_source p_operation]
  (let [ l_source p_source l_operation p_operation l_rows (volatile! nil) l_columns (volatile! nil) l_output (volatile! nil) l_input (volatile! nil) l_old (volatile! nil) l_value (volatile! nil) l_column (volatile! nil) l_row (volatile! nil)](JR/method
        (if (or (JR/eq this (GDMarchingField/jstatic_EMPTY)) (JR/eq l_source (GDMarchingField/jstatic_EMPTY)))
            (do
            (JR/jreturn)))
        (vreset! l_rows (min (JR/alen (JR/fget this :values)) (JR/alen (JR/fget l_source :values))))
        (vreset! l_columns (min (JR/alen (JR/aget* (JR/fget this :values) 0)) (JR/alen (JR/aget* (JR/fget l_source :values) 0))))
        (do (vreset! l_row 0)
            (JR/jfor false false (< @l_row @l_rows) (do (JR/vinc l_row 1 :int false))
            (vreset! l_output (JR/aget* (JR/fget this :values) @l_row))
            (vreset! l_input (JR/aget* (JR/fget l_source :values) @l_row))
            (do (vreset! l_column 0)
                (JR/jfor false false (< @l_column @l_columns) (do (JR/vinc l_column 1 :int false))
                (vreset! l_old (JR/aget* @l_output @l_column))
                (vreset! l_value (JR/aget* @l_input @l_column))
                (JR/aset* @l_output @l_column (GDMarchingField/jm_combine_3 @l_old @l_value l_operation))
                (if (not (== (JR/aget* @l_output @l_column) @l_old))
                    (do
                    (JR/fset this :dirty true)
                    (JR/fset this :hitboxesDirty true))))))))))
(JR/signature 'GDMarchingField :jm_merge_2 "Lorg/allbinary/game/layer/GDMarchingField;Ljava/lang/String;" 'jm_merge_2)

    
(defn jm_clear_0 [this]
  (let [ l_columns (volatile! nil) l_rows (volatile! nil) l_ (volatile! nil) l_row (volatile! nil)]
        (vreset! l_columns (unchecked-int (unchecked-add 1 (JR/d2i (java.lang.Math/ceil (double (/ (double (double (JR/c2i (JR/fget this :width)))) (JR/fget this :cellWidth))))))))
        (vreset! l_rows (unchecked-int (unchecked-add 1 (JR/d2i (java.lang.Math/ceil (double (/ (double (double (JR/c2i (JR/fget this :height)))) (JR/fget this :cellHeight))))))))
        (if (or (not (== (JR/alen (JR/fget this :values)) @l_rows)) (not (== (JR/alen (JR/aget* (JR/fget this :values) 0)) @l_columns)))
            (do
            (JR/fset this :values (JR/anew "DOUBLE" 2 @l_rows @l_columns)))
            (do
            (let [jfe_N82530 (JR/fget this :values) jfi_N82530 (volatile! 0)]
                (JR/jfor false false (< @jfi_N82530 (JR/alen jfe_N82530)) (vswap! jfi_N82530 inc) (vreset! l_row (JR/aget* jfe_N82530 @jfi_N82530))
                (java.util.Arrays/fill @l_row 0.0)))))
        (JR/fset this :dirty true)
        (JR/fset this :hitboxesDirty true)))

    
(defn jinit_4 [this p_width p_height p_cellWidth p_cellHeight]
  (let [ l_width p_width l_height p_height l_cellWidth p_cellWidth l_cellHeight p_cellHeight]
    nil (jinitfields this)
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :cellWidth (max 1 l_cellWidth))
        (JR/fset this :cellHeight (max 1 l_cellHeight))
        (JR/fset this :values (JR/anew "DOUBLE" 2 (unchecked-int (unchecked-add 1 (JR/d2i (java.lang.Math/ceil (double (/ (double (double (JR/c2i l_height))) (JR/fget this :cellHeight))))))) (unchecked-int (unchecked-add 1 (JR/d2i (java.lang.Math/ceil (double (/ (double (double (JR/c2i l_width))) (JR/fget this :cellWidth))))))))))
  this)

(defn jnew_4 [p_width p_height p_cellWidth p_cellHeight ]
  (let [o (JR/alloc 'GDMarchingField)] (jinit_4 o p_width p_height p_cellWidth p_cellHeight) o))

    
(defn jm_stroke_7 [this p_startX p_startY p_endX p_endY p_radius p_cap p_erase]
  (let [ l_startX p_startX l_startY p_startY l_endX p_endX l_endY p_endY l_radius p_radius l_cap p_cap l_erase p_erase]
        (GDMarchingField/jm_stroke_8 this l_startX l_startY l_endX l_endY l_radius l_cap l_erase false)))
(JR/signature 'GDMarchingField :jm_stroke_7 "DDDDDDZ" 'jm_stroke_7)

    
(defn jm_stroke_8 [this p_startX p_startY p_endX p_endY p_radius p_cap p_erase p_additive]
  (let [ l_startX p_startX l_startY p_startY l_endX p_endX l_endY p_endY l_radius p_radius l_cap p_cap l_erase p_erase l_additive p_additive l_dx (volatile! nil) l_dy (volatile! nil) l_length2 (volatile! nil) l_r2 (volatile! nil) l_reach (volatile! nil) l_firstX (volatile! nil) l_lastX (volatile! nil) l_firstY (volatile! nil) l_lastY (volatile! nil) l_y (volatile! nil) l_x (volatile! nil) l_t (volatile! nil) l_a (volatile! nil) l_b (volatile! nil) l_d2 (volatile! nil) l_old (volatile! nil) l_strength (volatile! nil) l_value (volatile! nil) l_col (volatile! nil) l_row (volatile! nil)](JR/method
        (if (or (<= l_radius 0.0) (JR/eq this (GDMarchingField/jstatic_EMPTY)))
            (do
            (JR/jreturn)))
        (vreset! l_dx (- l_endX l_startX))
        (vreset! l_dy (- l_endY l_startY))
        (vreset! l_length2 (JR/add (* @l_dx @l_dx) (* @l_dy @l_dy)))
        (vreset! l_r2 (* l_radius l_radius))
        (vreset! l_reach (if (<= l_cap 0.0) java.lang.Double/POSITIVE_INFINITY (* l_cap l_radius)))
        (vreset! l_firstX (max 0 (JR/d2i (java.lang.Math/ceil (double (/ (double (- (min l_startX l_endX) @l_reach)) (JR/fget this :cellWidth)))))))
        (vreset! l_lastX (min (unchecked-int (unchecked-subtract (JR/alen (JR/aget* (JR/fget this :values) 0)) 1)) (JR/d2i (java.lang.Math/floor (double (/ (double (JR/add (max l_startX l_endX) @l_reach)) (JR/fget this :cellWidth)))))))
        (vreset! l_firstY (max 0 (JR/d2i (java.lang.Math/ceil (double (/ (double (- (min l_startY l_endY) @l_reach)) (JR/fget this :cellHeight)))))))
        (vreset! l_lastY (min (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :values)) 1)) (JR/d2i (java.lang.Math/floor (double (/ (double (JR/add (max l_startY l_endY) @l_reach)) (JR/fget this :cellHeight)))))))
        (do (vreset! l_row @l_firstY)
            (JR/jfor false false (<= @l_row @l_lastY) (do (JR/vinc l_row 1 :int false))
            (vreset! l_y (- (* (double (JR/c2i @l_row)) (JR/fget this :cellHeight)) l_startY))
            (do (vreset! l_col @l_firstX)
                (JR/jfor false true (<= @l_col @l_lastX) (do (JR/vinc l_col 1 :int false))
                (vreset! l_x (- (* (double (JR/c2i @l_col)) (JR/fget this :cellWidth)) l_startX))
                (vreset! l_t (if (== @l_length2 0.0) 0 (max 0 (min 1 (/ (double (JR/add (* @l_x @l_dx) (* @l_y @l_dy))) @l_length2)))))
                (vreset! l_a (- @l_x (* @l_t @l_dx)))
                (vreset! l_b (- @l_y (* @l_t @l_dy)))
                (vreset! l_d2 (JR/add (* @l_a @l_a) (* @l_b @l_b)))
                (if (and (> l_cap 0.0) (> @l_d2 (* (* l_cap l_cap) @l_r2)))
                    (do
                    (JR/jcontinue)))
                (vreset! l_old (JR/aget* (JR/aget* (JR/fget this :values) @l_row) @l_col))
                (vreset! l_strength (/ (double @l_r2) (max @l_d2 0.000001)))
                (vreset! l_value (if l_erase (min @l_old (/ (double @l_d2) @l_r2)) (if l_additive (JR/add @l_old @l_strength) (max @l_old @l_strength))))
                (if (not (== @l_old @l_value))
                    (do
                    (JR/aset* (JR/aget* (JR/fget this :values) @l_row) @l_col @l_value)
                    (JR/fset this :dirty true)
                    (JR/fset this :hitboxesDirty true))))))))))
(JR/signature 'GDMarchingField :jm_stroke_8 "DDDDDDZZ" 'jm_stroke_8)

    
(defn jm_spans_1 [this p_vertical]
  (let [ l_vertical p_vertical l_across (volatile! nil) l_along (volatile! nil) l_step (volatile! nil) l_stride (volatile! nil) l_axis (volatile! nil) l_cells (volatile! nil) l_strips (volatile! nil) l_inverse (volatile! nil) l_result (volatile! nil) l_size (volatile! nil) l_index (volatile! nil) l_fraction (volatile! nil) l_start (volatile! nil) l_previous (volatile! nil) l_wasInside (volatile! nil) l_lo (volatile! nil) l_hi (volatile! nil) l_value (volatile! nil) l_inside (volatile! nil) l_edge (volatile! nil) l_end (volatile! nil) l_thickness (volatile! nil) l_i (volatile! nil) l_offset (volatile! nil)]
        (vreset! l_across (if l_vertical (JR/fget this :height) (JR/fget this :width)))
        (vreset! l_along (if l_vertical (JR/fget this :width) (JR/fget this :height)))
        (vreset! l_step (if l_vertical (JR/fget this :cellHeight) (JR/fget this :cellWidth)))
        (vreset! l_stride (if l_vertical (JR/fget this :cellWidth) (JR/fget this :cellHeight)))
        (vreset! l_axis (if l_vertical 1 0))
        (vreset! l_cells (unchecked-int (unchecked-subtract (if l_vertical (JR/alen (JR/fget this :values)) (JR/alen (JR/aget* (JR/fget this :values) 0))) 1)))
        (vreset! l_strips (unchecked-int (unchecked-subtract (if l_vertical (JR/alen (JR/aget* (JR/fget this :values) 0)) (JR/alen (JR/fget this :values))) 1)))
        (vreset! l_inverse (and (not l_vertical) (JR/fget this :outside)))
        (vreset! l_result (JR/anew "INT" 1 128))
        (vreset! l_size 0)
        (do (vreset! l_offset 0)
            (JR/jfor true false (< @l_offset @l_along) (do (vreset! l_offset (unchecked-int (unchecked-add @l_offset 2))))
            (vreset! l_index (JR/d2i (/ (double (double (JR/c2i @l_offset))) @l_stride)))
            (if (>= @l_index @l_strips)
                (do
                (JR/jbreak)))
            (vreset! l_fraction (min 1 (/ (double (JR/add (rem (double (JR/c2i @l_offset)) @l_stride) 0.5)) @l_stride)))
            (vreset! l_start (unchecked-int (unchecked-negate (JR/c2i 1))))
            (vreset! l_previous 0.0)
            (vreset! l_wasInside false)
            (do (vreset! l_i 0)
                (JR/jfor false true (<= @l_i @l_cells) (do (JR/vinc l_i 1 :int false))
                (vreset! l_lo (if l_vertical (JR/aget* (JR/aget* (JR/fget this :values) @l_i) @l_index) (JR/aget* (JR/aget* (JR/fget this :values) @l_index) @l_i)))
                (vreset! l_hi (if l_vertical (JR/aget* (JR/aget* (JR/fget this :values) @l_i) (unchecked-int (unchecked-add @l_index 1))) (JR/aget* (JR/aget* (JR/fget this :values) (unchecked-int (unchecked-add @l_index 1))) @l_i)))
                (vreset! l_value (JR/add @l_lo (* (- @l_hi @l_lo) @l_fraction)))
                (vreset! l_inside (not= @l_inverse (>= @l_value (JR/fget this :threshold))))
                (if (or (not= @l_inside @l_wasInside) (and @l_inside (== @l_i @l_cells)))
                    (do
                    (vreset! l_edge 0)
                    (if (and @l_inside @l_wasInside)
                        (do
                        (vreset! l_edge @l_across))
                        (if (== @l_i 0)
                        (do
                        (vreset! l_edge 0))
                        (do
                        (vreset! l_edge (min @l_across (JR/i32 (java.lang.Math/round (double (* (JR/add (double (JR/c2i (unchecked-int (unchecked-subtract @l_i 1)))) (/ (double (- (JR/fget this :threshold) @l_previous)) (- @l_value @l_previous))) @l_step)))))))))
                    (if (and @l_inside (not @l_wasInside))
                        (do
                        (vreset! l_start @l_edge)))
                    (vreset! l_wasInside @l_inside)
                    (if (or (not @l_inside) (== @l_i @l_cells))
                        (do
                        (if (> (unchecked-int (unchecked-add @l_size 4)) (JR/alen @l_result))
                            (do
                            (vreset! l_result (java.util.Arrays/copyOf @l_result (unchecked-int (unchecked-multiply (JR/alen @l_result) 2))))))
                        (vreset! l_end (if @l_inside @l_across @l_edge))
                        (vreset! l_thickness (min 2 (unchecked-int (unchecked-subtract @l_along @l_offset))))
                        (if (== @l_end @l_start)
                            (do
                            (vreset! l_previous @l_value)
                            (JR/jcontinue)))
                        (if (and (and (and (>= @l_size 4) (== (JR/aget* @l_result (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_size 4)) @l_axis))) @l_start)) (== (JR/aget* @l_result (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_size 2)) @l_axis))) (unchecked-int (unchecked-subtract @l_end @l_start)))) (== (unchecked-int (unchecked-add (JR/aget* @l_result (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_size 3)) @l_axis))) (JR/aget* @l_result (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_size 1)) @l_axis))))) @l_offset))
                            (do
                            (JR/aset* @l_result (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_size 1)) @l_axis)) (unchecked-int (unchecked-add (JR/aget* @l_result (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_size 1)) @l_axis))) @l_thickness)))
                            (vreset! l_previous @l_value)
                            (JR/jcontinue)))
                        (JR/aset* @l_result (JR/vinc l_size 1 :int true) (if l_vertical @l_offset @l_start))
                        (JR/aset* @l_result (JR/vinc l_size 1 :int true) (if l_vertical @l_start @l_offset))
                        (JR/aset* @l_result (JR/vinc l_size 1 :int true) (if l_vertical @l_thickness (unchecked-int (unchecked-subtract @l_end @l_start))))
                        (JR/aset* @l_result (JR/vinc l_size 1 :int true) (if l_vertical (unchecked-int (unchecked-subtract @l_end @l_start)) @l_thickness))))))
                (vreset! l_previous @l_value)))))
        (java.util.Arrays/copyOf @l_result @l_size)))
(JR/signature 'GDMarchingField :jm_spans_1 "Z" 'jm_spans_1)

    
(defn jm_draw_0 [this]
  (let [ l_top (volatile! nil) l_bottom (volatile! nil) l_start (volatile! nil) l_y (volatile! nil) l_i (volatile! nil)]
        (if (JR/fget this :dirty)
            (do
            (JR/fset this :runs (GDMarchingField/jm_spans_1 this false))
            (if (> (JR/alen (JR/fget this :pixels)) 0)
                (do
                (java.util.Arrays/fill (JR/fget this :pixels) 0)
                (JR/fset this :firstRow (JR/fget this :height))
                (JR/fset this :lastRow 0)
                (do (vreset! l_i 0)
                    (JR/jfor false false (< @l_i (JR/alen (JR/fget this :runs))) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 4))))
                    (vreset! l_top (JR/aget* (JR/fget this :runs) (unchecked-int (unchecked-add @l_i 1))))
                    (vreset! l_bottom (unchecked-int (unchecked-add @l_top (JR/aget* (JR/fget this :runs) (unchecked-int (unchecked-add @l_i 3))))))
                    (JR/fset this :firstRow (min (JR/fget this :firstRow) @l_top))
                    (JR/fset this :lastRow (max (JR/fget this :lastRow) @l_bottom))
                    (do (vreset! l_y @l_top)
                        (JR/jfor false false (< @l_y @l_bottom) (do (JR/vinc l_y 1 :int false))
                        (vreset! l_start (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (JR/fget this :width) @l_y)) (JR/aget* (JR/fget this :runs) @l_i))))
                        (java.util.Arrays/fill (JR/fget this :pixels) @l_start (unchecked-int (unchecked-add @l_start (JR/aget* (JR/fget this :runs) (unchecked-int (unchecked-add @l_i 2))))) (JR/fget this :fill))))))))
            (JR/fset this :dirty false)))))

    
(defn jm_updateHitboxes_0 [this]
  (let []
        (if (JR/fget this :hitboxesDirty)
            (do
            (JR/fset this :bounds (GDMarchingField/jm_spans_1 this true))
            (JR/fset this :hitboxesDirty false)))))

    
(defn jm_hitboxes_0 [this]
  (let []
        (JR/fget this :bounds)))

    
(defn jm_paintFill_1 [this p_graphics]
  (let [ l_graphics p_graphics]
        (if (> (JR/fget this :lastRow) (JR/fget this :firstRow))
            (do
            (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) (unchecked-int (unchecked-multiply (JR/fget this :firstRow) (JR/fget this :width))) (JR/fget this :width) 0 (JR/fget this :firstRow) (JR/fget this :width) (unchecked-int (unchecked-subtract (JR/fget this :lastRow) (JR/fget this :firstRow))) true)))))
(JR/signature 'GDMarchingField :jm_paintFill_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_paintFill_1)

    
(defn jm_paint_4 [this p_graphics p_image p_x p_y]
  (let [ l_graphics p_graphics l_image p_image l_x p_x l_y p_y l_spans (volatile! nil) l_i (volatile! nil)]
        (vreset! l_spans (JR/fget this :runs))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/alen @l_spans)) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 4))))
            (JR/invoke l_image :jm_region_7 l_graphics l_x l_y (JR/aget* @l_spans @l_i) (JR/aget* @l_spans (unchecked-int (unchecked-add @l_i 1))) (JR/aget* @l_spans (unchecked-int (unchecked-add @l_i 2))) (JR/aget* @l_spans (unchecked-int (unchecked-add @l_i 3))))))))
(JR/signature 'GDMarchingField :jm_paint_4 "Ljavax/microedition/lcdui/Graphics;Lorg/allbinary/game/layer/GDWorldImage;II" 'jm_paint_4)



