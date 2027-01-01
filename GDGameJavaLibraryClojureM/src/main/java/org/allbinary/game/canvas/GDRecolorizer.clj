;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
(ns GDRecolorizer)

(JR/register 'GDRecolorizer nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDRecolorizer/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :rules nil)
  (JR/fdefault this :sources nil)
  (JR/fdefault this :rendered nil)
    (JR/fset this :rendered (JR/jvm-new java.util.HashMap))
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        (JR/fset this :rules (JR/anew "Object" 1 0))
        (JR/fset this :sources (JR/anew "Object" 2 0 0)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDRecolorizer)] (jinit_0 o) o))

    
(defn jinit_3 [this p_previous p_sources p_rule]
  (let [ l_previous p_previous l_sources p_sources l_rule p_rule]
    nil (jinitfields this)
        (JR/fset this :sources l_sources)
        (JR/fset this :rules (JR/anew "Object" 1 (unchecked-int (unchecked-add (JR/alen (JR/fget l_previous :rules)) 1))))
        (JR/arraycopy (JR/fget l_previous :rules) 0 (JR/fget this :rules) 0 (JR/alen (JR/fget l_previous :rules)))
        (JR/aset* (JR/fget this :rules) (JR/alen (JR/fget l_previous :rules)) l_rule))
  this)

(defn jnew_3 [p_previous p_sources p_rule ]
  (let [o (JR/alloc 'GDRecolorizer)] (jinit_3 o p_previous p_sources p_rule) o))

    
(defn jm_apply_2 [p_pixels p_rules]
  (let [this nil l_pixels p_pixels l_rules p_rules l_pixel (volatile! nil) l_color (volatile! nil) l_j (volatile! nil) l_i (volatile! nil)]
        (vreset! l_pixel (GDRecolorizer_Hsl/jnew_1 0))
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/alen l_pixels)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_color (JR/aget* l_pixels @l_i))
            (if (== (JR/urshift @l_color 24) 0)
                (do
                (JR/jcontinue)))
            (JR/invoke @l_pixel :jm_set_1 @l_color)
            (do (vreset! l_j (unchecked-int (unchecked-subtract (JR/alen l_rules) 1)))
                (JR/jfor true false (>= @l_j 0) (do (JR/vinc l_j -1 :int false))
                (if (JR/invoke (JR/aget* l_rules @l_j) :jm_matches_1 @l_pixel)
                    (do
                    (JR/aset* l_pixels @l_i (bit-or (bit-and @l_color (unchecked-int 0xff000000)) (JR/invoke (JR/aget* l_rules @l_j) :jm_rgb_1 @l_pixel)))
                    (JR/jbreak)))))))))

    
