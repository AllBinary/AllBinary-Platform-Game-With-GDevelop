;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Additive colored lights with a polar depth buffer for polygon shadows. 
(ns GDLightMap)

(JR/register 'GDLightMap nil '[])

(def jsv_NONE (atom nil))
(def jsv_RAYS (atom 0))
(def jsv_ANGLE (atom 0.0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_NONE [] (JR/ensure-init jclinit-state jclinit) @jsv_NONE)
(defn jstatic_set_NONE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NONE v))
(defn jstatic_RAYS [] (JR/ensure-init jclinit-state jclinit) @jsv_RAYS)
(defn jstatic_set_RAYS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_RAYS v))
(defn jstatic_ANGLE [] (JR/ensure-init jclinit-state jclinit) @jsv_ANGLE)
(defn jstatic_set_ANGLE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_ANGLE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_NONE (GDLightMap/jnew_0))
    (reset! jsv_RAYS 1024)
    (reset! jsv_ANGLE (/ (double (* 2.0 java.lang.Math/PI)) (double (JR/c2i (GDLightMap/jstatic_RAYS)))))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :lights nil)
  (JR/fdefault this :obstacles nil)
  (JR/fdefault this :pixels nil)
  (JR/fdefault this :colors nil)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :ambient 0)
  (JR/fdefault this :ready false)
    (JR/fset this :lights (JR/jvm-new java.util.ArrayList))
    (JR/fset this :obstacles (JR/jvm-new java.util.ArrayList))
    (JR/fset this :pixels (JR/anew "INT" 1 0))
    (JR/fset this :colors (JR/anew "INT" 1 0))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDLightMap)] (jinit_0 o) o))

    
(defn jm_reset_0 [this]
  (locking this (let []
        (JR/fset this :ready false)
        (JR/invoke (JR/fget this :lights) :jm_clear_0)
        (JR/invoke (JR/fget this :obstacles) :jm_clear_0)
        (JR/fset this :width 0))))

    
(defn jm_initialized_0 [this]
  (let []
        (> (JR/fget this :width) 0)))

    
(defn jm_begin_5 [this p_width p_height p_red p_green p_blue]
  (let [ l_width p_width l_height p_height l_red p_red l_green p_green l_blue p_blue]
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :ambient (bit-or (bit-or (JR/ishl l_red 16) (JR/ishl l_green 8)) l_blue))
        (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply l_width l_height))))
        (JR/fset this :colors (JR/anew "INT" 1 (unchecked-int (unchecked-multiply l_width l_height))))))
(JR/signature 'GDLightMap :jm_begin_5 "IIIII" 'jm_begin_5)

    
(defn jm_addLight_6 [this p_layers p_radius p_red p_green p_blue p_texture]
  (let [ l_layers p_layers l_radius p_radius l_red p_red l_green p_green l_blue p_blue l_texture p_texture l_layer (volatile! nil) l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_layer (JR/invoke l_layers :jm_get_1 @l_i))
            (if (JR/invoke (JR/fget this :lights) :jm_isEmpty_0)
                (do
                (JR/fset @l_layer :lightMap this)))
            (JR/invoke (JR/fget this :lights) :jm_add_1 (GDLightMap_Light/jnew_6 @l_layer l_radius l_red l_green l_blue l_texture))))))
(JR/signature 'GDLightMap :jm_addLight_6 "Lorg/allbinary/util/BasicArrayList;IIIILjava/lang/String;" 'jm_addLight_6)

    
(defn jm_addObstacle_4 [this p_layers p_width p_height p_points]
  (let [ l_layers p_layers l_width p_width l_height p_height l_points p_points l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/invoke l_layers :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (JR/invoke (JR/fget this :obstacles) :jm_add_1 (GDLightMap_Obstacle/jnew_4 (JR/invoke l_layers :jm_get_1 @l_i) l_width l_height l_points))))))
(JR/signature 'GDLightMap :jm_addObstacle_4 "Lorg/allbinary/util/BasicArrayList;DD[D" 'jm_addObstacle_4)

    
(defn jm_finish_0 [this]
  (let []
        (JR/fset this :ready true)))

    
