# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)

# Translate panel slider limits and steps to the native 0..100 thumb position. 
# Java class GDPanelControls
(var jproto nil)
(var jnew_0 nil)
(var jm_update nil)
(var jm_set nil)
(var jm_get nil)
(var jm_reset nil)
(JR/aliasClass (curenv) "GDPanelControls/")
(var Range/jproto nil)
(var Range/jnew_3 nil)
(var Range/jm_assign nil)

# Java member class Range
(def- jenv_Range (make-env (curenv)))
(each jform '[
# Java class Range
(var jproto nil)
(var jnew_3 nil)
(var jm_assign nil)

        
(set jnew_3 (fn jnew_3 [_min _max _step]
    (var this (JR/constructorTable @{:jclass "Range" :jname "org.allbinary.game.canvas.Range" :f_min 0.0 :f_max 0.0 :f_step 0.0 :f_value 0.0 :f_percent 0} jproto))
        
        
        
        
        
            (set (this :f_min) _min)
            (set (this :f_max) _max)
            (set (this :f_step) _step)
    this))
        
(set jm_assign (fn jm_assign [this _layer _input]
            (var _normalized (if (> (this :f_step) 0) (+ (this :f_min) (* (JR/l2d (JR/javaRound (/ (- _input (this :f_min)) (this :f_step)) false)) (this :f_step))) _input))
            (set (this :f_value) (max (this :f_min) (min (this :f_max) _normalized)))
            (set (this :f_percent) (if (> (this :f_max) (this :f_min)) (JR/l2i (JR/javaRound (/ (* (- (this :f_value) (this :f_min)) 100) (- (this :f_max) (this :f_min))) false)) 0))
            (JR/invoke _layer :jm_setValue (this :f_percent))))

(set jproto @{:java-type "Range" :java-interfaces [] :jm_assign jm_assign :types_jm_assign_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_assign_2 jm_assign})

] (eval jform jenv_Range))
(JR/mergeClass (curenv) jenv_Range "Range/")

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPanelControls" :jname "org.allbinary.game.canvas.GDPanelControls" :f_values nil :f_pending nil} jproto))
    (put this :f_values (WeakHashMap/jnew_0))
    (put this :f_pending (WeakHashMap/jnew_0))
    this))

    
(set jm_update (fn jm_update [this _state _sliders _min _max _step _initial]
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _sliders :jm_size))
                (while true
            (var _slider (JR/invoke _sliders :jm_get _i))
            (if (not (JR/invoke (this :f_values) :jm_containsKey _slider))
                (do
                (var _range (Range/jnew_3 _min _max _step))
                (JR/invoke (this :f_values) :jm_put _slider _range)
                (JR/invoke _range :jm_assign _slider (if (JR/invoke (this :f_pending) :jm_containsKey _slider) (JR/invoke (this :f_pending) :jm_remove _slider) _initial))))
            (var _range (JR/invoke (this :f_values) :jm_get _slider))
            (if (not (JR/invoke _state :jm_enabled _slider "PanelSpriteSlider"))
                (do
                (if (not= (JR/invoke _slider :jm_Value) (_range :f_percent))
                    (do
                    (JR/invoke _slider :jm_setValue (_range :f_percent))))
                (break)))
            (if (JR/invoke _state :jm_pressing _slider)
                (do
                (var _x (JR/invoke _state :jm_pressingX _slider))
                (var _width (max 1 (JR/i32 (- (JR/invoke _slider :jm_getX2) (JR/invoke _slider :jm_getXP)))))
                (JR/invoke _range :jm_assign _slider (+ _min (/ (* (- _max _min) (JR/i32 (- _x (JR/invoke _slider :jm_getXP)))) _width))))
                (if (not= (JR/invoke _slider :jm_Value) (_range :f_percent))
                (do
                (JR/invoke _range :jm_assign _slider (+ _min (/ (* (- _max _min) (JR/invoke _slider :jm_Value)) 100.0)))))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_set (fn jm_set [this _layer _value]
        (if (JR/invoke (this :f_values) :jm_containsKey _layer)
            (do
            (JR/invoke (JR/invoke (this :f_values) :jm_get _layer) :jm_assign _layer _value))
            (do
            (JR/invoke (this :f_pending) :jm_put _layer _value)))))
    
(set jm_get (fn jm_get [this _layer]
        (if (JR/invoke (this :f_values) :jm_containsKey _layer) ((JR/invoke (this :f_values) :jm_get _layer) :f_value) (JR/invoke _layer :jm_Value))))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_values) :jm_clear)
        (JR/invoke (this :f_pending) :jm_clear)))

(set jproto @{:java-type "GDPanelControls" :java-interfaces [] :jm_update jm_update :types_jm_update_6 ["Any" "GDInstructionState" "BasicArrayList" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" ]  :jm_update_6 jm_update :jm_set jm_set :types_jm_set_2 ["Any" "GDGameLayer" "DOUBLE" ]  :jm_set_2 jm_set :jm_get jm_get :types_jm_get_1 ["Any" "GDGameLayer" ]  :jm_get_1 jm_get :jm_reset jm_reset :jm_reset_0 jm_reset})


