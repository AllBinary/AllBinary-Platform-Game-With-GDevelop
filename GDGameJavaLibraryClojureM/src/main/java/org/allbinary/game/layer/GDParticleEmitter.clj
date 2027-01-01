;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; Software particles in scene coordinates. Active particles occupy the start of the array. 
(ns GDParticleEmitter)

(JR/register 'GDParticleEmitter nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :particles nil)
  (JR/fdefault this :random nil)
  (JR/fdefault this :count 0)
  (JR/fdefault this :remaining 0)
  (JR/fdefault this :credit 0.0)
  (JR/fdefault this :flow 0.0)
  (JR/fdefault this :autoDestroy false)
  (JR/fdefault this :radius 0.0)
  (JR/fdefault this :angle 0.0)
  (JR/fdefault this :arc 0.0)
  (JR/fdefault this :force 0.0)
  (JR/fdefault this :forceRange 0.0)
  (JR/fdefault this :lifetime 0.0)
  (JR/fdefault this :lifeRange 0.0)
  (JR/fdefault this :gravityX 0.0)
  (JR/fdefault this :gravityY 0.0)
  (JR/fdefault this :start nil)
  (JR/fdefault this :end nil)
  (JR/fdefault this :additive false)
  (JR/fdefault this :line false)
  (JR/fdefault this :width 0.0)
  (JR/fdefault this :height 0.0)
  (JR/fdefault this :initialSize 0.0)
  (JR/fdefault this :sizeChange 0.0)
  (JR/fdefault this :texture nil)
  (JR/fdefault this :textureWidth 0)
  (JR/fdefault this :textureHeight 0)
  (JR/fdefault this :pixels nil)
  (JR/fdefault this :disk false)
  (JR/fdefault this :minSpin 0.0)
  (JR/fdefault this :spinRange 0.0)
    (JR/fset this :random (JR/jvm-new java.util.Random))
    (JR/fset this :texture (JR/afrom "INT" 1 [(unchecked-int (unchecked-negate (JR/c2i 1)))]))
    (JR/fset this :textureWidth 1)
    (JR/fset this :textureHeight 1)
    (JR/fset this :pixels (JR/anew "INT" 1 0))
  this)

    
(defn jinit_22 [this p_capacity p_tank p_flow p_autoDestroy p_radius p_fromAngle p_toAngle p_minForce p_maxForce p_minLife p_maxLife p_gravityX p_gravityY p_start p_end p_additive p_line p_width & [p_height p_initialSize p_finalSize p_resource]]
  (let [ l_capacity p_capacity l_tank p_tank l_flow p_flow l_autoDestroy p_autoDestroy l_radius p_radius l_fromAngle p_fromAngle l_toAngle p_toAngle l_minForce p_minForce l_maxForce p_maxForce l_minLife p_minLife l_maxLife p_maxLife l_gravityX p_gravityX l_gravityY p_gravityY l_start p_start l_end p_end l_additive p_additive l_line p_line l_width p_width l_height p_height l_initialSize p_initialSize l_finalSize p_finalSize l_resource p_resource l_image (volatile! nil)]
    nil (jinitfields this)
        (JR/fset this :particles (JR/anew "Object" 1 (max 1 l_capacity)))
        (JR/fset this :flow l_flow)
        (JR/fset this :autoDestroy l_autoDestroy)
        (JR/fset this :radius l_radius)
        (JR/fset this :angle l_fromAngle)
        (JR/fset this :arc (- l_toAngle l_fromAngle))
        (JR/fset this :force l_minForce)
        (JR/fset this :forceRange (- l_maxForce l_minForce))
        (JR/fset this :lifetime l_minLife)
        (JR/fset this :lifeRange (- l_maxLife l_minLife))
        (JR/fset this :gravityX l_gravityX)
        (JR/fset this :gravityY l_gravityY)
        (JR/fset this :start l_start)
        (JR/fset this :end l_end)
        (JR/fset this :additive l_additive)
        (JR/fset this :line l_line)
        (JR/fset this :width l_width)
        (JR/fset this :height l_height)
        (JR/fset this :initialSize (* l_initialSize 0.01))
        (JR/fset this :sizeChange (* (- l_finalSize l_initialSize) 0.01))
        (if (and (not l_line) (not (JR/invoke l_resource :jm_isEmpty_0)))
            (do
            (vreset! l_image (JR/scall 'GDWorldImage :jm_load_1 l_resource))
            (JR/fset this :textureWidth (JR/invoke @l_image :jm_getWidth_0))
            (JR/fset this :textureHeight (JR/invoke @l_image :jm_getHeight_0))
            (JR/fset this :texture (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :textureWidth) (JR/fget this :textureHeight)))))
            (JR/invoke @l_image :jm_getRGB_7 (JR/fget this :texture) 0 (JR/fget this :textureWidth) 0 0 (JR/fget this :textureWidth) (JR/fget this :textureHeight))))
        (JR/fset this :remaining l_tank))
  this)

