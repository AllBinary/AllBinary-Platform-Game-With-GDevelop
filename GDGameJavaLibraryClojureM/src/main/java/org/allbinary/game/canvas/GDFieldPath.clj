;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
(ns GDFieldPath)

(JR/register 'GDFieldPath nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :width 0.0)
  (JR/fdefault this :height 0.0)
  (JR/fdefault this :minimumLength 0.0)
  (JR/fdefault this :x nil)
  (JR/fdefault this :y nil)
  (JR/fdefault this :count 0)
  (JR/fdefault this :frame 0)
  (JR/fdefault this :length 0.0)
  (JR/fdefault this :start false)
  (JR/fdefault this :vertex false)
  (JR/fdefault this :done false)
  (JR/fdefault this :drawing false)
  (JR/fdefault this :hitX 0.0)
  (JR/fdefault this :hitY 0.0)
    (JR/fset this :x (JR/anew "DOUBLE" 1 32))
    (JR/fset this :y (JR/anew "DOUBLE" 1 32))
    (JR/fset this :frame (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

    
(defn jinit_3 [this p_width p_height p_minimumLength]
  (let [ l_width p_width l_height p_height l_minimumLength p_minimumLength]
    nil (jinitfields this)
        (JR/fset this :width (max 1 l_width))
        (JR/fset this :height (max 1 l_height))
        (JR/fset this :minimumLength l_minimumLength))
  this)

(defn jnew_3 [p_width p_height p_minimumLength ]
  (let [o (JR/alloc 'GDFieldPath)] (jinit_3 o p_width p_height p_minimumLength) o))

    
(defn jm_append_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (if (== (JR/fget this :count) (JR/alen (JR/fget this :x)))
            (do
            (JR/fset this :x (java.util.Arrays/copyOf (JR/fget this :x) (unchecked-int (unchecked-multiply (JR/fget this :count) 2))))
            (JR/fset this :y (java.util.Arrays/copyOf (JR/fget this :y) (unchecked-int (unchecked-multiply (JR/fget this :count) 2))))))
        (if (> (JR/fget this :count) 0)
            (do
            (JR/fset this :length (JR/d2i (JR/add (JR/alen this) (java.lang.Math/hypot (double (- (JR/aget* (JR/fget this :x) (unchecked-int (unchecked-subtract (JR/fget this :count) 1))) l_x)) (double (- (JR/aget* (JR/fget this :y) (unchecked-int (unchecked-subtract (JR/fget this :count) 1))) l_y))))))))
        (JR/aset* (JR/fget this :x) (JR/fget this :count) l_x)
        (JR/aset* (JR/fget this :y) (JR/fget this :count) l_y)
        (JR/finc this :count 1 :int false)))
(JR/signature 'GDFieldPath :jm_append_2 "DD" 'jm_append_2)

    
(defn jm_reset_3 [this p_down p_x p_y]
  (let [ l_down p_down l_x p_x l_y p_y]
        (JR/fset this :start false)
        (JR/fset this :vertex false)
        (JR/fset this :done false)
        (JR/fset this :drawing l_down)
        (JR/fset this :count 0)
        (JR/fset this :length 0)
        (if l_down
            (do
            (GDFieldPath/jm_append_2 this l_x l_y)))))
(JR/signature 'GDFieldPath :jm_reset_3 "ZDD" 'jm_reset_3)

    
(defn jm_step_4 [this p_frame p_down p_x p_y]
  (let [ l_frame p_frame l_down p_down l_x p_x l_y p_y l_last (volatile! nil)](JR/method
        (if (== (JR/fget this :frame) l_frame)
            (do
            (JR/jreturn false)))
        (JR/fset this :frame l_frame)
        (JR/fset this :start false)
        (JR/fset this :vertex false)
        (JR/fset this :done false)
        (if (and (not (JR/fget this :drawing)) l_down)
            (do
            (GDFieldPath/jm_reset_3 this true l_x l_y)
            (JR/fset this :start true))
            (if (JR/fget this :drawing)
            (do
            (vreset! l_last (unchecked-int (unchecked-subtract (JR/fget this :count) 1)))
            (if (or (not (== (java.lang.Math/floor (double (/ (double l_x) (JR/fget this :width)))) (java.lang.Math/floor (double (/ (double (JR/aget* (JR/fget this :x) @l_last)) (JR/fget this :width)))))) (not (== (java.lang.Math/floor (double (/ (double l_y) (JR/fget this :height)))) (java.lang.Math/floor (double (/ (double (JR/aget* (JR/fget this :y) @l_last)) (JR/fget this :height)))))))
                (do
                (GDFieldPath/jm_append_2 this l_x l_y)
                (JR/fset this :vertex true)))
            (if (not l_down)
                (do
                (JR/fset this :drawing false)
                (JR/fset this :done (>= (double (JR/c2i (JR/alen this))) (JR/fget this :minimumLength)))
                (JR/fset this :vertex false))))))
        true)))
(JR/signature 'GDFieldPath :jm_step_4 "JZDD" 'jm_step_4)

    
(defn jm_condition_1 [this p_type]
  (let [ l_type p_type](JR/method
        (if (JR/invoke l_type :jm_endsWith_1 "::PathIsStarted")
            (do
            (JR/jreturn (JR/fget this :start))))
        (if (JR/invoke l_type :jm_endsWith_1 "::VertexIsAdded")
            (do
            (JR/jreturn (JR/fget this :vertex))))
        (if (JR/invoke l_type :jm_endsWith_1 "::PathIsDone")
            (do
            (JR/jreturn (JR/fget this :done))))
        (if (JR/invoke l_type :jm_endsWith_1 "::IsDrawingPath")
            (do
            (JR/jreturn (JR/fget this :drawing))))
        (if (JR/invoke l_type :jm_endsWith_1 "::PathIsLongEnough")
            (do
            (JR/jreturn (>= (double (JR/c2i (JR/alen this))) (JR/fget this :minimumLength)))))
        (if (JR/invoke l_type :jm_endsWith_1 "::HasIntersection")
            (do
            (JR/jreturn (GDFieldPath/jm_crossed_0 this))))
        false)))
(JR/signature 'GDFieldPath :jm_condition_1 "Ljava/lang/String;" 'jm_condition_1)

    
(defn jm_crossed_0 [this]
  (let [ l_last (volatile! nil) l_ax (volatile! nil) l_ay (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_ex (volatile! nil) l_ey (volatile! nil) l_divisor (volatile! nil) l_ux (volatile! nil) l_uy (volatile! nil) l_t (volatile! nil) l_u (volatile! nil) l_i (volatile! nil)](JR/method
        (vreset! l_last (unchecked-int (unchecked-subtract (JR/fget this :count) 1)))
        (if (< @l_last 3)
            (do
            (JR/jreturn false)))
        (vreset! l_ax (JR/aget* (JR/fget this :x) (unchecked-int (unchecked-subtract @l_last 1))))
        (vreset! l_ay (JR/aget* (JR/fget this :y) (unchecked-int (unchecked-subtract @l_last 1))))
        (vreset! l_dx (- (JR/aget* (JR/fget this :x) @l_last) @l_ax))
        (vreset! l_dy (- (JR/aget* (JR/fget this :y) @l_last) @l_ay))
        (do (vreset! l_i 1)
            (JR/jfor false true (< @l_i (unchecked-int (unchecked-subtract @l_last 1))) (do (JR/vinc l_i 1 :int false))
            (vreset! l_ex (- (JR/aget* (JR/fget this :x) @l_i) (JR/aget* (JR/fget this :x) (unchecked-int (unchecked-subtract @l_i 1)))))
            (vreset! l_ey (- (JR/aget* (JR/fget this :y) @l_i) (JR/aget* (JR/fget this :y) (unchecked-int (unchecked-subtract @l_i 1)))))
            (vreset! l_divisor (- (* @l_dx @l_ey) (* @l_dy @l_ex)))
            (if (== @l_divisor 0.0)
                (do
                (JR/jcontinue)))
            (vreset! l_ux (- (JR/aget* (JR/fget this :x) (unchecked-int (unchecked-subtract @l_i 1))) @l_ax))
            (vreset! l_uy (- (JR/aget* (JR/fget this :y) (unchecked-int (unchecked-subtract @l_i 1))) @l_ay))
            (vreset! l_t (/ (double (- (* @l_ux @l_ey) (* @l_uy @l_ex))) @l_divisor))
            (vreset! l_u (/ (double (- (* @l_ux @l_dy) (* @l_uy @l_dx))) @l_divisor))
            (if (and (and (and (>= @l_t 0.0) (<= @l_t 1.0)) (>= @l_u 0.0)) (<= @l_u 1.0))
                (do
                (JR/fset this :hitX (JR/add @l_ax (* @l_t @l_dx)))
                (JR/fset this :hitY (JR/add @l_ay (* @l_t @l_dy)))
                (JR/jreturn true)))))
        false)))

    
(defn jm_intersects_3 [this p_field p_x p_y]
  (let [ l_field p_field l_x p_x l_y p_y l_px (volatile! nil) l_py (volatile! nil) l_i (volatile! nil)](JR/method
        (do (vreset! l_i 0)
            (JR/jfor false false (<= @l_i (JR/fget this :count)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_px (if (== @l_i (JR/fget this :count)) l_x (JR/aget* (JR/fget this :x) @l_i)))
            (vreset! l_py (if (== @l_i (JR/fget this :count)) l_y (JR/aget* (JR/fget this :y) @l_i)))
            (if (JR/invoke l_field :jm_contains_2 @l_px @l_py)
                (do
                (JR/fset this :hitX @l_px)
                (JR/fset this :hitY @l_py)
                (JR/jreturn true)))))
        false)))
(JR/signature 'GDFieldPath :jm_intersects_3 "Lorg/allbinary/game/layer/GDMarchingField;DD" 'jm_intersects_3)

    
(defn jm_deposit_1 [this p_field]
  (let [ l_field p_field l_i (volatile! nil)]
        (do (vreset! l_i 1)
            (JR/jfor false false (< @l_i (JR/fget this :count)) (do (JR/vinc l_i 1 :int false))
            (JR/invoke l_field :jm_stroke_7 (JR/aget* (JR/fget this :x) (unchecked-int (unchecked-subtract @l_i 1))) (JR/aget* (JR/fget this :y) (unchecked-int (unchecked-subtract @l_i 1))) (JR/aget* (JR/fget this :x) @l_i) (JR/aget* (JR/fget this :y) @l_i) 10 1.5 false)))))
(JR/signature 'GDFieldPath :jm_deposit_1 "Lorg/allbinary/game/layer/GDMarchingField;" 'jm_deposit_1)

    
(defn jm_display_3 [this p_layer p_x p_y]
  (let [ l_layer p_layer l_x p_x l_y p_y l_painter (volatile! nil) l_px (volatile! nil) l_py (volatile! nil) l_i (volatile! nil)](JR/method
        (if (not (JR/instance-of (JR/fget l_layer :primitiveDrawing) 'GDPrimitiveDrawing))
            (do
            (JR/jreturn)))
        (vreset! l_painter (JR/fget l_layer :primitiveDrawing))
        (JR/invoke @l_painter :jm_clearShapes_0)
        (if (not (JR/fget this :drawing))
            (do
            (JR/jreturn)))
        (do (vreset! l_i 1)
            (JR/jfor false false (<= @l_i (JR/fget this :count)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_px (if (== @l_i (JR/fget this :count)) l_x (JR/aget* (JR/fget this :x) @l_i)))
            (vreset! l_py (if (== @l_i (JR/fget this :count)) l_y (JR/aget* (JR/fget this :y) @l_i)))
            (JR/invoke @l_painter :jm_draw_6 false (unchecked-int (unchecked-subtract (JR/d2i (JR/aget* (JR/fget this :x) (unchecked-int (unchecked-subtract @l_i 1)))) (JR/invoke l_layer :jm_getXP_0))) (unchecked-int (unchecked-subtract (JR/d2i (JR/aget* (JR/fget this :y) (unchecked-int (unchecked-subtract @l_i 1)))) (JR/invoke l_layer :jm_getYP_0))) (unchecked-int (unchecked-subtract (JR/d2i @l_px) (JR/invoke l_layer :jm_getXP_0))) (unchecked-int (unchecked-subtract (JR/d2i @l_py) (JR/invoke l_layer :jm_getYP_0))) 4))))))
(JR/signature 'GDFieldPath :jm_display_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_display_3)



