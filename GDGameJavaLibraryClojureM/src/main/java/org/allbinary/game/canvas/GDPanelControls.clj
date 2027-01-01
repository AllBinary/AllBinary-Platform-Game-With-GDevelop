;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Translate panel slider limits and steps to the native 0..100 thumb position. 
(ns GDPanelControls)

(JR/register 'GDPanelControls nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :values nil)
  (JR/fdefault this :pending nil)
    (JR/fset this :values (JR/jvm-new java.util.WeakHashMap))
    (JR/fset this :pending (JR/jvm-new java.util.WeakHashMap))
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDPanelControls)] (jinit_0 o) o))

    
(defn jm_update_6 [this p_state p_sliders p_min p_max p_step p_initial]
  (let [ l_state p_state l_sliders p_sliders l_min p_min l_max p_max l_step p_step l_initial p_initial l_slider (volatile! nil) l_range (volatile! nil) l_x (volatile! nil) l_width (volatile! nil) l_i (volatile! nil)]
        (do (vreset! l_i 0)
            (JR/jfor false true (< @l_i (JR/invoke l_sliders :jm_size_0)) (do (JR/vinc l_i 1 :int false))
            (vreset! l_slider (JR/invoke l_sliders :jm_get_1 @l_i))
            (if (not (JR/invoke (JR/fget this :values) :jm_containsKey_1 @l_slider))
                (do
                (vreset! l_range (GDPanelControls_Range/jnew_3 l_min l_max l_step))
                (JR/invoke (JR/fget this :values) :jm_put_2 @l_slider @l_range)
                (JR/invoke @l_range :jm_assign_2 @l_slider (if (JR/invoke (JR/fget this :pending) :jm_containsKey_1 @l_slider) (JR/invoke (JR/fget this :pending) :jm_remove_1 @l_slider) l_initial))))
            (vreset! l_range (JR/invoke (JR/fget this :values) :jm_get_1 @l_slider))
            (if (not (JR/invoke l_state :jm_enabled_2 @l_slider "PanelSpriteSlider"))
                (do
                (if (not (JR/eq (JR/invoke @l_slider :jm_Value_0) (JR/fget @l_range :percent)))
                    (do
                    (JR/invoke @l_slider :jm_setValue_1 (JR/fget @l_range :percent))))
                (JR/jcontinue)))
            (if (JR/invoke l_state :jm_pressing_1 @l_slider)
                (do
                (vreset! l_x (JR/invoke l_state :jm_pressingX_1 @l_slider))
                (vreset! l_width (max 1 (unchecked-int (unchecked-subtract (JR/invoke @l_slider :jm_getX2_0) (JR/invoke @l_slider :jm_getXP_0)))))
                (JR/invoke @l_range :jm_assign_2 @l_slider (JR/add l_min (/ (double (* (- l_max l_min) (double (JR/c2i (unchecked-int (unchecked-subtract @l_x (JR/invoke @l_slider :jm_getXP_0))))))) (double (JR/c2i @l_width))))))
                (if (not (JR/eq (JR/invoke @l_slider :jm_Value_0) (JR/fget @l_range :percent)))
                (do
                (JR/invoke @l_range :jm_assign_2 @l_slider (JR/add l_min (/ (double (* (- l_max l_min) (double (JR/c2i (JR/invoke @l_slider :jm_Value_0))))) 100.0))))))))))
(JR/signature 'GDPanelControls :jm_update_6 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/util/BasicArrayList;DDDD" 'jm_update_6)

    
(defn jm_set_2 [this p_layer p_value]
  (let [ l_layer p_layer l_value p_value]
        (if (JR/invoke (JR/fget this :values) :jm_containsKey_1 l_layer)
            (do
            (JR/invoke (JR/invoke (JR/fget this :values) :jm_get_1 l_layer) :jm_assign_2 l_layer l_value))
            (do
            (JR/invoke (JR/fget this :pending) :jm_put_2 l_layer l_value)))))
(JR/signature 'GDPanelControls :jm_set_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_set_2)

    
(defn jm_get_1 [this p_layer]
  (let [ l_layer p_layer]
        (if (JR/invoke (JR/fget this :values) :jm_containsKey_1 l_layer) (JR/fget (JR/invoke (JR/fget this :values) :jm_get_1 l_layer) :value) (JR/invoke l_layer :jm_Value_0))))
(JR/signature 'GDPanelControls :jm_get_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_get_1)

    
(defn jm_reset_0 [this]
  (let []
        (JR/invoke (JR/fget this :values) :jm_clear_0)
        (JR/invoke (JR/fget this :pending) :jm_clear_0)))


(ns GDPanelControls_Range)

(JR/register 'GDPanelControls_Range nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :min 0.0)
  (JR/fdefault this :max 0.0)
  (JR/fdefault this :step 0.0)
  (JR/fdefault this :value 0.0)
  (JR/fdefault this :percent 0)
  this)

        
(defn jinit_3 [this p_min p_max p_step]
  (let [ l_min p_min l_max p_max l_step p_step]
    nil (jinitfields this)
            (JR/fset this :min l_min)
            (JR/fset this :max l_max)
            (JR/fset this :step l_step))
  this)

(defn jnew_3 [p_min p_max p_step ]
  (let [o (JR/alloc 'GDPanelControls_Range)] (jinit_3 o p_min p_max p_step) o))

        
(defn jm_assign_2 [this p_layer p_input]
  (let [ l_layer p_layer l_input p_input l_normalized (volatile! nil)]
            (vreset! l_normalized (if (> (JR/fget this :step) 0.0) (JR/add (JR/fget this :min) (* (java.lang.Math/round (double (/ (double (- l_input (JR/fget this :min))) (JR/fget this :step)))) (JR/fget this :step))) l_input))
            (JR/fset this :value (max (JR/fget this :min) (min (JR/fget this :max) @l_normalized)))
            (JR/fset this :percent (if (> (JR/fget this :max) (JR/fget this :min)) (JR/i32 (java.lang.Math/round (double (/ (double (* (- (JR/fget this :value) (JR/fget this :min)) 100.0)) (- (JR/fget this :max) (JR/fget this :min)))))) 0))
            (JR/invoke l_layer :jm_setValue_1 (JR/fget this :percent))))
(JR/signature 'GDPanelControls_Range :jm_assign_2 "Lorg/allbinary/game/layer/GDGameLayer;D" 'jm_assign_2)



