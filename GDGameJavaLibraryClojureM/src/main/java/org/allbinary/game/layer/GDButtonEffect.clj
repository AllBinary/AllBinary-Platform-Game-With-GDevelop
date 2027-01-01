;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

;; State transitions for built-in sprite button effects with a single idle frame. 
(ns GDButtonEffect)

(JR/register 'GDButtonEffect nil '[])

(def jsv_EMPTY (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_EMPTY [] (JR/ensure-init jclinit-state jclinit) @jsv_EMPTY)
(defn jstatic_set_EMPTY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_EMPTY v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_EMPTY (GDButtonEffect/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :mode nil)
  (JR/fdefault this :state nil)
  (JR/fdefault this :target nil)
  (JR/fdefault this :easing nil)
  (JR/fdefault this :start 0)
  (JR/fdefault this :duration 0)
  (JR/fdefault this :from 0.0)
  (JR/fdefault this :to 0.0)
  (JR/fdefault this :value 0.0)
  (JR/fdefault this :color 0)
  (JR/fdefault this :fromColor 0)
  (JR/fdefault this :toColor 0)
  (JR/fdefault this :source nil)
  (JR/fdefault this :output nil)
  (JR/fdefault this :width 0)
  (JR/fdefault this :height 0)
  (JR/fdefault this :drawWidth 0)
  (JR/fdefault this :drawHeight 0)
  (JR/fdefault this :thickness 0)
  (JR/fdefault this :edge 0)
  (JR/fdefault this :outlined false)
  (JR/fdefault this :outline nil)
    (JR/fset this :mode "")
    (JR/fset this :state "")
    (JR/fset this :target "")
    (JR/fset this :easing "")
    (JR/fset this :color (unchecked-int 0xffffff))
    (JR/fset this :source (JR/anew "INT" 1 0))
    (JR/fset this :output (JR/anew "INT" 1 0))
    (JR/fset this :outline (JR/anew "INT" 1 0))
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDButtonEffect)] (jinit_0 o) o))

    
(defn jinit_4 [this p_mode p_asset p_thickness p_outline]
  (let [ l_mode p_mode l_asset p_asset l_thickness p_thickness l_outline p_outline l_image (volatile! nil)]
    nil (jinitfields this)(JR/method
        (JR/fset this :mode l_mode)
        (JR/fset this :thickness l_thickness)
        (if (not (JR/invoke l_outline :jm_isEmpty_0))
            (do
            (JR/fset this :edge (JR/scall 'GDRichText :jm_rgb_1 l_outline))))
        (if (or (JR/invoke l_mode :jm_endsWith_1 "ButtonAnimationName") (JR/invoke l_mode :jm_endsWith_1 "ButtonAngleTween"))
            (do
            (JR/jreturn)))
        (vreset! l_image (JR/scall 'GDWorldImage :jm_load_1 l_asset))
        (JR/fset this :width (JR/invoke @l_image :jm_getWidth_0))
        (JR/fset this :height (JR/invoke @l_image :jm_getHeight_0))
        (JR/fset this :source (JR/anew "INT" 1 (unchecked-int (unchecked-multiply (JR/fget this :width) (JR/fget this :height)))))
        (JR/invoke @l_image :jm_getRGB_7 (JR/fget this :source) 0 (JR/fget this :width) 0 0 (JR/fget this :width) (JR/fget this :height))))
  this)

(defn jnew_4 [p_mode p_asset p_thickness p_outline ]
  (let [o (JR/alloc 'GDButtonEffect)] (jinit_4 o p_mode p_asset p_thickness p_outline) o))

    
(defn jm_target_0 [this]
  (let []
        (JR/fget this :target)))

    
(defn jm_value_0 [this]
  (let []
        (JR/fget this :value)))

    
(defn jm_color_0 [this]
  (let []
        (JR/fget this :color)))

    
(defn jm_ease_1 [this p_t]
  (let [ l_t p_t l_shift (volatile! nil) l_bump (volatile! nil)](JR/method
        (if (JR/sequals "easeOutQuad" (JR/fget this :easing))
            (do
            (JR/jreturn (* l_t (- 2.0 l_t)))))
        (if (JR/sequals "easeInOutQuad" (JR/fget this :easing))
            (do
            (JR/jreturn (if (< l_t 0.5) (* (* 2.0 l_t) l_t) (- 1.0 (* (* 2.0 (- 1.0 l_t)) (- 1.0 l_t)))))))
        (if (JR/sequals "easeOutBounce" (JR/fget this :easing))
            (do
            (if (< l_t (/ (double 1.0) 2.75))
                (do
                (JR/jreturn (* (* 7.5625 l_t) l_t))))
            (vreset! l_shift (if (< l_t (/ (double 2.0) 2.75)) 1.5 (if (< l_t (/ (double 2.5) 2.75)) 2.25 2.625)))
            (vreset! l_bump (- l_t (/ (double @l_shift) 2.75)))
            (JR/jreturn (JR/add (* (* 7.5625 @l_bump) @l_bump) (if (== @l_shift 1.5) 0.75 (if (== @l_shift 2.25) 0.9375 0.984375))))))
        l_t)))
(JR/signature 'GDButtonEffect :jm_ease_1 "D" 'jm_ease_1)

    
(defn jm_update_6 [this p_layer p_next p_requested p_now p_easing p_millis]
  (let [ l_layer p_layer l_next p_next l_requested p_requested l_now p_now l_easing p_easing l_millis p_millis l_changed (volatile! nil) l_elapsed (volatile! nil) l_progress (volatile! nil) l_a (volatile! nil) l_b (volatile! nil) l_shift (volatile! nil)](JR/method
        (vreset! l_changed (not (JR/sequals l_next (JR/fget this :state))))
        (if @l_changed
            (do
            (JR/fset this :duration (if (JR/invoke (JR/fget this :state) :jm_isEmpty_0) 0 l_millis))
            (JR/fset this :state l_next)
            (JR/fset this :start l_now)
            (JR/fset this :easing l_easing)
            (JR/fset this :target l_requested)
            (if (JR/invoke (JR/fget this :mode) :jm_endsWith_1 "ButtonAnimationName")
                (do
                (if (and (not (JR/invoke l_requested :jm_isEmpty_0)) (JR/invoke (JR/fget l_layer :gdObject) :jm_setAnimation_1 (JR/invoke (JR/fget l_layer :gdObject) :jm_getAnimation_1 l_requested)))
                    (do
                    (JR/invoke l_layer :jm_resetAnimation_0)))
                (JR/jreturn)))
            (if (JR/invoke (JR/fget this :mode) :jm_endsWith_1 "ButtonColorTintTween")
                (do
                (JR/fset this :fromColor (JR/fget this :color))
                (JR/fset this :toColor (JR/scall 'GDRichText :jm_rgb_1 l_requested)))
                (if (not (JR/invoke (JR/fget this :mode) :jm_endsWith_1 "ButtonObjectEffects"))
                (do
                (JR/fset this :from (JR/fget this :value))
                (JR/fset this :to (java.lang.Double/parseDouble l_requested))))))
            (if (== (JR/fget this :duration) 0)
            (do
            (JR/jreturn))))
        (vreset! l_elapsed (max 0 (unchecked-subtract l_now (JR/fget this :start))))
        (if (>= @l_elapsed (JR/fget this :duration))
            (do
            (JR/fset this :duration 0)))
        (vreset! l_progress (if (== (JR/fget this :duration) 0) 1 (GDButtonEffect/jm_ease_1 this (/ (double (double (JR/c2i @l_elapsed))) (double (JR/c2i (JR/fget this :duration)))))))
        (JR/fset this :value (JR/add (JR/fget this :from) (* (- (JR/fget this :to) (JR/fget this :from)) @l_progress)))
        (if (JR/invoke (JR/fget this :mode) :jm_endsWith_1 "ButtonAngleTween")
            (do
            (JR/invoke (JR/fget l_layer :gdObject) :jm_setAngle_2 (JR/i16 (java.lang.Math/round (double (JR/fget this :value)))) l_layer)
            (JR/jreturn)))
        (if (JR/invoke (JR/fget this :mode) :jm_endsWith_1 "ButtonScaleTween")
            (do
            (JR/fset (JR/fget l_layer :gdObject) :scaleX (JR/f32 (JR/fget this :value)))
            (JR/fset (JR/fget l_layer :gdObject) :scaleY (JR/f32 (JR/fget this :value)))))
        (if (JR/invoke (JR/fget this :mode) :jm_endsWith_1 "ButtonColorTintTween")
            (do
            (JR/fset this :color 0)
            (do (vreset! l_shift 0)
                (JR/jfor false false (<= @l_shift 16) (do (vreset! l_shift (unchecked-int (unchecked-add @l_shift 8))))
                (vreset! l_a (bit-and (JR/urshift (JR/fget this :fromColor) @l_shift) 255))
                (vreset! l_b (bit-and (JR/urshift (JR/fget this :toColor) @l_shift) 255))
                (JR/fset this :color (bit-or (JR/fget this :color) (JR/ishl (JR/i32 (java.lang.Math/round (double (JR/add (double (JR/c2i @l_a)) (* (double (JR/c2i (unchecked-int (unchecked-subtract @l_b @l_a)))) @l_progress))))) @l_shift)))))))
        (GDButtonEffect/jm_rasterize_1 this l_layer))))
(JR/signature 'GDButtonEffect :jm_update_6 "Lorg/allbinary/game/layer/GDGameLayer;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;J" 'jm_update_6)

    
(defn jm_rasterize_1 [this p_layer]
  (let [ l_layer p_layer l_scale (volatile! nil) l_count (volatile! nil) l_grey (volatile! nil) l_brightness (volatile! nil) l_red (volatile! nil) l_green (volatile! nil) l_blue (volatile! nil) l_row (volatile! nil) l_px (volatile! nil) l_r (volatile! nil) l_g (volatile! nil) l_b (volatile! nil) l_rgb (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_i (volatile! nil)](JR/method
        (if (== (JR/alen (JR/fget this :source)) 0)
            (do
            (JR/jreturn)))
        (vreset! l_scale (JR/invoke (JR/fget this :mode) :jm_endsWith_1 "ButtonScaleTween"))
        (JR/fset this :drawWidth (max 1 (if @l_scale (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i (JR/fget this :width))) (JR/fget this :value))))) (JR/fget (JR/fget l_layer :gdObject) :width))))
        (JR/fset this :drawHeight (max 1 (if @l_scale (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i (JR/fget this :height))) (JR/fget this :value))))) (JR/fget (JR/fget l_layer :gdObject) :height))))
        (vreset! l_count (unchecked-int (unchecked-multiply (JR/fget this :drawWidth) (JR/fget this :drawHeight))))
        (if (< (JR/alen (JR/fget this :output)) @l_count)
            (do
            (JR/fset this :output (JR/anew "INT" 1 @l_count))))
        (vreset! l_grey (JR/sequals "BlackAndWhite" (JR/fget this :target)))
        (vreset! l_brightness (if (JR/invoke (JR/fget this :mode) :jm_endsWith_1 "ButtonObjectEffectTween") (JR/fget this :value) 1))
        (vreset! l_red (/ (double (* (double (JR/c2i (bit-and (JR/ishr (JR/fget this :color) 16) 255))) @l_brightness)) 255.0))
        (vreset! l_green (/ (double (* (double (JR/c2i (bit-and (JR/ishr (JR/fget this :color) 8) 255))) @l_brightness)) 255.0))
        (vreset! l_blue (/ (double (* (double (JR/c2i (bit-and (JR/fget this :color) 255))) @l_brightness)) 255.0))
        (do (vreset! l_y 0)
            (JR/jfor false false (< @l_y (JR/fget this :drawHeight)) (do (JR/vinc l_y 1 :int false))
            (vreset! l_row (unchecked-int (unchecked-multiply (JR/idiv (unchecked-int (unchecked-multiply @l_y (JR/fget this :height))) (JR/fget this :drawHeight)) (JR/fget this :width))))
            (do (vreset! l_x 0)
                (JR/jfor false false (< @l_x (JR/fget this :drawWidth)) (do (JR/vinc l_x 1 :int false))
                (vreset! l_px (JR/aget* (JR/fget this :source) (unchecked-int (unchecked-add @l_row (JR/idiv (unchecked-int (unchecked-multiply @l_x (JR/fget this :width))) (JR/fget this :drawWidth))))))
                (vreset! l_r (min 255 (JR/d2i (* (double (JR/c2i (bit-and (JR/ishr @l_px 16) 255))) @l_red))))
                (vreset! l_g (min 255 (JR/d2i (* (double (JR/c2i (bit-and (JR/ishr @l_px 8) 255))) @l_green))))
                (vreset! l_b (min 255 (JR/d2i (* (double (JR/c2i (bit-and @l_px 255))) @l_blue))))
                (vreset! l_rgb (if @l_grey (unchecked-int (unchecked-multiply (JR/idiv (unchecked-int (unchecked-add (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_r 299)) (unchecked-int (unchecked-multiply @l_g 587)))) (unchecked-int (unchecked-multiply @l_b 114)))) 1000) (unchecked-int 0x010101))) (bit-or (bit-or (JR/ishl @l_r 16) (JR/ishl @l_g 8)) @l_b)))
                (JR/aset* (JR/fget this :output) (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply @l_y (JR/fget this :drawWidth))) @l_x)) (bit-or (bit-and @l_px (unchecked-int 0xff000000)) @l_rgb))))))
        (JR/fset this :outlined (JR/sequals "Outline" (JR/fget this :target)))
        (if (JR/fget this :outlined)
            (do
            (if (not (== (JR/alen (JR/fget this :outline)) @l_count))
                (do
                (JR/fset this :outline (JR/anew "INT" 1 @l_count))))
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i @l_count) (do (JR/vinc l_i 1 :int false))
                (JR/aset* (JR/fget this :outline) @l_i (bit-or (bit-and (JR/aget* (JR/fget this :output) @l_i) (unchecked-int 0xff000000)) (JR/fget this :edge))))))))))
