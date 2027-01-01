;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; One running flash per behavior and object, advanced in layer time. 
(ns GDFlash)

(JR/register 'GDFlash nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :kind nil)
  (JR/fdefault this :halfPeriod 0.0)
  (JR/fdefault this :elapsed 0)
  (JR/fdefault this :duration 0)
  (JR/fdefault this :running false)
  (JR/fdefault this :original false)
  (JR/fdefault this :opacity 0.0)
  (JR/fdefault this :target 0.0)
  (JR/fdefault this :color nil)
  (JR/fdefault this :tint nil)
  (JR/fdefault this :effect nil)
    (JR/fset this :effect "")
  this)

    
(defn jinit_2 [this p_kind p_period]
  (let [ l_kind p_kind l_period p_period]
    nil (jinitfields this)
        (JR/fset this :kind l_kind)
        (JR/fset this :halfPeriod l_period))
  this)

(defn jnew_2 [p_kind p_period ]
  (let [o (JR/alloc 'GDFlash)] (jinit_2 o p_kind p_period) o))

    
(defn jm_running_0 [this]
  (let []
        (JR/fget this :running)))

    
(defn jm_period_0 [this]
  (let []
        (JR/fget this :halfPeriod)))

    
(defn jm_period_1 [this p_seconds]
  (let [ l_seconds p_seconds]
        (JR/fset this :halfPeriod (max 0.001 l_seconds))))
(JR/signature 'GDFlash :jm_period_1 "D" 'jm_period_1)

    
(defn jm_start_6 [this p_layer p_state p_seconds p_tint p_target p_effect]
  (let [ l_layer p_layer l_state p_state l_seconds p_seconds l_tint p_tint l_target p_target l_effect p_effect]
        (if (and (JR/fget this :running) (not (JR/sequals (JR/fget this :effect) l_effect)))
            (do
            (GDFlash/jm_stop_2 this l_layer l_state)))
        (if (not (JR/fget this :running))
            (do
            (JR/fset this :color (JR/fget (JR/fget l_layer :gdObject) :basicColor))
            (JR/fset this :opacity (JR/fget (JR/fget l_layer :gdObject) :opacity))
            (JR/fset this :original (if (JR/sequals (JR/fget this :kind) "FlashEffect") (java.lang.Boolean/parseBoolean (JR/invoke (JR/invoke l_state :jm_effects_1 l_layer) :jm_getOrDefault_2 l_effect "false")) (JR/invoke l_layer :jm_isVisible_0)))
            (JR/fset this :running true)
            (JR/fset this :elapsed 0)))
        (JR/fset this :tint l_tint)
        (JR/fset this :effect l_effect)
        (JR/fset this :target (max 0 (min 255 l_target)))
        (JR/fset this :duration (if (> l_seconds 0.0) (unchecked-add (JR/fget this :elapsed) (max 1 (java.lang.Math/round (double (* l_seconds 1000.0))))) 0))
        (GDFlash/jm_step_3 this l_layer l_state 0)))
(JR/signature 'GDFlash :jm_start_6 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;DLorg/allbinary/graphics/color/BasicColor;DLjava/lang/String;" 'jm_start_6)

    
(defn jm_stop_2 [this p_layer p_state]
  (let [ l_layer p_layer l_state p_state]
        (if (JR/fget this :running)
            (do
            (JR/fset this :running false)
            (GDFlash/jm_apply_4 this l_layer l_state false 0)))))
(JR/signature 'GDFlash :jm_stop_2 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;" 'jm_stop_2)

    
(defn jm_step_3 [this p_layer p_state p_delta]
  (let [ l_layer p_layer l_state p_state l_delta p_delta l_phase (volatile! nil) l_t (volatile! nil) l_ease (volatile! nil)](JR/method
        (if (not (JR/fget this :running))
            (do
            (JR/jreturn)))
        (JR/fset this :elapsed (unchecked-add (JR/fget this :elapsed) l_delta))
        (if (and (> (JR/fget this :duration) 0) (>= (JR/fget this :elapsed) (JR/fget this :duration)))
            (do
            (GDFlash/jm_stop_2 this l_layer l_state)
            (JR/jreturn)))
        (vreset! l_phase (rem (JR/ldiv (JR/fget this :elapsed) (max 1.0 (* 1000.0 (JR/fget this :halfPeriod)))) 2))
        (vreset! l_t (if (<= @l_phase 1.0) @l_phase (- 2.0 @l_phase)))
        (vreset! l_ease (if (< @l_t 0.5) (* (* (* 4.0 @l_t) @l_t) @l_t) (- 1.0 (* (* (* 4.0 (- 1.0 @l_t)) (- 1.0 @l_t)) (- 1.0 @l_t)))))
        (GDFlash/jm_apply_4 this l_layer l_state (< @l_phase 1.0) @l_ease))))
(JR/signature 'GDFlash :jm_step_3 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;J" 'jm_step_3)

    
(defn jm_apply_4 [this p_layer p_state p_on p_ease]
  (let [ l_layer p_layer l_state p_state l_on p_on l_ease p_ease]
        (let [jswitch (JR/fget this :kind)]
            (cond
            (or (JR/case-eq jswitch "Flash")) (do
                (JR/invoke l_layer :jm_setVisible_1 (not= l_on (JR/fget this :original)))
                nil)
            (or (JR/case-eq jswitch "FlashColor")) (do
                (JR/fset (JR/fget l_layer :gdObject) :basicColor (if l_on (JR/fget this :tint) (JR/fget this :color)))
                (JR/invoke l_layer :jm_setBasicColor_1 (JR/fget (JR/fget l_layer :gdObject) :basicColor))
                nil)
            (or (JR/case-eq jswitch "FlashOpacity")) (do
                (JR/fset (JR/fget l_layer :gdObject) :opacity (JR/f32 (JR/add (double (JR/c2i (JR/fget this :opacity))) (* (- (JR/fget this :target) (double (JR/c2i (JR/fget this :opacity)))) l_ease))))
                (JR/invoke l_layer :jm_updateGDObject_1 0)
                nil)
            (or (JR/case-eq jswitch "FlashEffect")) (do
                (JR/invoke (JR/invoke l_state :jm_effects_1 l_layer) :jm_put_2 (JR/fget this :effect) (JR/s (not= l_on (JR/fget this :original))))
                nil)))))
(JR/signature 'GDFlash :jm_apply_4 "Lorg/allbinary/game/layer/GDGameLayer;Lorg/allbinary/game/canvas/GDInstructionState;ZD" 'jm_apply_4)



