;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Persistent brush pixels and cropped RenderObject snapshots use the same ARGB data. 
(ns GDStrokeSurface)

(JR/register 'GDStrokeSurface nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDStrokeSurface/jnew_2 0 0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :stride 0)
  (JR/fdefault this :rows 0)
  (JR/fdefault this :pixels nil)
  (JR/fdefault this :left 0)
  (JR/fdefault this :top 0)
  (JR/fdefault this :right 0)
  (JR/fdefault this :bottom 0)
  (JR/fdefault this :color 0)
    (JR/fset this :color (unchecked-int 0xff000000))
  this)

    
(defn jinit_2 [this p_width p_height]
  (let [ l_width p_width l_height p_height]
    nil (jinitfields this)
        (JR/fset this :stride l_width)
        (JR/fset this :rows l_height)
        (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply l_width l_height))))
        (JR/fset this :left l_width)
        (JR/fset this :top l_height))
  this)

(defn jnew_2 [p_width p_height ]
  (let [o (JR/alloc 'GDStrokeSurface)] (jinit_2 o p_width p_height) o))

    
(defn jm_width_0 [this]
  (let []
        (max 0 (unchecked-int (unchecked-subtract (JR/fget this :right) (JR/fget this :left))))))

    
(defn jm_height_0 [this]
  (let []
        (max 0 (unchecked-int (unchecked-subtract (JR/fget this :bottom) (JR/fget this :top))))))

    
(defn jm_left_0 [this]
  (let []
        (JR/fget this :left)))

    
(defn jm_top_0 [this]
  (let []
        (JR/fget this :top)))

    
(defn jm_setColor_1 [this p_rgb]
  (let [ l_rgb p_rgb]
        (if (not (JR/eq this (GDStrokeSurface/jstatic_EMPTY)))
            (do
            (JR/fset this :color (bit-or (unchecked-int 0xff000000) l_rgb))))))
(JR/signature 'GDStrokeSurface :jm_setColor_1 "I" 'jm_setColor_1)

    
(defn jm_clear_0 [this]
  (let [ l_y (volatile! nil)](JR/method
        (if (== (GDStrokeSurface/jm_width_0 this) 0)
            (do
            (JR/jreturn)))
        (do (vreset! l_y (JR/fget this :top))
            (JR/jfor false false (< @l_y (JR/fget this :bottom)) (do (JR/vinc l_y 1 :int false))
            (java.util.Arrays/fill (JR/fget this :pixels) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_y (JR/fget this :stride))) (JR/fget this :left))) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_y (JR/fget this :stride))) (JR/fget this :right))) 0)))
        (JR/fset this :left (JR/fget this :stride))
        (JR/fset this :right 0)
        (JR/fset this :top (JR/fget this :rows))
        (JR/fset this :bottom 0))))

    
