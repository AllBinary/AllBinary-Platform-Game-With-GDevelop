# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Boolean :as Boolean)
(import ../../../../java/lang/Math :as Math)

# One running flash per behavior and object, advanced in layer time. 
# Java class GDFlash
(var jproto nil)
(var jnew_2 nil)
(var jm_running nil)
(var jm_period_0 nil)
(var jm_period_1 nil)
(var jm_start nil)
(var jm_stop nil)
(var jm_step nil)
(var jm_apply nil)

    
(set jnew_2 (fn jnew_2 [_kind _period]
    (var this (JR/constructorTable @{:jclass "GDFlash" :jname "org.allbinary.game.canvas.GDFlash" :f_kind nil :f_halfPeriod 0.0 :f_elapsed 0 :f_duration 0 :f_running false :f_original false :f_opacity 0.0 :f_target 0.0 :f_color nil :f_tint nil :f_effect nil} jproto))
    
    
    
    
    
    
    
    
    
    
    (put this :f_effect "")
        (set (this :f_kind) _kind)
        (set (this :f_halfPeriod) _period)
    this))
    
(set jm_running (fn jm_running [this]
        (this :f_running)))
    
(set jm_period_0 (fn jm_period_0 [this]
        (this :f_halfPeriod)))
    
(set jm_period_1 (fn jm_period_1 [this _seconds]
        (set (this :f_halfPeriod) (max 0.001 _seconds))))
    
(set jm_start (fn jm_start [this _layer _state _seconds _tint _target _effect]
        (if (and (this :f_running) (not (= (this :f_effect) _effect)))
            (do
            (JR/invoke this :jm_stop _layer _state)))
        (if (not (this :f_running))
            (do
            (set (this :f_color) ((_layer :f_gdObject) :f_basicColor))
            (set (this :f_opacity) ((_layer :f_gdObject) :f_opacity))
            (set (this :f_original) (if (= (this :f_kind) "FlashEffect") (Boolean/jm_parseBoolean (JR/invoke (JR/invoke _state :jm_effects _layer) :jm_getOrDefault _effect "false")) (JR/invoke _layer :jm_isVisible)))
            (set (this :f_running) true)
            (set (this :f_elapsed) 0)))
        (set (this :f_tint) _tint)
        (set (this :f_effect) _effect)
        (set (this :f_target) (max 0 (min 255 _target)))
        (set (this :f_duration) (if (> _seconds 0) (JR/ladd (this :f_elapsed) (max 1 (JR/javaRound (* _seconds 1000) false))) 0))
        (JR/invoke this :jm_step _layer _state 0)))
    
(set jm_stop (fn jm_stop [this _layer _state]
        (if (this :f_running)
            (do
            (set (this :f_running) false)
            (JR/invoke this :jm_apply _layer _state false 0)))))
    
(set jm_step (fn jm_step [this _layer _state _delta]
        (if (not (this :f_running))
            (do
            (break)))
        (set (this :f_elapsed) (JR/ladd (this :f_elapsed) _delta))
        (if (and (JR/lgt (this :f_duration) 0) (JR/lge (this :f_elapsed) (this :f_duration)))
            (do
            (JR/invoke this :jm_stop _layer _state)
            (break)))
        (var _phase (% (/ (JR/l2d (this :f_elapsed)) (max 1.0 (* 1000 (this :f_halfPeriod)))) 2))
        (var _t (if (<= _phase 1) _phase (- 2 _phase)))
        (var _ease (if (< _t 0.5) (* (* (* 4 _t) _t) _t) (- 1 (* (* (* 4 (- 1 _t)) (- 1 _t)) (- 1 _t)))))
        (JR/invoke this :jm_apply _layer _state (< _phase 1) _ease)))
    
(set jm_apply (fn jm_apply [this _layer _state _on _ease]
        (do (def jswitch (this :f_kind))
            (cond
                (or (= jswitch "Flash")) (do
                (JR/invoke _layer :jm_setVisible (not= _on (this :f_original)))
                nil)
                (or (= jswitch "FlashColor")) (do
                (set ((_layer :f_gdObject) :f_basicColor) (if _on (this :f_tint) (this :f_color)))
                (JR/invoke _layer :jm_setBasicColor ((_layer :f_gdObject) :f_basicColor))
                nil)
                (or (= jswitch "FlashOpacity")) (do
                (set ((_layer :f_gdObject) :f_opacity) (JR/f32 (+ (this :f_opacity) (* (- (this :f_target) (this :f_opacity)) _ease))))
                (JR/invoke _layer :jm_updateGDObject 0)
                nil)
                (or (= jswitch "FlashEffect")) (do
                (JR/invoke (JR/invoke _state :jm_effects _layer) :jm_put (this :f_effect) (JR/str (not= _on (this :f_original))))
                nil)))))

(set jproto @{:java-type "GDFlash" :java-interfaces [] :jm_running jm_running :jm_running_0 jm_running :jm_period_0 jm_period_0 :jm_period_1 jm_period_1 :jm_start jm_start :types_jm_start_6 ["Any" "GDGameLayer" "GDInstructionState" "DOUBLE" "BasicColor" "DOUBLE" "String" ]  :jm_start_6 jm_start :jm_stop jm_stop :types_jm_stop_2 ["Any" "GDGameLayer" "GDInstructionState" ]  :jm_stop_2 jm_stop :jm_step jm_step :types_jm_step_3 ["Any" "GDGameLayer" "GDInstructionState" "LONG" ]  :jm_step_3 jm_step :jm_apply jm_apply :types_jm_apply_4 ["Any" "GDGameLayer" "GDInstructionState" "BOOLEAN" "DOUBLE" ]  :jm_apply_4 jm_apply})


