;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Projects live layer positions into a fixed map or a player-relative radar. 
(ns GDMinimap)

(JR/register 'GDMinimap nil '[])

(def jsv_NONE (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NONE [] (JR/ensure-init jclinit-state jclinit) @jsv_NONE)
(defn jstatic_set_NONE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NONE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NONE (GDMinimap/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :dots nil)
  (JR/fdefault this :pixels nil)
  (JR/fdefault this :used 0)
  (JR/fdefault this :count 0)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :shiftX 0)
  (JR/fdefault this :shiftY 0)
  (JR/fdefault this :follow false)
  (JR/fdefault this :round false)
  (JR/fdefault this :rotate false)
  (JR/fdefault this :sweep 0.0)
  (JR/fdefault this :speed 0.0)
  (JR/fdefault this :focusX 0.0)
  (JR/fdefault this :focusY 0.0)
  (JR/fdefault this :angle 0.0)
  (JR/fdefault this :radiusX 0.0)
  (JR/fdefault this :radiusY 0.0)
  (JR/fdefault this :scaleX 0.0)
  (JR/fdefault this :scaleY 0.0)
    (JR/fset this :dots (JR/jvm-new java.util.ArrayList))
    (JR/fset this :pixels (JR/anew "INT" 1 0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDMinimap)] (jinit_0 o) o))

    
(defn jm_begin_14 [this p_map p_follow p_round p_rotate p_padding p_range p_speed p_left p_top p_areaWidth p_areaHeight p_shiftX p_shiftY p_elapsed]
  (let [ l_map p_map l_follow p_follow l_round p_round l_rotate p_rotate l_padding p_padding l_range p_range l_speed p_speed l_left p_left l_top p_top l_areaWidth p_areaWidth l_areaHeight p_areaHeight l_shiftX p_shiftX l_shiftY p_shiftY l_elapsed p_elapsed]
        (JR/fset this :used 0)
        (JR/fset this :width (JR/fget (JR/fget l_map :gdObject) :width))
        (JR/fset this :height (JR/fget (JR/fget l_map :gdObject) :height))
        (JR/fset this :shiftX l_shiftX)
        (JR/fset this :shiftY l_shiftY)
        (JR/fset this :follow l_follow)
        (JR/fset this :round l_round)
        (JR/fset this :rotate l_rotate)
        (JR/fset this :speed l_speed)
        (JR/fset this :sweep (rem (JR/add (JR/fget this :sweep) (* (* (double (JR/c2i l_elapsed)) l_speed) 0.001)) 360.0))
        (JR/fset this :focusX (JR/add l_left (/ (double l_areaWidth) 2.0)))
        (JR/fset this :focusY (JR/add l_top (/ (double l_areaHeight) 2.0)))
        (JR/fset this :angle 0.0)
        (JR/fset this :radiusX (max 1 (- (/ (double (double (JR/c2i (JR/fget this :width)))) 2.0) l_padding)))
        (JR/fset this :radiusY (max 1 (- (/ (double (double (JR/c2i (JR/fget this :height)))) 2.0) l_padding)))
        (JR/fset this :scaleX (/ (double (JR/fget this :radiusX)) (max 1 (if l_follow l_range (/ (double l_areaWidth) 2.0)))))
        (JR/fset this :scaleY (/ (double (JR/fget this :radiusY)) (max 1 (if l_follow l_range (/ (double l_areaHeight) 2.0)))))))
(JR/signature 'GDMinimap :jm_begin_14 "Lorg/allbinary/game/layer/GDGameLayer;ZZZDDDDDDDIIJ" 'jm_begin_14)

    
(defn jm_focus_1 [this p_candidates]
  (let [ l_candidates p_candidates l_target (volatile! nil)](JR/method
        (if (or (not (JR/fget this :follow)) (== (JR/invoke l_candidates :jm_size_0) 0))
            (do
            (JR/jreturn)))
        (vreset! l_target (JR/invoke l_candidates :jm_get_1 0))
        (JR/fset this :focusX (double (JR/c2i (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke (JR/fget @l_target :gdObject) :jm_CenterX_0) (JR/fget this :shiftX))) (JR/fget @l_target :viewOriginX))))))
        (JR/fset this :focusY (double (JR/c2i (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke (JR/fget @l_target :gdObject) :jm_CenterY_0) (JR/fget this :shiftY))) (JR/fget @l_target :viewOriginY))))))
        (if (JR/fget this :rotate)
            (do
            (JR/fset this :angle (double (JR/c2i (unchecked-int (unchecked-negate (JR/c2i (JR/invoke (JR/fget @l_target :gdObject) :jm_Angle_0))))))))))))