(defn jm_stroke_5 [this p_x1 p_y1 p_x2 p_y2 p_diameter]
  (let [ l_x1 p_x1 l_y1 p_y1 l_x2 p_x2 l_y2 p_y2 l_diameter p_diameter l_radius (volatile! nil) l_minX (volatile! nil) l_minY (volatile! nil) l_maxX (volatile! nil) l_maxY (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_squared (volatile! nil) l_t (volatile! nil) l_rx (volatile! nil) l_ry (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)](JR/method
        (if (or (<= l_diameter 0.0) (JR/eq this (GDStrokeSurface/jstatic_EMPTY)))
            (do
            (JR/jreturn)))
        (vreset! l_radius (max 0.5 (/ (double l_diameter) 2.0)))
        (vreset! l_minX (max 0 (JR/d2i (java.lang.Math/floor (double (- (min l_x1 l_x2) @l_radius))))))
        (vreset! l_minY (max 0 (JR/d2i (java.lang.Math/floor (double (- (min l_y1 l_y2) @l_radius))))))
        (vreset! l_maxX (min (unchecked-int (unchecked-subtract (JR/fget this :stride) 1)) (JR/d2i (java.lang.Math/ceil (double (JR/add (max l_x1 l_x2) @l_radius))))))
        (vreset! l_maxY (min (unchecked-int (unchecked-subtract (JR/fget this :rows) 1)) (JR/d2i (java.lang.Math/ceil (double (JR/add (max l_y1 l_y2) @l_radius))))))
        (vreset! l_dx (- l_x2 l_x1))
        (vreset! l_dy (- l_y2 l_y1))
        (vreset! l_squared (JR/add (* @l_dx @l_dx) (* @l_dy @l_dy)))
        (do (vreset! l_y @l_minY)
            (JR/jfor false false (<= @l_y @l_maxY) (do (JR/vinc l_y 1 :int false))
            (do (vreset! l_x @l_minX)
                (JR/jfor false false (<= @l_x @l_maxX) (do (JR/vinc l_x 1 :int false))
                (vreset! l_t (if (== @l_squared 0.0) 0 (max 0 (min 1 (/ (double (JR/add (* (- (double (JR/c2i @l_x)) l_x1) @l_dx) (* (- (double (JR/c2i @l_y)) l_y1) @l_dy))) @l_squared)))))
                (vreset! l_rx (- (- (double (JR/c2i @l_x)) l_x1) (* @l_t @l_dx)))
                (vreset! l_ry (- (- (double (JR/c2i @l_y)) l_y1) (* @l_t @l_dy)))
                (if (<= (JR/add (* @l_rx @l_rx) (* @l_ry @l_ry)) (* @l_radius @l_radius))
                    (do
                    (JR/aset* (JR/fget this :pixels) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_y (JR/fget this :stride))) @l_x)) (JR/fget this :color))
                    (JR/fset this :left (min (JR/fget this :left) @l_x))
                    (JR/fset this :top (min (JR/fget this :top) @l_y))
                    (JR/fset this :right (max (JR/fget this :right) (unchecked-int (unchecked-add @l_x 1))))
                    (JR/fset this :bottom (max (JR/fget this :bottom) (unchecked-int (unchecked-add @l_y 1)))))))))))))
(JR/signature 'GDStrokeSurface :jm_stroke_5 "DDDDD" 'jm_stroke_5)

    
(defn jm_pixel_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y](JR/method
        (if (or (or (or (< l_x (JR/fget this :left)) (>= l_x (JR/fget this :right))) (< l_y (JR/fget this :top))) (>= l_y (JR/fget this :bottom)))
            (do
            (JR/jreturn 0)))
        (JR/i32 (JR/aget* (JR/fget this :pixels) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply l_y (JR/fget this :stride))) l_x)))))))
(JR/signature 'GDStrokeSurface :jm_pixel_2 "II" 'jm_pixel_2)

    
(defn jm_snapshot_0 [this]
  (let [ l_image (volatile! nil) l_row (volatile! nil)](JR/method
        (if (== (GDStrokeSurface/jm_width_0 this) 0)
            (do
            (JR/jreturn (GDStrokeSurface/jstatic_EMPTY))))
        (vreset! l_image (GDStrokeSurface/jnew_2 (GDStrokeSurface/jm_width_0 this) (GDStrokeSurface/jm_height_0 this)))
        (JR/fset @l_image :left 0)
        (JR/fset @l_image :top 0)
        (JR/fset @l_image :right (JR/fget @l_image :stride))
        (JR/fset @l_image :bottom (JR/fget @l_image :rows))
        (do (vreset! l_row 0)
            (JR/jfor false false (< @l_row (JR/fget @l_image :rows)) (do (JR/vinc l_row 1 :int false))
            (JR/arraycopy (JR/fget this :pixels) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_row (JR/fget this :top))) (JR/fget this :stride))) (JR/fget this :left))) (JR/fget @l_image :pixels) (* @l_row (JR/fget @l_image :stride)) (JR/fget @l_image :stride))))
        @l_image)))

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y]
        (if (and (> (GDStrokeSurface/jm_width_0 this) 0) (> (GDStrokeSurface/jm_height_0 this) 0))
            (do
            (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (JR/fget this :top) (JR/fget this :stride))) (JR/fget this :left))) (JR/fget this :stride) (unchecked-int (unchecked-add l_x (JR/fget this :left))) (unchecked-int (unchecked-add l_y (JR/fget this :top))) (GDStrokeSurface/jm_width_0 this) (GDStrokeSurface/jm_height_0 this) true)))))
(JR/signature 'GDStrokeSurface :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)



