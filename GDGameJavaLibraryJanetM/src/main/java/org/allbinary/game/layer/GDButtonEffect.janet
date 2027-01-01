# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)
(defn- GDRichText/jm_rgb [& args] (JR/call jfile "./GDRichText" "jm_rgb" args))
(defn- GDWorldImage/jm_load [& args] (JR/call jfile "./GDWorldImage" "jm_load" args))

# State transitions for built-in sprite button effects with a single idle frame. 
# Java class GDButtonEffect
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jnew_4 nil)
(var jm_target nil)
(var jm_value nil)
(var jm_color nil)
(var jm_ease nil)
(var jm_update nil)
(var jm_rasterize nil)
(var jm_paint nil)

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDButtonEffect" :jname "org.allbinary.game.layer.GDButtonEffect" :f_mode nil :f_state nil :f_target nil :f_easing nil :f_start 0 :f_duration 0 :f_from 0.0 :f_to 0.0 :f_value 0.0 :f_color 0 :f_fromColor 0 :f_toColor 0 :f_source nil :f_output nil :f_width 0 :f_height 0 :f_drawWidth 0 :f_drawHeight 0 :f_thickness 0 :f_edge 0 :f_outlined false :f_outline nil} jproto))
    (put this :f_mode "")
    (put this :f_state "")
    (put this :f_target "")
    (put this :f_easing "")
    
    
    
    
    
    (put this :f_color 0xffffff)
    
    
    (put this :f_source (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_output (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
    
    
    
    
    (put this :f_outline (JR/tagArray "I" (array/new-filled 0 0)))
    this))
    
(set jnew_4 (fn jnew_4 [_mode _asset _thickness _outline]
    (var this (JR/constructorTable @{:jclass "GDButtonEffect" :jname "org.allbinary.game.layer.GDButtonEffect" :f_mode nil :f_state nil :f_target nil :f_easing nil :f_start 0 :f_duration 0 :f_from 0.0 :f_to 0.0 :f_value 0.0 :f_color 0 :f_fromColor 0 :f_toColor 0 :f_source nil :f_output nil :f_width 0 :f_height 0 :f_drawWidth 0 :f_drawHeight 0 :f_thickness 0 :f_edge 0 :f_outlined false :f_outline nil} jproto))
    (put this :f_mode "")
    (put this :f_state "")
    (put this :f_target "")
    (put this :f_easing "")
    
    
    
    
    
    (put this :f_color 0xffffff)
    
    
    (put this :f_source (JR/tagArray "I" (array/new-filled 0 0)))
    (put this :f_output (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
    
    
    
    
    (put this :f_outline (JR/tagArray "I" (array/new-filled 0 0)))
    (label jreturn
        (set (this :f_mode) _mode)
        (set (this :f_thickness) _thickness)
        (if (not (= _outline ""))
            (do
            (set (this :f_edge) (GDRichText/jm_rgb _outline))))
        (if (or (JR/endsWith _mode "ButtonAnimationName") (JR/endsWith _mode "ButtonAngleTween"))
            (do
            (return jreturn)))
        (var _image (GDWorldImage/jm_load _asset))
        (set (this :f_width) (JR/invoke _image :jm_getWidth))
        (set (this :f_height) (JR/invoke _image :jm_getHeight))
        (set (this :f_source) (JR/tagArray "I" (array/new-filled (JR/imul (this :f_width) (this :f_height)) 0)))
        (JR/invoke _image :jm_getRGB (this :f_source) 0 (this :f_width) 0 0 (this :f_width) (this :f_height)))
    this))
    
(set jm_target (fn jm_target [this]
        (this :f_target)))
    
(set jm_value (fn jm_value [this]
        (this :f_value)))
    
(set jm_color (fn jm_color [this]
        (this :f_color)))
    
(set jm_ease (fn jm_ease [this _t]
        (if (= "easeOutQuad" (this :f_easing))
            (do
            (break (* _t (- 2 _t)))))
        (if (= "easeInOutQuad" (this :f_easing))
            (do
            (break (if (< _t 0.5) (* (* 2 _t) _t) (- 1 (* (* 2 (- 1 _t)) (- 1 _t)))))))
        (if (= "easeOutBounce" (this :f_easing))
            (do
            (if (< _t (/ 1 2.75))
                (do
                (break (* (* 7.5625 _t) _t))))
            (var _shift (if (< _t (/ 2 2.75)) 1.5 (if (< _t (/ 2.5 2.75)) 2.25 2.625)))
            (var _bump (- _t (/ _shift 2.75)))
            (break (+ (* (* 7.5625 _bump) _bump) (if (= _shift 1.5) 0.75 (if (= _shift 2.25) 0.9375 0.984375))))))
        (break _t)))
    
(set jm_update (fn jm_update [this _layer _next _requested _now _easing _millis]
    (label jreturn
        (var _changed (not (= _next (this :f_state))))
        (if _changed
            (do
            (set (this :f_duration) (if (= (this :f_state) "") 0 _millis))
            (set (this :f_state) _next)
            (set (this :f_start) _now)
            (set (this :f_easing) _easing)
            (set (this :f_target) _requested)
            (if (JR/endsWith (this :f_mode) "ButtonAnimationName")
                (do
                (if (and (not (= _requested "")) (JR/invoke (_layer :f_gdObject) :jm_setAnimation (JR/invoke (_layer :f_gdObject) :jm_getAnimation _requested)))
                    (do
                    (JR/invoke _layer :jm_resetAnimation)))
                (return jreturn)))
            (if (JR/endsWith (this :f_mode) "ButtonColorTintTween")
                (do
                (set (this :f_fromColor) (this :f_color))
                (set (this :f_toColor) (GDRichText/jm_rgb _requested)))
                (if (not (JR/endsWith (this :f_mode) "ButtonObjectEffects"))
                (do
                (set (this :f_from) (this :f_value))
                (set (this :f_to) (Double/jm_parseDouble _requested))))))
            (if (= (this :f_duration) 0)
            (do
            (return jreturn))))
        (var _elapsed (max 0 (JR/lsub _now (this :f_start))))
        (if (JR/lge _elapsed (this :f_duration))
            (do
            (set (this :f_duration) 0)))
        (var _progress (if (= (this :f_duration) 0) 1 (JR/invoke this :jm_ease (/ (JR/l2d _elapsed) (JR/l2d (this :f_duration))))))
        (set (this :f_value) (+ (this :f_from) (* (- (this :f_to) (this :f_from)) _progress)))
        (if (JR/endsWith (this :f_mode) "ButtonAngleTween")
            (do
            (JR/invoke (_layer :f_gdObject) :jm_setAngle (JR/i16 (JR/l2i (JR/javaRound (this :f_value) false))) _layer)
            (return jreturn)))
        (if (JR/endsWith (this :f_mode) "ButtonScaleTween")
            (do
            (set ((_layer :f_gdObject) :f_scaleX) (JR/f32 (this :f_value)))
            (set ((_layer :f_gdObject) :f_scaleY) (JR/f32 (this :f_value)))))
        (if (JR/endsWith (this :f_mode) "ButtonColorTintTween")
            (do
            (set (this :f_color) 0)
            (do
                (var _shift 0)
                (while (<= (let [jv _shift] jv) 16)
                    (do
                (var _a (JR/bitAnd (JR/urshift (this :f_fromColor) _shift) 255))
                (var _b (JR/bitAnd (JR/urshift (this :f_toColor) _shift) 255))
                (set (this :f_color) (JR/bitOr (this :f_color) (JR/i32 (blshift (JR/l2i (JR/javaRound (+ _a (* (JR/i32 (- _b _a)) _progress)) false)) _shift)))))
                    (do (set _shift (JR/i32 (+ _shift 8))))))))
        (JR/invoke this :jm_rasterize _layer))))
    
(set jm_rasterize (fn jm_rasterize [this _layer]
    (label jreturn
        (if (= (length (this :f_source)) 0)
            (do
            (return jreturn)))
        (var _scale (JR/endsWith (this :f_mode) "ButtonScaleTween"))
        (set (this :f_drawWidth) (max 1 (if _scale (JR/l2i (JR/javaRound (* (this :f_width) (this :f_value)) false)) ((_layer :f_gdObject) :f_width))))
        (set (this :f_drawHeight) (max 1 (if _scale (JR/l2i (JR/javaRound (* (this :f_height) (this :f_value)) false)) ((_layer :f_gdObject) :f_height))))
        (var _count (JR/imul (this :f_drawWidth) (this :f_drawHeight)))
        (if (< (length (this :f_output)) _count)
            (do
            (set (this :f_output) (JR/tagArray "I" (array/new-filled _count 0)))))
        (var _grey (= "BlackAndWhite" (this :f_target)))
        (var _brightness (if (JR/endsWith (this :f_mode) "ButtonObjectEffectTween") (this :f_value) 1))
        (var _red (/ (* (JR/bitAnd (brshift (this :f_color) 16) 255) _brightness) 255))
        (var _green (/ (* (JR/bitAnd (brshift (this :f_color) 8) 255) _brightness) 255))
        (var _blue (/ (* (JR/bitAnd (this :f_color) 255) _brightness) 255))
        (do
            (var _y 0)
            (while (< (let [jv _y] jv) (this :f_drawHeight))
                (do
            (var _row (JR/imul (JR/idiv (JR/imul _y (this :f_height)) (this :f_drawHeight)) (this :f_width)))
            (do
                (var _x 0)
                (while (< (let [jv _x] jv) (this :f_drawWidth))
                    (do
                (var _px ((this :f_source) (JR/i32 (+ _row (JR/idiv (JR/imul _x (this :f_width)) (this :f_drawWidth))))))
                (var _r (min 255 (JR/d2i (* (JR/bitAnd (brshift _px 16) 255) _red))))
                (var _g (min 255 (JR/d2i (* (JR/bitAnd (brshift _px 8) 255) _green))))
                (var _b (min 255 (JR/d2i (* (JR/bitAnd _px 255) _blue))))
                (var _rgb (if _grey (JR/imul (JR/idiv (JR/i32 (+ (JR/i32 (+ (JR/i32 (* _r 299)) (JR/i32 (* _g 587)))) (JR/i32 (* _b 114)))) 1000) 0x010101) (JR/bitOr (JR/bitOr (JR/i32 (blshift _r 16)) (JR/i32 (blshift _g 8))) _b)))
                (set ((this :f_output) (JR/i32 (+ (JR/imul _y (this :f_drawWidth)) _x))) (JR/bitOr (JR/bitAnd _px (JR/i32 0xff000000)) _rgb)))
                    (do (set _x (JR/i32 (+ _x 1)))))))
                (do (set _y (JR/i32 (+ _y 1))))))
        (set (this :f_outlined) (= "Outline" (this :f_target)))
        (if (this :f_outlined)
            (do
            (if (not= (length (this :f_outline)) _count)
                (do
                (set (this :f_outline) (JR/tagArray "I" (array/new-filled _count 0)))))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) _count)
                    (do
                (set ((this :f_outline) _i) (JR/bitOr (JR/bitAnd ((this :f_output) _i) (JR/i32 0xff000000)) (this :f_edge))))
                    (do (set _i (JR/i32 (+ _i 1)))))))))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y]
    (label jreturn
        (if (= (length (this :f_output)) 0)
            (do
            (return jreturn false)))
        (if (this :f_outlined)
            (do
            (do
                (var _step 0)
                (while (< (let [jv _step] jv) 16)
                    (do
                (var _dx (JR/l2i (JR/javaRound (* (this :f_thickness) (math/cos (/ (* _step (Math/jstatic_PI)) 8))) false)))
                (var _dy (JR/l2i (JR/javaRound (* (this :f_thickness) (math/sin (/ (* _step (Math/jstatic_PI)) 8))) false)))
                (JR/invoke _graphics :jm_drawRGB (this :f_outline) 0 (this :f_drawWidth) (JR/i32 (+ _x _dx)) (JR/i32 (+ _y _dy)) (this :f_drawWidth) (this :f_drawHeight) true))
                    (do (set _step (JR/i32 (+ _step 1))))))))
        (JR/invoke _graphics :jm_drawRGB (this :f_output) 0 (this :f_drawWidth) _x _y (this :f_drawWidth) (this :f_drawHeight) true)
        (return jreturn true))))

(set jproto @{:java-type "GDButtonEffect" :java-interfaces [] :jm_target jm_target :jm_target_0 jm_target :jm_value jm_value :jm_value_0 jm_value :jm_color jm_color :jm_color_0 jm_color :jm_ease jm_ease :jm_ease_1 jm_ease :jm_update jm_update :types_jm_update_6 ["Any" "GDGameLayer" "String" "String" "LONG" "String" "LONG" ]  :jm_update_6 jm_update :jm_rasterize jm_rasterize :types_jm_rasterize_1 ["Any" "GDGameLayer" ]  :jm_rasterize_1 jm_rasterize :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