(JR/signature 'GDMinimap :jm_focus_1 "Lorg/allbinary/util/BasicArrayList;" 'jm_focus_1)

    
(defn jm_mark_6 [this p_layers p_color p_shape p_size p_edge p_rotateMarker]
  (let [ l_layers p_layers l_color p_color l_shape p_shape l_size p_size l_edge p_edge l_rotateMarker p_rotateMarker l_rgb (volatile! nil) l_cos (volatile! nil) l_sin (volatile! nil) l_layer (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_distance (volatile! nil) l_dot (volatile! nil) l_i (volatile! nil)]
        (vreset! l_rgb (JR/scall 'GDRichText :jm_rgb_1 l_color))
        (vreset! l_cos (java.lang.Math/cos (double (java.lang.Math/toRadians (double (JR/fget this :angle))))))
        (vreset! l_sin (java.lang.Math/sin (double (java.lang.Math/toRadians (double (JR/fget this :angle))))))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (JR/invoke @l_layer :jm_isDestroyed_0)
                (do
                (JR/jcontinue)))
            (vreset! l_dx (- (double (JR/c2i (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterX_0) (JR/fget this :shiftX))) (JR/fget @l_layer :viewOriginX))))) (JR/fget this :focusX)))
            (vreset! l_dy (- (double (JR/c2i (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke (JR/fget @l_layer :gdObject) :jm_CenterY_0) (JR/fget this :shiftY))) (JR/fget @l_layer :viewOriginY))))) (JR/fget this :focusY)))
            (vreset! l_x (* (- (* @l_dx @l_cos) (* @l_dy @l_sin)) (JR/fget this :scaleX)))
            (vreset! l_y (* (JR/add (* @l_dy @l_cos) (* @l_dx @l_sin)) (JR/fget this :scaleY)))
            (vreset! l_distance (if (JR/fget this :round) (java.lang.Math/hypot (double (/ (double @l_x) (JR/fget this :radiusX))) (double (/ (double @l_y) (JR/fget this :radiusY)))) (max (abs (/ (double @l_x) (JR/fget this :radiusX))) (abs (/ (double @l_y) (JR/fget this :radiusY))))))
            (if (> @l_distance 1.0)
                (do
                (if (not l_edge)
                    (do
                    (JR/jcontinue)))
                (vreset! l_x (/ (double @l_x) @l_distance))
                (vreset! l_y (/ (double @l_y) @l_distance))))
            (if (== (JR/fget this :used) (JR/invoke (JR/fget this :dots) :jm_size_0))
                (do
                (JR/invoke (JR/fget this :dots) :jm_add_1 (JR/anew "INT" 1 6))))
            (vreset! l_dot (JR/invoke (JR/fget this :dots) :jm_get_1 (JR/finc this :used 1 :int true)))
            (JR/aset* @l_dot 0 (JR/i32 (java.lang.Math/round (double @l_x))))
            (JR/aset* @l_dot 1 (JR/i32 (java.lang.Math/round (double @l_y))))
            (JR/aset* @l_dot 2 @l_rgb)
            (JR/aset* @l_dot 3 (max 1 (JR/i32 (java.lang.Math/round (double (/ (double l_size) 2.0))))))
            (JR/aset* @l_dot 4 (if (JR/sequals "Square" l_shape) 4 (if (JR/sequals "Triangle" l_shape) 3 (if (JR/sequals "Star" l_shape) 10 (if (JR/sequals "Diamond" l_shape) 8 0)))))
            (JR/aset* @l_dot 5 (JR/add (JR/d2i (JR/fget this :angle)) (if l_rotateMarker (JR/invoke (JR/fget @l_layer :gdObject) :jm_Angle_0) 0)))))))
(JR/signature 'GDMinimap :jm_mark_6 "Lorg/allbinary/util/BasicArrayList;Ljava/lang/String;Ljava/lang/String;DZZ" 'jm_mark_6)

    
(defn jm_finish_0 [this]
  (let []
        (JR/fset this :count (JR/fget this :used))))

    
(defn jm_line_5 [this p_x1 p_y1 p_x2 p_y2 p_rgb]
  (let [ l_x1 p_x1 l_y1 p_y1 l_x2 p_x2 l_y2 p_y2 l_rgb p_rgb l_length (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_i (volatile! nil)]
        (vreset! l_length (max 1 (max (abs (unchecked-int (unchecked-subtract l_x2 l_x1))) (abs (unchecked-int (unchecked-subtract l_y2 l_y1))))))
        (do (vreset! l_i 0)
            (JR/jfor false false (<= @l_i @l_length) (do (JR/vinc l_i 1 :int false))
            (vreset! l_x (JR/add l_x1 (java.lang.Math/round (double (/ (double (* (JR/f32 (unchecked-int (unchecked-subtract l_x2 l_x1))) (JR/f32 @l_i))) (JR/f32 @l_length))))))
            (vreset! l_y (JR/add l_y1 (java.lang.Math/round (double (/ (double (* (JR/f32 (unchecked-int (unchecked-subtract l_y2 l_y1))) (JR/f32 @l_i))) (JR/f32 @l_length))))))
            (if (and (and (and (>= @l_x 0) (< @l_x (JR/fget this :width))) (>= @l_y 0)) (< @l_y (JR/fget this :height)))
                (do
                (JR/aset* (JR/fget this :pixels) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_y (JR/fget this :width))) @l_x)) (bit-or (unchecked-int 0xff000000) l_rgb))))))))