(defn jnew_22 [& jargs]
  (let [o (JR/alloc 'GDParticleEmitter)] (apply jinit_22 o jargs) o))

    
(defn jm_configureRendering_3 [this p_disk p_minSpin p_maxSpin]
  (let [ l_disk p_disk l_minSpin p_minSpin l_maxSpin p_maxSpin]
        (JR/fset this :disk l_disk)
        (JR/fset this :minSpin (java.lang.Math/toRadians (double l_minSpin)))
        (JR/fset this :spinRange (java.lang.Math/toRadians (double (- l_maxSpin l_minSpin))))))
(JR/signature 'GDParticleEmitter :jm_configureRendering_3 "ZDD" 'jm_configureRendering_3)

    
(defn jm_size_0 [this]
  (let []
        (JR/fget this :count)))

    
(defn jm_emit_0 [this]
  (let [ l_particle (volatile! nil) l_direction (volatile! nil) l_speed (volatile! nil) l_distance (volatile! nil) l_bearing (volatile! nil)]
        (if (nil? (JR/aget* (JR/fget this :particles) (JR/fget this :count)))
            (do
            (JR/aset* (JR/fget this :particles) (JR/fget this :count) (GDParticleEmitter_Particle/jnew_0))))
        (vreset! l_particle (JR/aget* (JR/fget this :particles) (JR/finc this :count 1 :int true)))
        (vreset! l_direction (java.lang.Math/toRadians (double (JR/add (JR/fget this :angle) (* (JR/fget this :arc) (JR/invoke (JR/fget this :random) :jm_nextDouble_0))))))
        (vreset! l_speed (JR/add (JR/fget this :force) (* (JR/fget this :forceRange) (JR/invoke (JR/fget this :random) :jm_nextDouble_0))))
        (vreset! l_distance (* (JR/fget this :radius) (java.lang.Math/sqrt (double (JR/invoke (JR/fget this :random) :jm_nextDouble_0)))))
        (vreset! l_bearing (* (* (JR/invoke (JR/fget this :random) :jm_nextDouble_0) 2.0) java.lang.Math/PI))
        (JR/fset @l_particle :x (* @l_distance (java.lang.Math/cos (double @l_bearing))))
        (JR/fset @l_particle :y (* @l_distance (java.lang.Math/sin (double @l_bearing))))
        (JR/fset @l_particle :vx (* @l_speed (java.lang.Math/cos (double @l_direction))))
        (JR/fset @l_particle :vy (* @l_speed (java.lang.Math/sin (double @l_direction))))
        (JR/fset @l_particle :age 0)
        (JR/fset @l_particle :spin (JR/add (JR/fget this :minSpin) (* (JR/fget this :spinRange) (JR/invoke (JR/fget this :random) :jm_nextDouble_0))))
        (JR/fset @l_particle :bearing @l_direction)
        (JR/fset @l_particle :life (max 0.001 (JR/add (JR/fget this :lifetime) (* (JR/fget this :lifeRange) (JR/invoke (JR/fget this :random) :jm_nextDouble_0)))))
        (if (> (JR/fget this :remaining) 0)
            (do
            (JR/finc this :remaining -1 :int false)))))

    
(defn jm_step_1 [this p_elapsed]
  (let [ l_elapsed p_elapsed l_seconds (volatile! nil) l_particle (volatile! nil) l_i (volatile! nil) l_requested (volatile! nil)]
        (vreset! l_seconds (* (double (JR/c2i l_elapsed)) 0.001))
        (do (vreset! l_i (unchecked-int (unchecked-subtract (JR/fget this :count) 1)))
            (JR/jfor false true (>= @l_i 0) (do (JR/vinc l_i -1 :int false))
            (vreset! l_particle (JR/aget* (JR/fget this :particles) @l_i))
            (JR/fset @l_particle :age (JR/add (JR/fget @l_particle :age) @l_seconds))
            (if (>= (JR/fget @l_particle :age) (JR/fget @l_particle :life))
                (do
                (JR/aset* (JR/fget this :particles) @l_i (JR/aget* (JR/fget this :particles) (JR/finc this :count -1 :int false)))
                (JR/aset* (JR/fget this :particles) (JR/fget this :count) @l_particle)
                (JR/jcontinue)))
            (JR/fset @l_particle :x (JR/add (JR/fget @l_particle :x) (* (JR/add (JR/fget @l_particle :vx) (* (* (JR/fget this :gravityX) @l_seconds) 0.5)) @l_seconds)))
            (JR/fset @l_particle :y (JR/add (JR/fget @l_particle :y) (* (JR/add (JR/fget @l_particle :vy) (* (* (JR/fget this :gravityY) @l_seconds) 0.5)) @l_seconds)))
            (JR/fset @l_particle :vx (JR/add (JR/fget @l_particle :vx) (* (JR/fget this :gravityX) @l_seconds)))
            (JR/fset @l_particle :vy (JR/add (JR/fget @l_particle :vy) (* (JR/fget this :gravityY) @l_seconds)))))
        (JR/fset this :credit (JR/add (JR/fget this :credit) (if (< (JR/fget this :flow) 0.0) (JR/alen (JR/fget this :particles)) (* (JR/fget this :flow) @l_seconds))))
        (vreset! l_requested (JR/d2i (JR/fget this :credit)))
        (JR/fset this :credit (- (JR/fget this :credit) (double (JR/c2i @l_requested))))
        (do (vreset! l_i 0)
            (JR/jfor false false (and (and (< @l_i @l_requested) (not (== (JR/fget this :remaining) 0))) (< (JR/fget this :count) (JR/alen (JR/fget this :particles)))) (do (JR/vinc l_i 1 :int false))
            (GDParticleEmitter/jm_emit_0 this)))
        (and (and (JR/fget this :autoDestroy) (== (JR/fget this :remaining) 0)) (== (JR/fget this :count) 0))))
(JR/signature 'GDParticleEmitter :jm_step_1 "J" 'jm_step_1)

    
(defn jm_channel_2 [this p_index p_t]
  (let [ l_index p_index l_t p_t]
        (max 0 (min 255 (JR/d2i (JR/add (double (JR/c2i (JR/aget* (JR/fget this :start) l_index))) (* (double (JR/c2i (unchecked-int (unchecked-subtract (JR/aget* (JR/fget this :end) l_index) (JR/aget* (JR/fget this :start) l_index))))) l_t)))))))
(JR/signature 'GDParticleEmitter :jm_channel_2 "ID" 'jm_channel_2)

    
(defn jm_blend_5 [this p_index p_alpha p_red p_green p_blue]
  (let [ l_index p_index l_alpha p_alpha l_red p_red l_green p_green l_blue p_blue l_previous (volatile! nil) l_weight (volatile! nil) l_a (volatile! nil) l_r (volatile! nil) l_g (volatile! nil) l_b (volatile! nil)](JR/method
        (if (== l_alpha 0)
            (do
            (JR/jreturn)))
        (vreset! l_previous (JR/aget* (JR/fget this :pixels) l_index))
        (vreset! l_weight (if (JR/fget this :additive) 255 (unchecked-int (unchecked-subtract 255 l_alpha))))
        (vreset! l_a (min 255 (unchecked-int (unchecked-add l_alpha (JR/idiv (unchecked-int (unchecked-multiply (JR/urshift @l_previous 24) @l_weight)) 255)))))
        (vreset! l_r (min 255 (JR/idiv (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply l_red l_alpha)) (unchecked-int (unchecked-multiply (bit-and (JR/urshift @l_previous 16) 255) @l_weight)))) 255)))
        (vreset! l_g (min 255 (JR/idiv (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply l_green l_alpha)) (unchecked-int (unchecked-multiply (bit-and (JR/urshift @l_previous 8) 255) @l_weight)))) 255)))
        (vreset! l_b (min 255 (JR/idiv (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply l_blue l_alpha)) (unchecked-int (unchecked-multiply (bit-and @l_previous 255) @l_weight)))) 255)))
        (JR/aset* (JR/fget this :pixels) l_index (bit-or (bit-or (bit-or (JR/ishl @l_a 24) (JR/ishl @l_r 16)) (JR/ishl @l_g 8)) @l_b)))))