(JR/signature 'GDButtonEffect :jm_rasterize_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_rasterize_1)

    
(defn jm_paint_3 [this p_graphics p_x p_y]
  (let [ l_graphics p_graphics l_x p_x l_y p_y l_dx (volatile! nil) l_dy (volatile! nil) l_step (volatile! nil)](JR/method
        (if (== (JR/alen (JR/fget this :output)) 0)
            (do
            (JR/jreturn false)))
        (if (JR/fget this :outlined)
            (do
            (do (vreset! l_step 0)
                (JR/jfor false false (< @l_step 16) (do (JR/vinc l_step 1 :int false))
                (vreset! l_dx (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i (JR/fget this :thickness))) (java.lang.Math/cos (double (/ (double (* (double (JR/c2i @l_step)) java.lang.Math/PI)) 8.0))))))))
                (vreset! l_dy (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i (JR/fget this :thickness))) (java.lang.Math/sin (double (/ (double (* (double (JR/c2i @l_step)) java.lang.Math/PI)) 8.0))))))))
                (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :outline) 0 (JR/fget this :drawWidth) (unchecked-int (unchecked-add l_x @l_dx)) (unchecked-int (unchecked-add l_y @l_dy)) (JR/fget this :drawWidth) (JR/fget this :drawHeight) true)))))
        (JR/invoke l_graphics :jm_drawRGB_8 (JR/fget this :output) 0 (JR/fget this :drawWidth) l_x l_y (JR/fget this :drawWidth) (JR/fget this :drawHeight) true)
        true)))
(JR/signature 'GDButtonEffect :jm_paint_3 "Ljavax/microedition/lcdui/Graphics;II" 'jm_paint_3)



