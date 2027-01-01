# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/HashMap :as HashMap)
(defn- GDWorldImage/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/game/layer/GDWorldImage" "jnew_1" args))
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Math :as Math)
(defn- GDInstructionOperands/jm_channel [& args] (JR/call jfile "./GDInstructionOperands" "jm_channel" args))

# Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
# Java class GDRecolorizer
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jnew_0 nil)
(var jnew_3 nil)
(var jm_apply nil)
(var jm_frame nil)
(JR/aliasClass (curenv) "GDRecolorizer/")
(var Hsl/jproto nil)
(var Hsl/jnew_1 nil)
(var Hsl/jm_set nil)
(var Rule/jproto nil)
(var Rule/jnew_5 nil)
(var Rule/jm_clamp nil)
(var Rule/jm_wrap nil)
(var Rule/jm_matches nil)
(var Rule/jm_rgb nil)

# Java member class Hsl
(def- jenv_Hsl (make-env (curenv)))
(each jform '[
# Java class Hsl
(var jproto nil)
(var jnew_1 nil)
(var jm_set nil)

        
(set jnew_1 (fn jnew_1 [_color]
    (var this (JR/constructorTable @{:jclass "Hsl" :jname "org.allbinary.game.canvas.Hsl" :f_hue 0.0 :f_saturation 0.0 :f_lightness 0.0} jproto))
        
        
        
            (JR/invoke this :jm_set _color)
    this))
        
(set jm_set (fn jm_set [this _color]
            (var _r (/ (JR/bitAnd (brshift _color 16) 255) 255.0))
            (var _g (/ (JR/bitAnd (brshift _color 8) 255) 255.0))
            (var _b (/ (JR/bitAnd _color 255) 255.0))
            (var _high (max _r (max _g _b)))
            (var _low (min _r (min _g _b)))
            (var _range (- _high _low))
            (set (this :f_lightness) (/ (+ _high _low) 2))
            (if (= _range 0)
                (do
                (set (this :f_hue) 0)
                (set (this :f_saturation) 0))
                (do
                (set (this :f_saturation) (/ _range (if (> (this :f_lightness) 0.5) (- (- 2 _high) _low) (+ _high _low))))
                (if (= _high _r)
                    (do
                    (set (this :f_hue) (+ (/ (- _g _b) _range) (if (< _g _b) 6 0))))
                    (if (= _high _g)
                    (do
                    (set (this :f_hue) (+ (/ (- _b _r) _range) 2)))
                    (do
                    (set (this :f_hue) (+ (/ (- _r _g) _range) 4)))))
                (set (this :f_hue) (/ (this :f_hue) 6))))))

(set jproto @{:java-type "Hsl" :java-interfaces [] :jm_set jm_set :jm_set_1 jm_set})

] (eval jform jenv_Hsl))
(JR/mergeClass (curenv) jenv_Hsl "Hsl/")