(defn jm_paint_1 [this p_graphics]
  (locking this (let [ l_graphics p_graphics l_ (volatile! nil) l_obstacle (volatile! nil) l_radius (volatile! nil) l_ (volatile! nil) l_cx (volatile! nil) l_cy (volatile! nil) l_angle (volatile! nil) l_cos (volatile! nil) l_sin (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_left (volatile! nil) l_dy (volatile! nil) l_index (volatile! nil) l_sample (volatile! nil) l_dx (volatile! nil) l_rgb (volatile! nil) l_u (volatile! nil) l_v (volatile! nil) l_old (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_ (volatile! nil) l_light (volatile! nil) l_pixel (volatile! nil) l_color (volatile! nil)](JR/method
        (if (or (or (not (JR/fget this :ready)) (JR/eq (JR/fget this :width) 0)) (not (JR/invoke (JR/scall 'GDCameraProjection :jm_getInstance_0) :jm_readFrame_4 l_graphics (JR/fget this :pixels) (JR/fget this :width) (JR/fget this :height))))
            (do
            (JR/jreturn)))
        (java.util.Arrays/fill (JR/fget this :colors) (JR/fget this :ambient))
        (let [jfe_N85950 (JR/invoke (JR/fget this :obstacles) :jm_iterator_0)]
            (JR/jwhile false false (JR/invoke jfe_N85950 :jm_hasNext_0) (vreset! l_obstacle (JR/invoke jfe_N85950 :jm_next_0))
            (JR/invoke @l_obstacle :jm_update_0)))
        (let [jfe_N86022 (JR/invoke (JR/fget this :lights) :jm_iterator_0)]
            (JR/jwhile false true (JR/invoke jfe_N86022 :jm_hasNext_0) (vreset! l_light (JR/invoke jfe_N86022 :jm_next_0))
            (if (or (not (JR/invoke (JR/fget @l_light :layer) :jm_isVisible_0)) (not (JR/fget (JR/fget @l_light :layer) :sceneLayerVisible)))
                (do
                (JR/jcontinue)))
            (vreset! l_radius (JR/fget @l_light :radius))
            (java.util.Arrays/fill (JR/fget @l_light :reach) (unchecked-int (unchecked-multiply @l_radius @l_radius)))
            (let [jfe_N86213 (JR/invoke (JR/fget this :obstacles) :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N86213 :jm_hasNext_0) (vreset! l_obstacle (JR/invoke jfe_N86213 :jm_next_0))
                (if (and (JR/invoke (JR/fget @l_obstacle :layer) :jm_isVisible_0) (JR/fget (JR/fget @l_obstacle :layer) :sceneLayerVisible))
                    (do
                    (JR/invoke @l_light :jm_shadow_1 (JR/fget @l_obstacle :world))))))
            (vreset! l_cx (JR/invoke (JR/fget @l_light :layer) :jm_getXP_0))
            (vreset! l_cy (JR/invoke (JR/fget @l_light :layer) :jm_getYP_0))
            (vreset! l_angle (if (JR/fget @l_light :textured) (JR/invoke (JR/fget (JR/fget @l_light :layer) :gdObject) :jm_Angle_0) 0))
            (vreset! l_cos (java.lang.Math/cos (double (java.lang.Math/toRadians (double @l_angle)))))
            (vreset! l_sin (java.lang.Math/sin (double (java.lang.Math/toRadians (double @l_angle)))))
            (vreset! l_right (min (unchecked-int (unchecked-add @l_cx @l_radius)) (JR/fget this :width)))
            (vreset! l_bottom (min (unchecked-int (unchecked-add @l_cy @l_radius)) (JR/fget this :height)))
            (vreset! l_left (max 0 (unchecked-int (unchecked-subtract @l_cx @l_radius))))
            (do (vreset! l_y (max 0 (unchecked-int (unchecked-subtract @l_cy @l_radius))))
                (JR/jfor false false (< @l_y @l_bottom) (do (JR/vinc l_y 1 :int false))
                (vreset! l_dy (unchecked-int (unchecked-subtract @l_y @l_cy)))
                (vreset! l_index (JR/add (* @l_y (JR/fget this :width)) @l_left))
                (vreset! l_sample (unchecked-int (unchecked-add (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_dy @l_radius)) @l_radius)) 2)) @l_left)) @l_cx)) @l_radius)))
                (do (vreset! l_x @l_left)
                    (JR/jfor false true (< @l_x @l_right) (do (JR/vinc l_x 1 :int false) (JR/vinc l_index 1 :int false) (JR/vinc l_sample 1 :int false))
                    (vreset! l_dx (unchecked-int (unchecked-subtract @l_x @l_cx)))
                    (vreset! l_rgb 0)
                    (if (== @l_angle 0)
                        (do
                        (vreset! l_rgb (JR/aget* (JR/fget @l_light :tint) @l_sample)))
                        (do
                        (vreset! l_u (unchecked-int (unchecked-add @l_radius (JR/i32 (java.lang.Math/round (double (JR/add (* (double (JR/c2i @l_dx)) @l_cos) (* (double (JR/c2i @l_dy)) @l_sin))))))))
                        (vreset! l_v (unchecked-int (unchecked-add @l_radius (JR/i32 (java.lang.Math/round (double (- (* (double (JR/c2i @l_dy)) @l_cos) (* (double (JR/c2i @l_dx)) @l_sin))))))))
                        (if (or (or (or (< @l_u 0) (< @l_v 0)) (>= @l_u (unchecked-int (unchecked-multiply @l_radius 2)))) (>= @l_v (unchecked-int (unchecked-multiply @l_radius 2))))
                            (do
                            (JR/jcontinue)))
                        (vreset! l_rgb (JR/aget* (JR/fget @l_light :tint) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (unchecked-int (unchecked-multiply @l_v @l_radius)) 2)) @l_u))))))
                    (if (or (== @l_rgb 0) (> (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_dx @l_dx)) (unchecked-int (unchecked-multiply @l_dy @l_dy)))) (JR/aget* (JR/fget @l_light :reach) (JR/aget* (JR/fget @l_light :ray) @l_sample))))
                        (do
                        (JR/jcontinue)))
                    (vreset! l_old (JR/aget* (JR/fget this :colors) @l_index))
                    (JR/aset* (JR/fget this :colors) @l_index (bit-or (bit-or (JR/ishl (min 255 (unchecked-int (unchecked-add (JR/ishr @l_old 16) (JR/ishr @l_rgb 16)))) 16) (JR/ishl (min 255 (unchecked-int (unchecked-add (bit-and (JR/ishr @l_old 8) 255) (bit-and (JR/ishr @l_rgb 8) 255)))) 8)) (min 255 (unchecked-int (unchecked-add (bit-and @l_old 255) (bit-and @l_rgb 255))))))))))))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index (JR/alen (JR/fget this :pixels))) (do (JR/vinc l_index 1 :int false))
            (vreset! l_pixel (JR/aget* (JR/fget this :pixels) @l_index))
            (vreset! l_color (JR/aget* (JR/fget this :colors) @l_index))
            (JR/aset* (JR/fget this :pixels) @l_index (bit-or (bit-or (bit-or (unchecked-int 0xff000000) (JR/ishl (JR/idiv (unchecked-int (unchecked-multiply (bit-and (JR/ishr @l_pixel 16) 255) (JR/ishr @l_color 16))) 255) 16)) (JR/ishl (JR/idiv (unchecked-int (unchecked-multiply (bit-and (JR/ishr @l_pixel 8) 255) (bit-and (JR/ishr @l_color 8) 255))) 255) 8)) (JR/idiv (unchecked-int (unchecked-multiply (bit-and @l_pixel 255) (bit-and @l_color 255))) 255)))))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 (JR/fget this :width) 0 0 (JR/fget this :width) (JR/fget this :height) false)))))
