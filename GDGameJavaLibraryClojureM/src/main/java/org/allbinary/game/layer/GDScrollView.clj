;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; A vertical ScrollableText surface with a fixed track and a draggable thumb. 
(ns GDScrollView)

(JR/register 'GDScrollView nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDScrollView/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :track 0)
  (JR/fdefault this :thumb 0)
  (JR/fdefault this :stride 0)
  (JR/fdefault this :limit 0)
  (JR/fdefault this :pixels nil)
  (JR/fdefault this :view nil)
  (JR/fdefault this :pointer 0)
  (JR/fdefault this :start 0)
  (JR/fdefault this :initial 0)
  (JR/fdefault this :thumbDrag false)
  (JR/fdefault this :page false)
  (JR/fdefault this :offset 0)
    (JR/fset this :pixels (JR/anew "INT" 1 0))
    (JR/fset this :view (JR/anew "INT" 1 0))
    (JR/fset this :pointer (unchecked-int (unchecked-negate (JR/c2i 1))))
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDScrollView)] (jinit_0 o) o))

    
(defn jinit_5 [this p_asset p_width p_height p_track p_thumb]
  (let [ l_asset p_asset l_width p_width l_height p_height l_track p_track l_thumb p_thumb l_atlas (volatile! nil)]
    nil (jinitfields this)
        (vreset! l_atlas (JR/scall 'GDWorldImage :jm_load_1 l_asset))
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :track l_track)
        (JR/fset this :thumb l_thumb)
        (JR/fset this :stride (JR/invoke @l_atlas :jm_getWidth_0))
        (JR/fset this :limit (unchecked-int (unchecked-subtract (JR/invoke @l_atlas :jm_getHeight_0) l_height)))
        (if (or (or (< (JR/fget this :limit) 0) (< (JR/fget this :stride) (unchecked-int (unchecked-add l_width l_track)))) (> l_thumb l_height))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException l_asset))))
        (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :stride) (JR/invoke @l_atlas :jm_getHeight_0)))))
        (JR/fset this :view (JR/anew "INT" 1 (unchecked-int (unchecked-multiply l_width l_height))))
        (JR/invoke @l_atlas :jm_getRGB_7 (JR/fget this :pixels) 0 (JR/fget this :stride) 0 0 (JR/fget this :stride) (JR/invoke @l_atlas :jm_getHeight_0)))
  this)