# Java member class Rule
(def- jenv_Rule (make-env (curenv)))
(each jform '[
# Java class Rule
(var jproto nil)
(var jnew_5 nil)
(var jm_clamp nil)
(var jm_wrap nil)
(var jm_matches nil)
(var jm_rgb nil)

        
(set jnew_5 (fn jnew_5 [_from _to _hue _saturation _lightness]
    (var this (JR/constructorTable @{:jclass "Rule" :jname "org.allbinary.game.canvas.Rule" :f_from nil :f_to nil :f_hueScope 0.0 :f_saturationScope 0.0 :f_lightnessScope 0.0} jproto))
        
        
        
        
        
            (set (this :f_from) (Hsl/jnew_1 _from))
            (set (this :f_to) (Hsl/jnew_1 _to))
            (set (this :f_hueScope) (max 0 (/ _hue 360)))
            (set (this :f_saturationScope) (max 0 (/ _saturation 100)))
            (set (this :f_lightnessScope) (max 0 (/ _lightness 100)))
    this))
        
(set jm_clamp (fn jm_clamp [_value]
            (max 0 (min 1 _value))))
        
(set jm_wrap (fn jm_wrap [_value]
            (- _value (math/floor _value))))
        
(set jm_matches (fn jm_matches [this _pixel]
            (var _difference (- (jm_wrap (+ (- (_pixel :f_hue) ((this :f_from) :f_hue)) 0.5)) 0.5))
            (and (and (or (>= (this :f_hueScope) 0.5) (<= (math/abs _difference) (this :f_hueScope))) (<= (math/abs (- (_pixel :f_saturation) ((this :f_from) :f_saturation))) (this :f_saturationScope))) (<= (math/abs (- (_pixel :f_lightness) ((this :f_from) :f_lightness))) (this :f_lightnessScope)))))
        
(set jm_rgb (fn jm_rgb [this _pixel]
            (var _hue (JR/i32 (* 360 (if (= (_pixel :f_saturation) 0) ((this :f_to) :f_hue) (jm_wrap (+ (- (_pixel :f_hue) ((this :f_from) :f_hue)) ((this :f_to) :f_hue)))))))
            (var _saturation (if (> (_pixel :f_lightness) 0.999) ((this :f_to) :f_saturation) (jm_clamp (- (+ (_pixel :f_saturation) ((this :f_to) :f_saturation)) ((this :f_from) :f_saturation)))))
            (var _lightness (jm_clamp (- (+ (_pixel :f_lightness) ((this :f_to) :f_lightness)) ((this :f_from) :f_lightness))))
            (JR/bitOr (JR/bitOr (JR/i32 (blshift (GDInstructionOperands/jm_channel _hue _saturation _lightness 0) 16)) (JR/i32 (blshift (GDInstructionOperands/jm_channel _hue _saturation _lightness 8) 8))) (GDInstructionOperands/jm_channel _hue _saturation _lightness 4))))

(set jproto @{:java-type "Rule" :java-interfaces [] :jm_matches jm_matches :types_jm_matches_1 ["Any" "Hsl" ]  :jm_matches_1 jm_matches :jm_rgb jm_rgb :types_jm_rgb_1 ["Any" "Hsl" ]  :jm_rgb_1 jm_rgb})

] (eval jform jenv_Rule))
(JR/mergeClass (curenv) jenv_Rule "Rule/")

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_0)))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRecolorizer" :jname "org.allbinary.game.canvas.GDRecolorizer" :f_rules nil :f_sources nil :f_rendered nil} jproto))
    
    
    (put this :f_rendered (HashMap/jnew_0))
        (set (this :f_rules) (array/new-filled 0 nil))
        (set (this :f_sources) (seq [jindex1 :range [0 0]] (array/new-filled 0 nil)))
    this))
    
(set jnew_3 (fn jnew_3 [_previous _sources _rule]
    (var this (JR/constructorTable @{:jclass "GDRecolorizer" :jname "org.allbinary.game.canvas.GDRecolorizer" :f_rules nil :f_sources nil :f_rendered nil} jproto))
    
    
    (put this :f_rendered (HashMap/jnew_0))
        (set (this :f_sources) _sources)
        (set (this :f_rules) (array/new-filled (JR/i32 (+ (length (_previous :f_rules)) 1)) nil))
        (JR/arraycopy (_previous :f_rules) 0 (this :f_rules) 0 (length (_previous :f_rules)))
        (set ((this :f_rules) (length (_previous :f_rules))) _rule)
    this))
    
(set jm_apply (fn jm_apply [_pixels _rules]
        (var _pixel (Hsl/jnew_1 0))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length _pixels))
                (while true
            (var _color (_pixels _i))
            (if (= (JR/urshift _color 24) 0)
                (do
                (break)))
            (JR/invoke _pixel :jm_set _color)
            (do
                (var _j (JR/i32 (- (length _rules) 1)))
                (var jbreak false)
                (while (and (not jbreak) (>= (let [jv _j] jv) 0))
                    (while true
                (if (JR/invoke (_rules _j) :jm_matches _pixel)
                    (do
                    (set (_pixels _i) (JR/bitOr (JR/bitAnd _color (JR/i32 0xff000000)) (JR/invoke (_rules _j) :jm_rgb _pixel)))
                    (do (set jbreak true) (break)))) (break))
                    (unless jbreak (set _j (JR/i32 (- _j 1)))))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_frame (fn jm_frame [this _animation _frame]
        (var _frames ((this :f_sources) (max 0 (min _animation (JR/i32 (- (length (this :f_sources)) 1))))))
        (var _source (_frames (JR/math_floorMod _frame (length _frames))))
        (if (not (JR/invoke (this :f_rendered) :jm_containsKey _source))
            (do
            (var _image (JR/invoke _source :jm_getSource))
            (var _width (JR/invoke _image :jm_getWidth))
            (var _height (JR/invoke _image :jm_getHeight))
            (var _pixels (JR/tagArray "I" (array/new-filled (JR/imul _width _height) 0)))
            (JR/invoke _image :jm_getRGB _pixels 0 _width 0 0 _width _height)
            (jm_apply _pixels (this :f_rules))
            (var _mapped (GDWorldImage/jnew_1 _image))
            (JR/invoke _mapped :jm_setFrame _pixels)
            (JR/invoke (this :f_rendered) :jm_put _source _mapped)))
        (JR/invoke (this :f_rendered) :jm_get _source)))

(set jproto @{:java-type "GDRecolorizer" :java-interfaces [] :jm_frame jm_frame :jm_frame_2 jm_frame})