(JR/signature 'GDLightMap :jm_paint_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_paint_1)


(ns GDLightMap_Light)

(JR/register 'GDLightMap_Light nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :layer nil)
  (JR/fdefault this :textured false)
  (JR/fdefault this :radius 0)
  (JR/fdefault this :tint nil)
  (JR/fdefault this :ray nil)
  (JR/fdefault this :reach nil)
  (JR/fdefault this :dx nil)
  (JR/fdefault this :dy nil)
        (JR/fset this :reach (JR/anew "DOUBLE" 1 (GDLightMap/jstatic_RAYS)))
        (JR/fset this :dx (JR/anew "DOUBLE" 1 (GDLightMap/jstatic_RAYS)))
        (JR/fset this :dy (JR/anew "DOUBLE" 1 (GDLightMap/jstatic_RAYS)))
  this)

        
(defn jinit_6 [this p_layer p_radius p_red p_green p_blue p_texture]
  (let [ l_layer p_layer l_radius p_radius l_red p_red l_green p_green l_blue p_blue l_texture p_texture l_side (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_source (volatile! nil) l_image (volatile! nil) l_i (volatile! nil) l_index (volatile! nil) l_distance (volatile! nil) l_angle (volatile! nil) l_pixel (volatile! nil) l_strength (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)]
    nil (jinitfields this)
            (JR/fset this :layer l_layer)
            (JR/fset this :textured (not (JR/invoke l_texture :jm_isEmpty_0)))
            (JR/fset this :radius l_radius)
            (vreset! l_side (unchecked-int (unchecked-multiply l_radius 2)))
            (JR/fset this :tint (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_side @l_side))))
            (JR/fset this :ray (JR/anew "SHORT" 1 (unchecked-int (unchecked-multiply @l_side @l_side))))
            (vreset! l_width 1)
            (vreset! l_height 1)
            (vreset! l_source (JR/afrom "INT" 1 [(unchecked-int (unchecked-negate (JR/c2i 1)))]))
            (if (not (JR/invoke l_texture :jm_isEmpty_0))
                (do
                (vreset! l_image (JR/scall 'GDWorldImage :jm_load_1 l_texture))
                (vreset! l_width (JR/invoke @l_image :jm_getWidth_0))
                (vreset! l_height (JR/invoke @l_image :jm_getHeight_0))
                (vreset! l_source (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_width @l_height))))
                (JR/invoke @l_image :jm_getRGB_7 @l_source 0 @l_width 0 0 @l_width @l_height)))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (GDLightMap/jstatic_RAYS)) (do (JR/vinc l_i 1 :int false))
                (JR/aset* (JR/fget this :dx) @l_i (java.lang.Math/cos (double (* (double (JR/c2i @l_i)) (GDLightMap/jstatic_ANGLE)))))
                (JR/aset* (JR/fget this :dy) @l_i (java.lang.Math/sin (double (* (double (JR/c2i @l_i)) (GDLightMap/jstatic_ANGLE)))))))
            (do (vreset! l_y 0)
                (JR/jfor false false (< @l_y @l_side) (do (JR/vinc l_y 1 :int false))
                (do (vreset! l_x 0)
                    (JR/jfor false true (< @l_x @l_side) (do (JR/vinc l_x 1 :int false))
                    (vreset! l_index (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_y @l_side)) @l_x)))
                    (vreset! l_distance (java.lang.Math/hypot (double (unchecked-int (unchecked-subtract @l_x l_radius))) (double (unchecked-int (unchecked-subtract @l_y l_radius)))))
                    (if (>= @l_distance (double (JR/c2i l_radius)))
                        (do
                        (JR/jcontinue)))
                    (vreset! l_angle (java.lang.Math/atan2 (double (unchecked-int (unchecked-subtract @l_y l_radius))) (double (unchecked-int (unchecked-subtract @l_x l_radius)))))
                    (JR/aset* (JR/fget this :ray) @l_index (JR/i16 (bit-and (JR/i32 (java.lang.Math/round (double (/ (double @l_angle) (GDLightMap/jstatic_ANGLE))))) (unchecked-int (unchecked-subtract (GDLightMap/jstatic_RAYS) 1)))))
                    (vreset! l_pixel (JR/aget* @l_source (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply (JR/idiv (unchecked-int (unchecked-multiply @l_y @l_height)) @l_side) @l_width)) (JR/idiv (unchecked-int (unchecked-multiply @l_x @l_width)) @l_side)))))
                    (vreset! l_strength (/ (double (* (* (- 1.0 (/ (double @l_distance) (double (JR/c2i l_radius)))) (double (JR/c2i (JR/urshift @l_pixel 24)))) (double (JR/c2i (bit-and @l_pixel 255))))) 65025.0))
                    (JR/aset* (JR/fget this :tint) @l_index (bit-or (bit-or (JR/ishl (JR/d2i (* (double (JR/c2i l_red)) @l_strength)) 16) (JR/ishl (JR/d2i (* (double (JR/c2i l_green)) @l_strength)) 8)) (JR/d2i (* (double (JR/c2i l_blue)) @l_strength)))))))))
  this)

