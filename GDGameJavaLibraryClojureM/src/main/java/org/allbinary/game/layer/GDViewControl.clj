;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Screen controls and outline for a primitive drawing object. 
(ns GDViewControl)

(JR/register 'GDViewControl nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDViewControl/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :width 0)
  (JR/fdefault this :size 0)
  (JR/fdefault this :color 0)
  (JR/fdefault this :trackHeight 0)
  (JR/fdefault this :low 0.0)
  (JR/fdefault this :high 0.0)
  (JR/fdefault this :spacing 0.0)
  (JR/fdefault this :value 0.0)
  (JR/fdefault this :checkbox false)
  (JR/fdefault this :checked false)
  (JR/fdefault this :readOnly false)
  (JR/fdefault this :topAligned false)
  (JR/fdefault this :border false)
  (JR/fdefault this :left 0)
  (JR/fdefault this :top 0)
  (JR/fdefault this :right 0)
  (JR/fdefault this :bottom 0)
  (JR/fdefault this :outline 0)
  (JR/fdefault this :thickness 0)
  (JR/fdefault this :drawBorder false)
  (JR/fdefault this :pixels nil)
  (JR/fdefault this :lineColor 0)
  (JR/fdefault this :filledWidth 0)
    (JR/fset this :thickness 1)
    (JR/fset this :pixels (JR/anew "INT" 1 0))
    (JR/fset this :filledWidth (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDViewControl)] (jinit_0 o) o))

    