(JR/signature 'GDMinimap :jm_line_5 "IIIII" 'jm_line_5)

    
(defn jm_paint_3 [this p_graphics p_left p_top]
  (let [ l_graphics p_graphics l_left p_left l_top p_top l_cx (volatile! nil) l_cy (volatile! nil) l_dot (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_r (volatile! nil) l_sides (volatile! nil) l_previousX (volatile! nil) l_previousY (volatile! nil) l_angle (volatile! nil) l_radius (volatile! nil) l_nextX (volatile! nil) l_nextY (volatile! nil) l_point (volatile! nil) l_extent (volatile! nil) l_row (volatile! nil) l_i (volatile! nil)](JR/method
        (if (or (<= (JR/fget this :width) 0) (<= (JR/fget this :height) 0))
            (do
            (JR/jreturn)))
        (if (not (== (JR/alen (JR/fget this :pixels)) (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
            (do
            (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height))))))
            (do
            (java.util.Arrays/fill (JR/fget this :pixels) 0)))
        (vreset! l_cx (JR/idiv (JR/fget this :width) 2))
        (vreset! l_cy (JR/idiv (JR/fget this :height) 2))
        (if (not (== (JR/fget this :speed) 0.0))
            (do
            (GDMinimap/jm_line_5 this @l_cx @l_cy (unchecked-int (unchecked-add @l_cx (JR/d2i (* (JR/fget this :radiusX) (java.lang.Math/cos (double (java.lang.Math/toRadians (double (JR/fget this :sweep))))))))) (unchecked-int (unchecked-add @l_cy (JR/d2i (* (JR/fget this :radiusY) (java.lang.Math/sin (double (java.lang.Math/toRadians (double (JR/fget this :sweep))))))))) (unchecked-int 0x55bb99))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/fget this :count)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_dot (JR/invoke (JR/fget this :dots) :jm_get_1 @l_i))
            (vreset! l_x (unchecked-int (unchecked-add @l_cx (JR/aget* @l_dot 0))))
            (vreset! l_y (unchecked-int (unchecked-add @l_cy (JR/aget* @l_dot 1))))
            (vreset! l_r (JR/aget* @l_dot 3))
            (if (or (== (JR/aget* @l_dot 4) 0) (== (JR/aget* @l_dot 4) 4))
                (do
                (do (vreset! l_row (unchecked-int (unchecked-negate (JR/c2i @l_r))))
                    (JR/jfor false false (<= @l_row @l_r) (do (JR/vinc l_row 1 :int false))
                    (vreset! l_extent (if (== (JR/aget* @l_dot 4) 4) @l_r (JR/d2i (java.lang.Math/sqrt (double (unchecked-int (unchecked-subtract (unchecked-int (unchecked-multiply @l_r @l_r)) (unchecked-int (unchecked-multiply @l_row @l_row)))))))))
                    (GDMinimap/jm_line_5 this (unchecked-int (unchecked-subtract @l_x @l_extent)) (unchecked-int (unchecked-add @l_y @l_row)) (unchecked-int (unchecked-add @l_x @l_extent)) (unchecked-int (unchecked-add @l_y @l_row)) (JR/aget* @l_dot 2)))))
                (do
                (vreset! l_sides (if (== (JR/aget* @l_dot 4) 8) 4 (JR/aget* @l_dot 4)))
                (vreset! l_previousX @l_x)
                (vreset! l_previousY @l_y)
                (do (vreset! l_point 0)
                    (JR/jfor false false (<= @l_point @l_sides) (do (JR/vinc l_point 1 :int false))
                    (vreset! l_angle (java.lang.Math/toRadians (double (JR/add (double (JR/c2i (JR/aget* @l_dot 5))) (/ (double (* (double (JR/c2i @l_point)) 360.0)) (double (JR/c2i @l_sides)))))))
                    (vreset! l_radius (if (and (== @l_sides 10) (== (rem @l_point 2) 1)) (JR/idiv @l_r 2) @l_r))
                    (vreset! l_nextX (unchecked-int (unchecked-add @l_x (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i @l_radius)) (java.lang.Math/cos (double @l_angle)))))))))
                    (vreset! l_nextY (unchecked-int (unchecked-add @l_y (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i @l_radius)) (java.lang.Math/sin (double @l_angle)))))))))
                    (if (> @l_point 0)
                        (do
                        (GDMinimap/jm_line_5 this @l_previousX @l_previousY @l_nextX @l_nextY (JR/aget* @l_dot 2))))
                    (vreset! l_previousX @l_nextX)
                    (vreset! l_previousY @l_nextY)))))))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 (JR/fget this :width) l_left l_top (JR/fget this :width) (JR/fget this :height) true))))
(JR/signature 'GDMinimap :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)