(defn jnew_6 [p_layer p_radius p_red p_green p_blue p_texture ]
  (let [o (JR/alloc 'GDLightMap_Light)] (jinit_6 o p_layer p_radius p_red p_green p_blue p_texture) o))

        
(defn jm_shadow_1 [this p_points]
  (let [ l_points p_points l_x (volatile! nil) l_y (volatile! nil) l_j (volatile! nil) l_ax (volatile! nil) l_ay (volatile! nil) l_ex (volatile! nil) l_ey (volatile! nil) l_cross (volatile! nil) l_determinant (volatile! nil) l_distance (volatile! nil) l_position (volatile! nil) l_rayIndex (volatile! nil) l_i (volatile! nil)]
            (vreset! l_x (JR/invoke (JR/fget this :layer) :jm_getXP_0))
            (vreset! l_y (JR/invoke (JR/fget this :layer) :jm_getYP_0))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/alen l_points)) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 2))))
                (vreset! l_j (rem (unchecked-int (unchecked-add @l_i 2)) (JR/alen l_points)))
                (vreset! l_ax (- (JR/aget* l_points @l_i) (double (JR/c2i @l_x))))
                (vreset! l_ay (- (JR/aget* l_points (unchecked-int (unchecked-add @l_i 1))) (double (JR/c2i @l_y))))
                (vreset! l_ex (- (JR/aget* l_points @l_j) (JR/aget* l_points @l_i)))
                (vreset! l_ey (- (JR/aget* l_points (unchecked-int (unchecked-add @l_j 1))) (JR/aget* l_points (unchecked-int (unchecked-add @l_i 1)))))
                (vreset! l_cross (- (* @l_ax @l_ey) (* @l_ay @l_ex)))
                (do (vreset! l_rayIndex 0)
                    (JR/jfor false true (< @l_rayIndex (GDLightMap/jstatic_RAYS)) (do (JR/vinc l_rayIndex 1 :int false))
                    (vreset! l_determinant (- (* (JR/aget* (JR/fget this :dx) @l_rayIndex) @l_ey) (* (JR/aget* (JR/fget this :dy) @l_rayIndex) @l_ex)))
                    (if (< (abs @l_determinant) 0.000001)
                        (do
                        (JR/jcontinue)))
                    (vreset! l_distance (/ (double @l_cross) @l_determinant))
                    (if (or (< @l_distance 0.0) (>= (* @l_distance @l_distance) (JR/aget* (JR/fget this :reach) @l_rayIndex)))
                        (do
                        (JR/jcontinue)))
                    (vreset! l_position (/ (double (- (* @l_ax (JR/aget* (JR/fget this :dy) @l_rayIndex)) (* @l_ay (JR/aget* (JR/fget this :dx) @l_rayIndex)))) @l_determinant))
                    (if (and (>= @l_position 0.0) (<= @l_position 1.0))
                        (do
                        (JR/aset* (JR/fget this :reach) @l_rayIndex (* @l_distance @l_distance))))))))))