(defn jm_meter_4 [this p_width p_height p_maximum p_value]
  (let [ l_width p_width l_height p_height l_maximum p_maximum l_value p_value]
        (if (or (or (or (or (< l_width 1) (< l_height 1)) (> l_width 4096)) (> l_height 4096)) (> (unchecked-int (unchecked-multiply l_width l_height)) 4194304))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Invalid continuous bar dimensions"))))
        (GDViewControl/jm_slider_8 this l_width l_height 1 (unchecked-int 0x1877d3) 0 l_maximum 0 l_value)
        (JR/fset this :readOnly true)
        (JR/fset this :topAligned true)))
(JR/signature 'GDViewControl :jm_meter_4 "IIDD" 'jm_meter_4)

    
(defn jm_maximum_0 [this]
  (let []
        (JR/fget this :high)))

    
(defn jm_isMeter_0 [this]
  (let []
        (JR/fget this :topAligned)))

    
(defn jm_parseColor_1 [this p_tint]
  (let [ l_tint p_tint]
        (JR/scall 'GDRichText :jm_rgb_1 (JR/invoke l_tint :jm_replace_2 " " ""))))
(JR/signature 'GDViewControl :jm_parseColor_1 "Ljava/lang/String;" 'jm_parseColor_1)

    
(defn jm_slider_8 [this p_length p_height p_thumb p_tint p_minimum p_maximum p_interval p_initial]
  (let [ l_length p_length l_height p_height l_thumb p_thumb l_tint p_tint l_minimum p_minimum l_maximum p_maximum l_interval p_interval l_initial p_initial]
        (JR/fset this :width (max 1 l_length))
        (JR/fset this :trackHeight (max 1 l_height))
        (JR/fset this :size (max 1 l_thumb))
        (JR/fset this :color l_tint)
        (JR/fset this :low l_minimum)
        (JR/fset this :high l_maximum)
        (JR/fset this :spacing l_interval)
        (GDViewControl/jm_setValue_1 this l_initial)))
(JR/signature 'GDViewControl :jm_slider_8 "IIIIDDDD" 'jm_slider_8)

    
(defn jm_checkbox_3 [this p_side p_tint p_initial]
  (let [ l_side p_side l_tint p_tint l_initial p_initial]
        (JR/fset this :checkbox true)
        (JR/fset this :color l_tint)
        (JR/fset this :size l_side)
        (JR/fset this :checked l_initial)))
(JR/signature 'GDViewControl :jm_checkbox_3 "IIZ" 'jm_checkbox_3)

    
(defn jm_setChecked_1 [this p_value]
  (let [ l_value p_value]
        (JR/fset this :checked l_value)))
(JR/signature 'GDViewControl :jm_setChecked_1 "Z" 'jm_setChecked_1)

    
(defn jm_setReadOnly_1 [this p_readOnly]
  (let [ l_readOnly p_readOnly]
        (JR/fset this :readOnly l_readOnly)))
(JR/signature 'GDViewControl :jm_setReadOnly_1 "Z" 'jm_setReadOnly_1)

    
(defn jm_checked_0 [this]
  (let []
        (JR/fget this :checked)))

    
(defn jm_setValue_1 [this p_next]
  (let [ l_next p_next]
        (JR/fset this :value (min (JR/fget this :high) (max (JR/fget this :low) l_next)))))
(JR/signature 'GDViewControl :jm_setValue_1 "D" 'jm_setValue_1)

    
(defn jm_setMaximum_1 [this p_maximum]
  (let [ l_maximum p_maximum]
        (JR/fset this :high (max (JR/fget this :low) l_maximum))
        (GDViewControl/jm_setValue_1 this (JR/fget this :value))))
(JR/signature 'GDViewControl :jm_setMaximum_1 "D" 'jm_setMaximum_1)

    
(defn jm_value_0 [this]
  (let []
        (JR/fget this :value)))

    
(defn jm_contains_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y](JR/method
        (if (JR/fget this :readOnly)
            (do
            (JR/jreturn false)))
        (if (JR/fget this :checkbox)
            (do
            (JR/jreturn (and (and (and (>= l_x 0) (>= l_y 0)) (< l_x (JR/fget this :size))) (< l_y (JR/fget this :size))))))
        (and (and (and (not (JR/fget this :border)) (>= l_x (JR/idiv (unchecked-int (unchecked-negate (JR/c2i (JR/fget this :size)))) 2))) (<= l_x (unchecked-int (unchecked-add (JR/fget this :width) (JR/idiv (JR/fget this :size) 2))))) (<= (abs l_y) (JR/fget this :size))))))
(JR/signature 'GDViewControl :jm_contains_2 "II" 'jm_contains_2)

    
(defn jm_input_2 [this p_x p_press]
  (let [ l_x p_x l_press p_press l_offset (volatile! nil) l_ticks (volatile! nil) l_inverse (volatile! nil)](JR/method
        (if (JR/fget this :readOnly)
            (do
            (JR/jreturn)))
        (if (JR/fget this :checkbox)
            (do
            (if l_press
                (do
                (JR/fset this :checked (not (JR/fget this :checked)))))
            (JR/jreturn)))
        (vreset! l_offset (/ (double (* (double (JR/c2i l_x)) (- (JR/fget this :high) (JR/fget this :low)))) (double (JR/c2i (JR/fget this :width)))))
        (if (> (JR/fget this :spacing) 0.0)
            (do
            (vreset! l_ticks (java.lang.Math/round (double (/ (double @l_offset) (JR/fget this :spacing)))))
            (vreset! l_inverse (/ (double 1.0) (JR/fget this :spacing)))
            (GDViewControl/jm_setValue_1 this (JR/add (JR/fget this :low) (if (== @l_inverse (java.lang.Math/rint (double @l_inverse))) (/ (double (double (JR/c2i @l_ticks))) @l_inverse) (* (double (JR/c2i @l_ticks)) (JR/fget this :spacing))))))
            (do
            (GDViewControl/jm_setValue_1 this (JR/add (JR/fget this :low) @l_offset)))))))
(JR/signature 'GDViewControl :jm_input_2 "IZ" 'jm_input_2)

    
(defn jm_rectangle_5 [this p_x1 p_y1 p_x2 p_y2 p_tint]
  (let [ l_x1 p_x1 l_y1 p_y1 l_x2 p_x2 l_y2 p_y2 l_tint p_tint]
        (JR/fset this :border true)
        (JR/fset this :drawBorder true)
        (JR/fset this :left l_x1)
        (JR/fset this :top l_y1)
        (JR/fset this :right l_x2)
        (JR/fset this :bottom l_y2)
        (JR/fset this :color l_tint)))
(JR/signature 'GDViewControl :jm_rectangle_5 "IIIII" 'jm_rectangle_5)

    
(defn jm_beginFrame_0 [this]
  (let []
        (JR/fset this :drawBorder false)))

    
(defn jm_paintMeter_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_filled (volatile! nil) l_length (volatile! nil) l_paint (volatile! nil) l_column (volatile! nil) l_offset (volatile! nil)]
        (vreset! l_filled (if (> (JR/fget this :high) (JR/fget this :low)) (JR/i32 (java.lang.Math/round (double (/ (double (* (double (JR/c2i (JR/fget this :width))) (- (JR/fget this :value) (JR/fget this :low)))) (- (JR/fget this :high) (JR/fget this :low)))))) 0))
        (vreset! l_length (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :trackHeight))))
        (if (or (or (not (== @l_length (JR/alen (JR/fget this :pixels)))) (not (== @l_filled (JR/fget this :filledWidth)))) (not (== (JR/fget this :lineColor) (JR/fget this :color))))
            (do
            (if (not (== (JR/alen (JR/fget this :pixels)) @l_length))
                (do
                (JR/fset this :pixels (JR/anew "INT" 1 @l_length))))
            (JR/fset this :lineColor (JR/fget this :color))
            (JR/fset this :filledWidth @l_filled)
            (vreset! l_paint (bit-or (unchecked-int 0xff000000) (JR/fget this :color)))
            (do (vreset! l_column 0)
                (JR/jfor false false (< @l_column (JR/fget this :width)) (do (JR/vinc l_column 1 :int false))
                (JR/aset* (JR/fget this :pixels) @l_column (if (< @l_column @l_filled) @l_paint (unchecked-int 0x609ba9b8)))))
            (do (vreset! l_offset (JR/fget this :width))
                (JR/jfor false false (< @l_offset @l_length) (do (vreset! l_offset (unchecked-int (unchecked-add @l_offset (JR/fget this :width)))))
                (JR/arraycopy (JR/fget this :pixels) 0 (JR/fget this :pixels) @l_offset (JR/fget this :width))))))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 (JR/fget this :width) l_x (if (JR/fget this :topAligned) l_y (unchecked-int (unchecked-subtract l_y (JR/idiv (JR/fget this :trackHeight) 2)))) (JR/fget this :width) (JR/fget this :trackHeight) true)))