(defn jm_frame_2 [this p_animation p_frame]
  (let [ l_animation p_animation l_frame p_frame l_frames (volatile! nil) l_source (volatile! nil) l_image (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_pixels (volatile! nil) l_mapped (volatile! nil)]
        (vreset! l_frames (JR/aget* (JR/fget this :sources) (max 0 (min l_animation (unchecked-int (unchecked-subtract (JR/alen (JR/fget this :sources)) 1))))))
        (vreset! l_source (JR/aget* @l_frames (java.lang.Math/floorMod (double l_frame) (double (JR/alen @l_frames)))))
        (if (not (JR/invoke (JR/fget this :rendered) :jm_containsKey_1 @l_source))
            (do
            (vreset! l_image (JR/invoke @l_source :jm_getSource_0))
            (vreset! l_width (JR/invoke @l_image :jm_getWidth_0))
            (vreset! l_height (JR/invoke @l_image :jm_getHeight_0))
            (vreset! l_pixels (JR/anew "INT" 1 (unchecked-int (unchecked-multiply @l_width @l_height))))
            (JR/invoke @l_image :jm_getRGB_7 @l_pixels 0 @l_width 0 0 @l_width @l_height)
            (GDRecolorizer/jm_apply_2 @l_pixels (JR/fget this :rules))
            (vreset! l_mapped (GDWorldImage/jnew_1 @l_image))
            (JR/invoke @l_mapped :jm_setFrame_1 @l_pixels)
            (JR/invoke (JR/fget this :rendered) :jm_put_2 @l_source @l_mapped)))
        (JR/invoke (JR/fget this :rendered) :jm_get_1 @l_source)))
(JR/signature 'GDRecolorizer :jm_frame_2 "II" 'jm_frame_2)


(ns GDRecolorizer_Hsl)

(JR/register 'GDRecolorizer_Hsl nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :hue 0.0)
  (JR/fdefault this :saturation 0.0)
  (JR/fdefault this :lightness 0.0)
  this)

        
(defn jinit_1 [this p_color]
  (let [ l_color p_color]
    nil (jinitfields this)
            (GDRecolorizer_Hsl/jm_set_1 this l_color))
  this)

(defn jnew_1 [p_color ]
  (let [o (JR/alloc 'GDRecolorizer_Hsl)] (jinit_1 o p_color) o))

        
(defn jm_set_1 [this p_color]
  (let [ l_color p_color l_r (volatile! nil) l_g (volatile! nil) l_b (volatile! nil) l_high (volatile! nil) l_low (volatile! nil) l_range (volatile! nil)]
            (vreset! l_r (/ (double (double (JR/c2i (bit-and (JR/ishr l_color 16) 255)))) 255.0))
            (vreset! l_g (/ (double (double (JR/c2i (bit-and (JR/ishr l_color 8) 255)))) 255.0))
            (vreset! l_b (/ (double (double (JR/c2i (bit-and l_color 255)))) 255.0))
            (vreset! l_high (max @l_r (max @l_g @l_b)))
            (vreset! l_low (min @l_r (min @l_g @l_b)))
            (vreset! l_range (- @l_high @l_low))
            (JR/fset this :lightness (/ (double (JR/add @l_high @l_low)) 2.0))
            (if (== @l_range 0.0)
                (do
                (JR/fset this :hue 0.0)
                (JR/fset this :saturation 0.0))
                (do
                (JR/fset this :saturation (/ (double @l_range) (if (> (JR/fget this :lightness) 0.5) (- (- 2.0 @l_high) @l_low) (JR/add @l_high @l_low))))
                (if (== @l_high @l_r)
                    (do
                    (JR/fset this :hue (JR/add (/ (double (- @l_g @l_b)) @l_range) (double (JR/c2i (if (< @l_g @l_b) 6 0))))))
                    (if (== @l_high @l_g)
                    (do
                    (JR/fset this :hue (JR/add (/ (double (- @l_b @l_r)) @l_range) 2.0)))
                    (do
                    (JR/fset this :hue (JR/add (/ (double (- @l_r @l_g)) @l_range) 4.0)))))
                (JR/fset this :hue (/ (double (JR/fget this :hue)) 6.0))))))
(JR/signature 'GDRecolorizer_Hsl :jm_set_1 "I" 'jm_set_1)


(ns GDRecolorizer_Rule)

(JR/register 'GDRecolorizer_Rule nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :from nil)
  (JR/fdefault this :to nil)
  (JR/fdefault this :hueScope 0.0)
  (JR/fdefault this :saturationScope 0.0)
  (JR/fdefault this :lightnessScope 0.0)
  this)

        
(defn jinit_5 [this p_from p_to p_hue p_saturation p_lightness]
  (let [ l_from p_from l_to p_to l_hue p_hue l_saturation p_saturation l_lightness p_lightness]
    nil (jinitfields this)
            (JR/fset this :from (GDRecolorizer_Hsl/jnew_1 l_from))
            (JR/fset this :to (GDRecolorizer_Hsl/jnew_1 l_to))
            (JR/fset this :hueScope (max 0 (/ (double l_hue) 360.0)))
            (JR/fset this :saturationScope (max 0 (/ (double l_saturation) 100.0)))
            (JR/fset this :lightnessScope (max 0 (/ (double l_lightness) 100.0))))
  this)

(defn jnew_5 [p_from p_to p_hue p_saturation p_lightness ]
  (let [o (JR/alloc 'GDRecolorizer_Rule)] (jinit_5 o p_from p_to p_hue p_saturation p_lightness) o))

        
(defn jm_clamp_1 [p_value]
  (let [this nil l_value p_value]
            (max 0 (min 1 l_value))))

        
(defn jm_wrap_1 [p_value]
  (let [this nil l_value p_value]
            (- l_value (java.lang.Math/floor (double l_value)))))

        
(defn jm_matches_1 [this p_pixel]
  (let [ l_pixel p_pixel l_difference (volatile! nil)]
            (vreset! l_difference (- (GDRecolorizer_Rule/jm_wrap_1 (JR/add (- (JR/fget l_pixel :hue) (JR/fget (JR/fget this :from) :hue)) 0.5)) 0.5))
            (and (and (or (>= (JR/fget this :hueScope) 0.5) (<= (abs @l_difference) (JR/fget this :hueScope))) (<= (abs (- (JR/fget l_pixel :saturation) (JR/fget (JR/fget this :from) :saturation))) (JR/fget this :saturationScope))) (<= (abs (- (JR/fget l_pixel :lightness) (JR/fget (JR/fget this :from) :lightness))) (JR/fget this :lightnessScope)))))
(JR/signature 'GDRecolorizer_Rule :jm_matches_1 "Lorg/allbinary/game/canvas/GDRecolorizer$Hsl;" 'jm_matches_1)

        
(defn jm_rgb_1 [this p_pixel]
  (let [ l_pixel p_pixel l_hue (volatile! nil) l_saturation (volatile! nil) l_lightness (volatile! nil)]
            (vreset! l_hue (* 360 (if (JR/eq (JR/fget l_pixel :saturation) 0) (JR/fget (JR/fget this :to) :hue) (GDRecolorizer_Rule/jm_wrap_1 (JR/add (- (JR/fget l_pixel :hue) (JR/fget (JR/fget this :from) :hue)) (JR/fget (JR/fget this :to) :hue))))))
            (vreset! l_saturation (if (> (JR/fget l_pixel :lightness) 0.999) (JR/fget (JR/fget this :to) :saturation) (GDRecolorizer_Rule/jm_clamp_1 (- (JR/add (JR/fget l_pixel :saturation) (JR/fget (JR/fget this :to) :saturation)) (JR/fget (JR/fget this :from) :saturation)))))
            (vreset! l_lightness (GDRecolorizer_Rule/jm_clamp_1 (- (JR/add (JR/fget l_pixel :lightness) (JR/fget (JR/fget this :to) :lightness)) (JR/fget (JR/fget this :from) :lightness))))
            (bit-or (bit-or (JR/ishl (JR/scall 'GDInstructionOperands :jm_channel_4 @l_hue @l_saturation @l_lightness 0) 16) (JR/ishl (JR/scall 'GDInstructionOperands :jm_channel_4 @l_hue @l_saturation @l_lightness 8) 8)) (JR/scall 'GDInstructionOperands :jm_channel_4 @l_hue @l_saturation @l_lightness 4))))
(JR/signature 'GDRecolorizer_Rule :jm_rgb_1 "Lorg/allbinary/game/canvas/GDRecolorizer$Hsl;" 'jm_rgb_1)