(JR/signature 'GDLightMap_Light :jm_shadow_1 "[D" 'jm_shadow_1)


(ns GDLightMap_Obstacle)

(JR/register 'GDLightMap_Obstacle nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :layer nil)
  (JR/fdefault this :vertices nil)
  (JR/fdefault this :world nil)
  (JR/fdefault this :width 0.0)
  (JR/fdefault this :height 0.0)
  this)

        
(defn jinit_4 [this p_layer p_width p_height p_vertices]
  (let [ l_layer p_layer l_width p_width l_height p_height l_vertices p_vertices]
    nil (jinitfields this)
            (JR/fset this :layer l_layer)
            (JR/fset this :width l_width)
            (JR/fset this :height l_height)
            (JR/fset this :vertices l_vertices)
            (JR/fset this :world (JR/anew "DOUBLE" 1 (JR/alen l_vertices))))
  this)

(defn jnew_4 [p_layer p_width p_height p_vertices ]
  (let [o (JR/alloc 'GDLightMap_Obstacle)] (jinit_4 o p_layer p_width p_height p_vertices) o))

        
(defn jm_update_0 [this]
  (let [ l_angle (volatile! nil) l_cos (volatile! nil) l_sin (volatile! nil) l_w (volatile! nil) l_h (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_i (volatile! nil)]
            (vreset! l_angle (java.lang.Math/toRadians (double (JR/invoke (JR/fget (JR/fget this :layer) :gdObject) :jm_Angle_0))))
            (vreset! l_cos (java.lang.Math/cos (double @l_angle)))
            (vreset! l_sin (java.lang.Math/sin (double @l_angle)))
            (vreset! l_w (JR/fget (JR/fget (JR/fget this :layer) :gdObject) :width))
            (vreset! l_h (JR/fget (JR/fget (JR/fget this :layer) :gdObject) :height))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i (JR/alen (JR/fget this :vertices))) (do (vreset! l_i (unchecked-int (unchecked-add @l_i 2))))
                (vreset! l_x (* (- (/ (double (JR/aget* (JR/fget this :vertices) @l_i)) (JR/fget this :width)) 0.5) @l_w))
                (vreset! l_y (* (- (/ (double (JR/aget* (JR/fget this :vertices) (unchecked-int (unchecked-add @l_i 1)))) (JR/fget this :height)) 0.5) @l_h))
                (JR/aset* (JR/fget this :world) @l_i (- (JR/add (JR/add (double (JR/c2i (JR/invoke (JR/fget this :layer) :jm_getXP_0))) (* (double (JR/c2i @l_w)) 0.5)) (* @l_cos @l_x)) (* @l_sin @l_y)))
                (JR/aset* (JR/fget this :world) (unchecked-int (unchecked-add @l_i 1)) (JR/add (JR/add (JR/add (double (JR/c2i (JR/invoke (JR/fget this :layer) :jm_getYP_0))) (* (double (JR/c2i @l_h)) 0.5)) (* @l_sin @l_x)) (* @l_cos @l_y)))))))