(JR/signature 'GDViewControl :jm_paintMeter_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paintMeter_3)

    
(defn jm_edge_5 [this p_graphics p_x p_y p_width p_height]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_width p_width l_height p_height l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_length (volatile! nil)](JR/method
        (vreset! l_left (max l_x (JR/invoke l_graphics :jm_getClipX_0)))
        (vreset! l_top (max l_y (JR/invoke l_graphics :jm_getClipY_0)))
        (vreset! l_right (min (unchecked-int (unchecked-add l_x l_width)) (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipX_0) (JR/invoke l_graphics :jm_getClipWidth_0)))))
        (vreset! l_bottom (min (unchecked-int (unchecked-add l_y l_height)) (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipY_0) (JR/invoke l_graphics :jm_getClipHeight_0)))))
        (if (or (>= @l_left @l_right) (>= @l_top @l_bottom))
            (do
            (JR/jreturn)))
        (vreset! l_length (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract @l_right @l_left)) (unchecked-int (unchecked-subtract @l_bottom @l_top)))))
        (if (or (> @l_length (JR/alen (JR/fget this :pixels))) (not (== (JR/fget this :lineColor) (JR/fget this :color))))
            (do
            (JR/fset this :pixels (JR/anew "INT" 1 @l_length))
            (JR/fset this :lineColor (JR/fget this :color))
            (java.util.Arrays/fill (JR/fget this :pixels) (bit-or (unchecked-int 0xff000000) (JR/fget this :color)))))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 (unchecked-int (unchecked-subtract @l_right @l_left)) @l_left @l_top (unchecked-int (unchecked-subtract @l_right @l_left)) (unchecked-int (unchecked-subtract @l_bottom @l_top)) true))))