(JR/signature 'GDParticleEmitter :jm_blend_5 "IIIII" 'jm_blend_5)

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_left (volatile! nil) l_top (volatile! nil) l_right (volatile! nil) l_bottom (volatile! nil) l_pad (volatile! nil) l_p (volatile! nil) l_i (volatile! nil) l_stride (volatile! nil) l_rows (volatile! nil) l_length (volatile! nil) l_t (volatile! nil) l_alpha (volatile! nil) l_red (volatile! nil) l_green (volatile! nil) l_blue (volatile! nil) l_scale (volatile! nil) l_w (volatile! nil) l_h (volatile! nil) l_cx (volatile! nil) l_cy (volatile! nil) l_ox (volatile! nil) l_oy (volatile! nil) l_sy (volatile! nil) l_sample (volatile! nil) l_px (volatile! nil) l_py (volatile! nil) l_cos (volatile! nil) l_sin (volatile! nil) l_radius (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_sx (volatile! nil) l_direction (volatile! nil) l_k (volatile! nil) l_j (volatile! nil) l_extent (volatile! nil) l_pixel (volatile! nil)](JR/method
        (if (== (JR/fget this :count) 0)
            (do
            (JR/jreturn)))
        (vreset! l_left java.lang.Integer/MAX_VALUE)
        (vreset! l_top java.lang.Integer/MAX_VALUE)
        (vreset! l_right java.lang.Integer/MIN_VALUE)
        (vreset! l_bottom java.lang.Integer/MIN_VALUE)
        (vreset! l_pad (unchecked-int (unchecked-add 2 (JR/d2i (java.lang.Math/ceil (double (* (JR/add (JR/fget this :width) (JR/fget this :height)) (max (JR/fget this :initialSize) (JR/add (JR/fget this :initialSize) (JR/fget this :sizeChange))))))))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/fget this :count)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_p (JR/aget* (JR/fget this :particles) @l_i))
            (vreset! l_left (min @l_left (unchecked-int (unchecked-subtract (JR/i32 (JR/fget @l_p :x)) @l_pad))))
            (vreset! l_right (max @l_right (unchecked-int (unchecked-add (JR/i32 (JR/fget @l_p :x)) @l_pad))))
            (vreset! l_top (min @l_top (unchecked-int (unchecked-subtract (JR/i32 (JR/fget @l_p :y)) @l_pad))))
            (vreset! l_bottom (max @l_bottom (unchecked-int (unchecked-add (JR/i32 (JR/fget @l_p :y)) @l_pad))))))
        (vreset! l_left (max @l_left (unchecked-int (unchecked-subtract (JR/invoke l_graphics :jm_getClipX_0) l_x))))
        (vreset! l_top (max @l_top (unchecked-int (unchecked-subtract (JR/invoke l_graphics :jm_getClipY_0) l_y))))
        (vreset! l_right (min @l_right (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipX_0) (JR/invoke l_graphics :jm_getClipWidth_0))) l_x))))
        (vreset! l_bottom (min @l_bottom (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke l_graphics :jm_getClipY_0) (JR/invoke l_graphics :jm_getClipHeight_0))) l_y))))
        (vreset! l_stride (unchecked-int (unchecked-subtract @l_right @l_left)))
        (vreset! l_rows (unchecked-int (unchecked-subtract @l_bottom @l_top)))
        (if (or (<= @l_stride 0) (<= @l_rows 0))
            (do
            (JR/jreturn)))
        (vreset! l_length (unchecked-int (unchecked-multiply @l_stride @l_rows)))
        (if (< (JR/alen (JR/fget this :pixels)) @l_length)
            (do
            (JR/fset this :pixels (JR/anew "INT" 1 (unchecked-int (unchecked-add @l_length (JR/idiv @l_length 4)))))))
        (java.util.Arrays/fill (JR/fget this :pixels) 0 @l_length 0)
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i (JR/fget this :count)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_p (JR/aget* (JR/fget this :particles) @l_i))
            (vreset! l_t (JR/div (JR/fget @l_p :age) (JR/fget @l_p :life)))
            (vreset! l_alpha (GDParticleEmitter/jm_channel_2 this 3 @l_t))
            (vreset! l_red (GDParticleEmitter/jm_channel_2 this 0 @l_t))
            (vreset! l_green (GDParticleEmitter/jm_channel_2 this 1 @l_t))
            (vreset! l_blue (GDParticleEmitter/jm_channel_2 this 2 @l_t))
            (vreset! l_scale (JR/add (JR/fget this :initialSize) (* @l_t (JR/fget this :sizeChange))))
            (vreset! l_w (max 1 (JR/i32 (java.lang.Math/round (double (* (JR/fget this :width) @l_scale))))))
            (vreset! l_h (max 1 (JR/i32 (java.lang.Math/round (double (* (JR/fget this :height) @l_scale))))))
            (vreset! l_cx (unchecked-int (unchecked-subtract (JR/i32 (java.lang.Math/round (double (JR/fget @l_p :x)))) @l_left)))
            (vreset! l_cy (unchecked-int (unchecked-subtract (JR/i32 (java.lang.Math/round (double (JR/fget @l_p :y)))) @l_top)))
            (if (JR/fget this :disk)
                (do
                (do (vreset! l_dy (max (unchecked-int (unchecked-negate (JR/c2i @l_w))) (unchecked-int (unchecked-negate (JR/c2i @l_cy)))))
                    (JR/jfor false false (<= @l_dy (min @l_w (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_rows 1)) @l_cy)))) (do (JR/vinc l_dy 1 :double false))
                    (vreset! l_extent (JR/d2i (java.lang.Math/sqrt (double (- (* (double (JR/c2i @l_w)) (double (JR/c2i @l_w))) (* @l_dy @l_dy))))))
                    (do (vreset! l_dx (max (unchecked-int (unchecked-negate (JR/c2i @l_extent))) (unchecked-int (unchecked-negate (JR/c2i @l_cx)))))
                        (JR/jfor false false (<= @l_dx (min @l_extent (unchecked-int (unchecked-subtract (unchecked-int (unchecked-subtract @l_stride 1)) @l_cx)))) (do (JR/vinc l_dx 1 :double false))
                        (GDParticleEmitter/jm_blend_5 this (JR/add (JR/add (* (JR/add (double (JR/c2i @l_cy)) @l_dy) (double (JR/c2i @l_stride))) (double (JR/c2i @l_cx))) @l_dx) @l_alpha @l_red @l_green @l_blue))))))
                (if (JR/fget this :line)
                (do
                (vreset! l_direction (if (and (JR/eq (JR/fget @l_p :spin) 0) (or (not (JR/eq (JR/fget @l_p :vx) 0)) (not (JR/eq (JR/fget @l_p :vy) 0)))) (java.lang.Math/atan2 (double (JR/fget @l_p :vy)) (double (JR/fget @l_p :vx))) (JR/add (JR/fget @l_p :bearing) (* (JR/fget @l_p :age) (JR/fget @l_p :spin)))))
                (vreset! l_cos (java.lang.Math/cos (double @l_direction)))
                (vreset! l_sin (java.lang.Math/sin (double @l_direction)))
                (do (vreset! l_j (JR/idiv (unchecked-int (unchecked-negate (JR/c2i @l_w))) 2))
                    (JR/jfor false false (< @l_j (unchecked-int (unchecked-subtract @l_w (JR/idiv @l_w 2)))) (do (JR/vinc l_j 1 :int false))
                    (do (vreset! l_k (JR/idiv (unchecked-int (unchecked-negate (JR/c2i @l_h))) 2))
                        (JR/jfor false false (< @l_k (unchecked-int (unchecked-subtract @l_h (JR/idiv @l_h 2)))) (do (JR/vinc l_k 1 :int false))
                        (vreset! l_px (unchecked-int (unchecked-add @l_cx (JR/i32 (java.lang.Math/round (double (- (* @l_cos (double (JR/c2i @l_j))) (* @l_sin (double (JR/c2i @l_k))))))))))
                        (vreset! l_py (unchecked-int (unchecked-add @l_cy (JR/i32 (java.lang.Math/round (double (JR/add (* @l_sin (double (JR/c2i @l_j))) (* @l_cos (double (JR/c2i @l_k))))))))))
                        (if (and (and (and (>= @l_px 0) (>= @l_py 0)) (< @l_px @l_stride)) (< @l_py @l_rows))
                            (do
                            (GDParticleEmitter/jm_blend_5 this (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_py @l_stride)) @l_px)) @l_alpha @l_red @l_green @l_blue))))))))
                (if (not (JR/eq (JR/fget @l_p :spin) 0))
                (do
                (vreset! l_cos (java.lang.Math/cos (double (* (JR/fget @l_p :age) (JR/fget @l_p :spin)))))
                (vreset! l_sin (java.lang.Math/sin (double (* (JR/fget @l_p :age) (JR/fget @l_p :spin)))))
                (vreset! l_radius (JR/d2i (java.lang.Math/ceil (double (/ (double (java.lang.Math/hypot (double @l_w) (double @l_h))) 2.0)))))
                (do (vreset! l_py (max 0 (unchecked-int (unchecked-subtract @l_cy @l_radius))))
                    (JR/jfor false false (< @l_py (min @l_rows (unchecked-int (unchecked-add @l_cy @l_radius)))) (do (JR/vinc l_py 1 :int false))
                    (do (vreset! l_px (max 0 (unchecked-int (unchecked-subtract @l_cx @l_radius))))
                        (JR/jfor false true (< @l_px (min @l_stride (unchecked-int (unchecked-add @l_cx @l_radius)))) (do (JR/vinc l_px 1 :int false))
                        (vreset! l_dx (JR/add (double (JR/c2i (unchecked-int (unchecked-subtract @l_px @l_cx)))) 0.5))
                        (vreset! l_dy (JR/add (double (JR/c2i (unchecked-int (unchecked-subtract @l_py @l_cy)))) 0.5))
                        (vreset! l_sx (JR/d2i (java.lang.Math/floor (double (* (JR/add 0.5 (/ (double (JR/add (* @l_dx @l_cos) (* @l_dy @l_sin))) (double (JR/c2i @l_w)))) (double (JR/c2i (JR/fget this :textureWidth))))))))
                        (vreset! l_sy (JR/d2i (java.lang.Math/floor (double (* (JR/add 0.5 (/ (double (- (* @l_dy @l_cos) (* @l_dx @l_sin))) (double (JR/c2i @l_h)))) (double (JR/c2i (JR/fget this :textureHeight))))))))
                        (if (or (or (or (< @l_sx 0) (< @l_sy 0)) (>= @l_sx (JR/fget this :textureWidth))) (>= @l_sy (JR/fget this :textureHeight)))
                            (do
                            (JR/jcontinue)))
                        (vreset! l_sample (JR/aget* (JR/fget this :texture) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_sy (JR/fget this :textureWidth))) @l_sx))))
                        (GDParticleEmitter/jm_blend_5 this (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_py @l_stride)) @l_px)) (JR/idiv (unchecked-int (unchecked-multiply @l_alpha (JR/urshift @l_sample 24))) 255) (JR/idiv (unchecked-int (unchecked-multiply @l_red (bit-and (JR/urshift @l_sample 16) 255))) 255) (JR/idiv (unchecked-int (unchecked-multiply @l_green (bit-and (JR/urshift @l_sample 8) 255))) 255) (JR/idiv (unchecked-int (unchecked-multiply @l_blue (bit-and @l_sample 255))) 255)))))))
                (do
                (vreset! l_ox (unchecked-int (unchecked-subtract @l_cx (JR/idiv @l_w 2))))
                (vreset! l_oy (unchecked-int (unchecked-subtract @l_cy (JR/idiv @l_h 2))))
                (do (vreset! l_py (max 0 @l_oy))
                    (JR/jfor false false (< @l_py (min @l_rows (unchecked-int (unchecked-add @l_oy @l_h)))) (do (JR/vinc l_py 1 :int false))
                    (vreset! l_sy (JR/idiv (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract @l_py @l_oy)) (JR/fget this :textureHeight))) @l_h))
                    (do (vreset! l_px (max 0 @l_ox))
                        (JR/jfor false false (< @l_px (min @l_stride (unchecked-int (unchecked-add @l_ox @l_w)))) (do (JR/vinc l_px 1 :int false))
                        (vreset! l_sample (JR/aget* (JR/fget this :texture) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_sy (JR/fget this :textureWidth))) (JR/idiv (unchecked-int (unchecked-multiply (unchecked-int (unchecked-subtract @l_px @l_ox)) (JR/fget this :textureWidth))) @l_w)))))
                        (GDParticleEmitter/jm_blend_5 this (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_py @l_stride)) @l_px)) (JR/idiv (unchecked-int (unchecked-multiply @l_alpha (JR/urshift @l_sample 24))) 255) (JR/idiv (unchecked-int (unchecked-multiply @l_red (bit-and (JR/urshift @l_sample 16) 255))) 255) (JR/idiv (unchecked-int (unchecked-multiply @l_green (bit-and (JR/urshift @l_sample 8) 255))) 255) (JR/idiv (unchecked-int (unchecked-multiply @l_blue (bit-and @l_sample 255))) 255))))))))))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i @l_length) (do (JR/vinc l_i 1 :int false))
            (vreset! l_pixel (JR/aget* (JR/fget this :pixels) @l_i))
            (vreset! l_alpha (JR/urshift @l_pixel 24))
            (if (and (> @l_alpha 0) (< @l_alpha 255))
                (do
                (JR/aset* (JR/fget this :pixels) @l_i (bit-or (bit-or (bit-or (JR/ishl @l_alpha 24) (JR/ishl (JR/idiv (unchecked-int (unchecked-multiply (bit-and (JR/urshift @l_pixel 16) 255) 255)) @l_alpha) 16)) (JR/ishl (JR/idiv (unchecked-int (unchecked-multiply (bit-and (JR/urshift @l_pixel 8) 255) 255)) @l_alpha) 8)) (JR/idiv (unchecked-int (unchecked-multiply (bit-and @l_pixel 255) 255)) @l_alpha)))))))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :pixels) 0 @l_stride (unchecked-int (unchecked-add l_x @l_left)) (unchecked-int (unchecked-add l_y @l_top)) @l_stride @l_rows true))))
(JR/signature 'GDParticleEmitter :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)


(ns GDParticleEmitter_Particle)

(JR/register 'GDParticleEmitter_Particle nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :x 0.0)
  (JR/fdefault this :y 0.0)
  (JR/fdefault this :vx 0.0)
  (JR/fdefault this :vy 0.0)
  (JR/fdefault this :age 0.0)
  (JR/fdefault this :life 0.0)
  (JR/fdefault this :spin 0.0)
  (JR/fdefault this :bearing 0.0)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDParticleEmitter_Particle)] (jinit_0 o) o))