(defn jnew_5 [p_asset p_width p_height p_track p_thumb ]
  (let [o (JR/alloc 'GDScrollView)] (jinit_5 o p_asset p_width p_height p_track p_thumb) o))

    
(defn jm_position_0 [this]
  (let []
        (JR/fget this :offset)))

    
(defn jm_range_0 [this]
  (let []
        (JR/fget this :limit)))

    
(defn jm_thumbY_1 [this p_position]
  (let [ l_position p_position]
        (if (== (JR/fget this :limit) 0) 0 (java.lang.Math/round (double (/ (double (* (JR/f32 l_position) (JR/f32 (unchecked-int (unchecked-subtract (JR/fget this :height) (JR/fget this :thumb)))))) (JR/f32 (JR/fget this :limit))))))))
(JR/signature 'GDScrollView :jm_thumbY_1 "I" 'jm_thumbY_1)

    
(defn jm_drag_5 [this p_id p_x p_y p_currentY p_released]
  (let [ l_id p_id l_x p_x l_y p_y l_currentY p_currentY l_released p_released l_top (volatile! nil) l_delta (volatile! nil) l_change (volatile! nil)](JR/method
        (if (or (or (or (or (== (JR/fget this :limit) 0) (< l_x 0)) (< l_y 0)) (>= l_x (JR/fget this :width))) (>= l_y (JR/fget this :height)))
            (do
            (JR/jreturn)))
        (if (== (JR/fget this :pointer) (unchecked-int (unchecked-negate (JR/c2i 1))))
            (do
            (JR/fset this :pointer l_id)
            (JR/fset this :initial (JR/fget this :offset))
            (JR/fset this :start l_y)
            (JR/fset this :thumbDrag (and (> (JR/fget this :track) 0) (>= l_x (unchecked-int (unchecked-subtract (JR/fget this :width) (JR/fget this :track))))))
            (vreset! l_top (GDScrollView/jm_thumbY_1 this (JR/fget this :offset)))
            (JR/fset this :page (and (JR/fget this :thumbDrag) (or (< l_y @l_top) (>= l_y (unchecked-int (unchecked-add @l_top (JR/fget this :thumb)))))))))
        (if (not (== (JR/fget this :pointer) l_id))
            (do
            (JR/jreturn)))
        (if (JR/fget this :page)
            (do
            (if l_released
                (do
                (JR/fset this :offset (if (< l_currentY (GDScrollView/jm_thumbY_1 this (JR/fget this :initial))) 0 (JR/fget this :limit))))))
            (do
            (vreset! l_delta (unchecked-int (unchecked-subtract l_currentY (JR/fget this :start))))
            (vreset! l_change (if (JR/fget this :thumbDrag) (java.lang.Math/round (double (/ (double (* (JR/f32 @l_delta) (JR/f32 (JR/fget this :limit)))) (max 1 (unchecked-int (unchecked-subtract (JR/fget this :height) (JR/fget this :thumb))))))) (unchecked-int (unchecked-negate (JR/c2i @l_delta)))))
            (JR/fset this :offset (max 0 (min (JR/fget this :limit) (unchecked-int (unchecked-add (JR/fget this :initial) @l_change)))))))
        (if l_released
            (do
            (JR/fset this :pointer (unchecked-int (unchecked-negate (JR/c2i 1)))))))))
(JR/signature 'GDScrollView :jm_drag_5 "IIIIZ" 'jm_drag_5)

    
(defn jm_end_0 [this]
  (let []
        (JR/fset this :pointer (unchecked-int (unchecked-negate (JR/c2i 1))))))

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_position (volatile! nil) l_top (volatile! nil) l_textWidth (volatile! nil) l_dest (volatile! nil) l_start (volatile! nil) l_color (volatile! nil) l_col (volatile! nil) l_row (volatile! nil)]
        (vreset! l_position (JR/fget this :offset))
        (vreset! l_top (GDScrollView/jm_thumbY_1 this @l_position))
        (vreset! l_textWidth (unchecked-int (unchecked-subtract (JR/fget this :width) (JR/fget this :track))))
        (do (vreset! l_row 0)
            (JR/jfor false true (< @l_row (JR/fget this :height)) (do (JR/vinc l_row 1 :int false))
            (vreset! l_dest (unchecked-int (unchecked-multiply @l_row (JR/fget this :width))))
            (JR/arraycopy (JR/fget this :pixels) (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_position @l_row)) (JR/fget this :stride))) (JR/fget this :view) @l_dest @l_textWidth)
            (if (== (JR/fget this :track) 0)
                (do
                (JR/jcontinue)))
            (JR/arraycopy (JR/fget this :pixels) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_row (JR/fget this :stride))) @l_textWidth)) (JR/fget this :view) (unchecked-int (unchecked-add @l_dest @l_textWidth)) (JR/fget this :track))
            (if (and (>= @l_row @l_top) (< @l_row (unchecked-int (unchecked-add @l_top (JR/fget this :thumb)))))
                (do
                (vreset! l_start (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract @l_row @l_top)) (JR/fget this :stride))) (JR/fget this :width))))
                (do (vreset! l_col 0)
                    (JR/jfor false false (< @l_col (JR/fget this :track)) (do (JR/vinc l_col 1 :int false))
                    (vreset! l_color (JR/aget* (JR/fget this :pixels) (unchecked-int (unchecked-add @l_start @l_col))))
                    (if (> (JR/urshift @l_color 24) 127)
                        (do
                        (JR/aset* (JR/fget this :view) (unchecked-int (unchecked-add (unchecked-int (unchecked-add @l_dest @l_textWidth)) @l_col)) @l_color)))))))))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :view) 0 (JR/fget this :width) l_x l_y (JR/fget this :width) (JR/fget this :height) true)))
(JR/signature 'GDScrollView :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)