(JR/signature 'GDViewControl :jm_edge_5 "Ljavax/microedition/lcdui/Graphics;IIII" 'jm_edge_5)

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_width (volatile! nil) l_height (volatile! nil) l_radius (volatile! nil) l_thumb (volatile! nil) l_ink (volatile! nil) l_pixel (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_edge (volatile! nil) l_tick (volatile! nil) l_column (volatile! nil) l_row (volatile! nil)](JR/method
        (if (JR/fget this :border)
            (do
            (if (JR/fget this :drawBorder)
                (do
                (vreset! l_width (unchecked-int (unchecked-subtract (JR/fget this :right) (JR/fget this :left))))
                (vreset! l_height (unchecked-int (unchecked-subtract (JR/fget this :bottom) (JR/fget this :top))))
                (GDViewControl/jm_edge_5 this l_graphics (unchecked-int (unchecked-add l_x (JR/fget this :left))) (unchecked-int (unchecked-add l_y (JR/fget this :top))) @l_width (JR/fget this :thickness))
                (GDViewControl/jm_edge_5 this l_graphics (unchecked-int (unchecked-add l_x (JR/fget this :left))) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_y (JR/fget this :bottom))) (JR/fget this :thickness))) @l_width (JR/fget this :thickness))
                (GDViewControl/jm_edge_5 this l_graphics (unchecked-int (unchecked-add l_x (JR/fget this :left))) (unchecked-int (unchecked-add l_y (JR/fget this :top))) (JR/fget this :thickness) @l_height)
                (GDViewControl/jm_edge_5 this l_graphics (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add l_x (JR/fget this :right))) (JR/fget this :thickness))) (unchecked-int (unchecked-add l_y (JR/fget this :top))) (JR/fget this :thickness) @l_height)))
            (JR/jreturn)))
        (if (and (and (JR/fget this :readOnly) (not (JR/fget this :checkbox))) (or (JR/fget this :topAligned) (>= (JR/fget this :trackHeight) (JR/fget this :size))))
            (do
            (GDViewControl/jm_paintMeter_3 this l_graphics l_x l_y)
            (JR/jreturn)))
        (vreset! l_radius (JR/idiv (JR/fget this :size) 2))
        (vreset! l_width (if (JR/fget this :checkbox) (JR/fget this :size) (unchecked-int (unchecked-add (JR/fget this :width) (JR/fget this :size)))))
        (if (or (<= @l_width 0) (<= (JR/fget this :size) 0))
            (do
            (JR/jreturn)))
        (if (not (== (JR/alen (JR/fget this :pixels)) (unchecked-int (unchecked-multiply @l_width (JR/fget this :size)))))
            (do
            (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_width (JR/fget this :size)))))))
        (vreset! l_thumb (unchecked-int (unchecked-add @l_radius (if (> (JR/fget this :high) (JR/fget this :low)) (JR/i32 (java.lang.Math/round (double (/ (double (* (double (JR/c2i (JR/fget this :width))) (- (JR/fget this :value) (JR/fget this :low)))) (- (JR/fget this :high) (JR/fget this :low)))))) 0))))
        (vreset! l_ink (bit-or (unchecked-int 0xff000000) (JR/fget this :color)))
        (do (vreset! l_row 0)
            (JR/jfor false false (< @l_row (JR/fget this :size)) (do (JR/vinc l_row 1 :int false))
            (do (vreset! l_column 0)
                (JR/jfor false false (< @l_column @l_width) (do (JR/vinc l_column 1 :int false))
                (vreset! l_pixel 0)
                (if (JR/fget this :checkbox)
                    (do
                    (vreset! l_edge (or (or (or (< @l_row 2) (< @l_column 2)) (>= @l_row (unchecked-int (unchecked-subtract (JR/fget this :size) 2)))) (>= @l_column (unchecked-int (unchecked-subtract (JR/fget this :size) 2)))))
                    (vreset! l_tick (and (and (<= (abs (- (JR/add @l_row (abs (unchecked-int (unchecked-subtract @l_column (JR/idiv (JR/fget this :size) 3))))) (JR/idiv (unchecked-int (unchecked-multiply (JR/fget this :size) 2)) 3))) 1) (>= @l_column (JR/idiv (JR/fget this :size) 6))) (< @l_column (JR/idiv (unchecked-int (unchecked-multiply (JR/fget this :size) 5)) 6))))
                    (vreset! l_pixel (if (or @l_edge (and (JR/fget this :checked) (not @l_tick))) @l_ink (unchecked-int 0xffffffff))))
                    (do
                    (vreset! l_dx (unchecked-int (unchecked-subtract @l_column @l_thumb)))
                    (vreset! l_dy (unchecked-int (unchecked-subtract @l_row @l_radius)))
                    (if (<= (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_dx @l_dx)) (unchecked-int (unchecked-multiply @l_dy @l_dy)))) (unchecked-int (unchecked-multiply @l_radius @l_radius)))
                        (do
                        (vreset! l_pixel @l_ink))
                        (if (and (and (and (>= @l_column @l_radius) (< @l_column (unchecked-int (unchecked-subtract @l_width @l_radius)))) (>= @l_row (unchecked-int (unchecked-subtract @l_radius (JR/idiv (JR/fget this :trackHeight) 2))))) (< @l_row (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract @l_radius (JR/idiv (JR/fget this :trackHeight) 2))) (JR/fget this :trackHeight)))))
                        (do
                        (vreset! l_pixel (if (< @l_column @l_thumb) @l_ink (unchecked-int 0xff9ba9b8))))))))
                (JR/aset* (JR/fget this :pixels) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row @l_width)) @l_column)) @l_pixel)))))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 @l_width (if (JR/fget this :checkbox) l_x (unchecked-int (unchecked-subtract l_x @l_radius))) (if (JR/fget this :checkbox) l_y (unchecked-int (unchecked-subtract l_y @l_radius))) @l_width (JR/fget this :size) true))))
(JR/signature 'GDViewControl :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)



