;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Native implementation of the supplied Absorbus event functions. 
(ns GDAbsorbus)

(JR/register 'GDAbsorbus nil '[])

(def jsv_REFERENCE_DIAMETER (atom 0.0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_REFERENCE_DIAMETER [] (JR/ensure-init jclinit-state jclinit) @jsv_REFERENCE_DIAMETER)
(defn jstatic_set_REFERENCE_DIAMETER [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_REFERENCE_DIAMETER v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_REFERENCE_DIAMETER 124.0)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDAbsorbus)] (jinit_0 o) o))

    
(defn jm_selected_4 [p_candidates p_picked p_slot p_newest]
  (let [this nil l_candidates p_candidates l_picked p_picked l_slot p_slot l_newest p_newest l_ (volatile! nil) l_candidate (volatile! nil)](JR/method
        (if (and (and (>= l_slot 0) (< l_slot (JR/alen l_picked))) (JR/invoke l_candidates :jm_contains_1 (JR/aget* l_picked l_slot)))
            (do
            (JR/jreturn (JR/aget* l_picked l_slot))))
        (let [jfe_N88504 l_picked jfi_N88504 (volatile! 0)]
            (JR/jfor false false (< @jfi_N88504 (JR/alen jfe_N88504)) (vswap! jfi_N88504 inc) (vreset! l_candidate (JR/aget* jfe_N88504 @jfi_N88504))
            (if (and (some? @l_candidate) (JR/invoke l_candidates :jm_contains_1 @l_candidate))
                (do
                (JR/jreturn @l_candidate)))))
        (JR/invoke l_candidates :jm_get_1 (if l_newest (unchecked-int (unchecked-subtract (JR/invoke l_candidates :jm_size_0) 1)) 0)))))

    
(defn jm_execute_5 [p_data p_action p_picked p_sourceSlot p_targetSlot]
  (let [this nil l_data p_data l_action p_action l_picked p_picked l_sourceSlot p_sourceSlot l_targetSlot p_targetSlot l_place (volatile! nil) l_remove (volatile! nil) l_sources (volatile! nil) l_targets (volatile! nil) l_first (volatile! nil) l_attached (volatile! nil) l_ (volatile! nil) l_image (volatile! nil) l_second (volatile! nil) l_scale (volatile! nil) l_physics (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil) l_vx (volatile! nil) l_vy (volatile! nil) l_otherX (volatile! nil) l_otherY (volatile! nil) l_diameter (volatile! nil) l_other (volatile! nil) l_reduced (volatile! nil) l_original (volatile! nil) l_transferred (volatile! nil) l_total (volatile! nil)](JR/method
        (vreset! l_place (JR/sequals l_action "Absorbus::PlaceImage"))
        (vreset! l_remove (JR/sequals l_action "Absorbus::RemoveWithImage"))
        (vreset! l_sources (JR/jvm-new java.util.ArrayList))
        (vreset! l_targets (JR/jvm-new java.util.ArrayList))
        (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 1) @l_sources)
        (JR/invoke l_data :jm_collect_2 (JR/invoke l_data :jm_p_1 (if (or @l_place @l_remove) 2 3)) @l_targets)
        (if (or (JR/invoke @l_sources :jm_isEmpty_0) (JR/invoke @l_targets :jm_isEmpty_0))
            (do
            (JR/jreturn false)))
        (vreset! l_first (GDAbsorbus/jm_selected_4 @l_sources l_picked l_sourceSlot @l_place))
        (if (JR/invoke @l_first :jm_isDestroyed_0)
            (do
            (JR/jreturn false)))
        (if @l_remove
            (do
            (vreset! l_attached false)
            (let [jfe_N89409 (JR/invoke @l_targets :jm_iterator_0)]
                (JR/jwhile false false (JR/invoke jfe_N89409 :jm_hasNext_0) (vreset! l_image (JR/invoke jfe_N89409 :jm_next_0))
                (if (and (not (JR/invoke @l_image :jm_isDestroyed_0)) (JR/invoke (JR/fget l_data :state) :jm_attached_2 @l_image @l_first))
                    (do
                    (JR/invoke @l_image :jm_setDestroyed_1 true)
                    (vreset! l_attached true)))))
            (if @l_attached
                (do
                (JR/invoke @l_first :jm_setDestroyed_1 true)))
            (JR/jreturn @l_attached)))
        (vreset! l_second (GDAbsorbus/jm_selected_4 @l_targets l_picked l_targetSlot @l_place))
        (if (or (JR/eq @l_second @l_first) (JR/invoke @l_second :jm_isDestroyed_0))
            (do
            (JR/jreturn false)))
        (if @l_place
            (do
            (vreset! l_scale (/ (double (JR/fget (JR/fget @l_first :gdObject) :width)) (GDAbsorbus/jstatic_REFERENCE_DIAMETER)))
            (JR/fset (JR/fget @l_second :gdObject) :scaleX @l_scale)
            (JR/fset (JR/fget @l_second :gdObject) :scaleY @l_scale)
            (JR/invoke @l_second :jm_setScalable_0)
            (GDAbsorbus/jm_center_3 @l_second (JR/invoke (JR/fget @l_first :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget @l_first :gdObject) :jm_CenterY_0))
            (JR/jreturn true)))
        (vreset! l_physics (JR/invoke (JR/fget l_data :state) :jm_physics_0))
        (if (not (JR/invoke @l_physics :jm_ready_0))
            (do
            (JR/jreturn false)))
        (vreset! l_dx (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_second :gdObject) :jm_CenterX_0) (JR/invoke (JR/fget @l_first :gdObject) :jm_CenterX_0))))))
        (vreset! l_dy (double (JR/c2i (unchecked-int (unchecked-subtract (JR/invoke (JR/fget @l_second :gdObject) :jm_CenterY_0) (JR/invoke (JR/fget @l_first :gdObject) :jm_CenterY_0))))))
        (vreset! l_vx (JR/invoke @l_physics :jm_velocity_2 @l_first true))
        (vreset! l_vy (JR/invoke @l_physics :jm_velocity_2 @l_first false))
        (vreset! l_otherX (JR/invoke @l_physics :jm_velocity_2 @l_second true))
        (vreset! l_otherY (JR/invoke @l_physics :jm_velocity_2 @l_second false))
        (if (JR/sequals l_action "Absorbus::AreGoingNearer")
            (do
            (JR/jreturn (> (JR/add (* @l_dx (- @l_vx @l_otherX)) (* @l_dy (- @l_vy @l_otherY))) 0.0))))
        (vreset! l_diameter (JR/fget (JR/fget @l_first :gdObject) :width))
        (vreset! l_other (JR/fget (JR/fget @l_second :gdObject) :width))
        (vreset! l_reduced (max 0 (- (* 2.0 (java.lang.Math/hypot (double @l_dx) (double @l_dy))) @l_diameter)))
        (if (or (>= @l_reduced @l_other) (<= @l_diameter 0.0))
            (do
            (JR/jreturn false)))
        (vreset! l_original (* @l_diameter @l_diameter))
        (vreset! l_transferred (- (* @l_other @l_other) (* @l_reduced @l_reduced)))
        (vreset! l_total (JR/add @l_original @l_transferred))
        (GDAbsorbus/jm_resize_3 @l_physics @l_first (JR/i32 (java.lang.Math/round (double (java.lang.Math/sqrt (double @l_total))))))
        (GDAbsorbus/jm_resize_3 @l_physics @l_second (JR/i32 (java.lang.Math/round (double @l_reduced))))
        (JR/invoke @l_physics :jm_velocity_3 @l_first (/ (double (JR/add (* @l_vx @l_original) (* @l_otherX @l_transferred))) @l_total) (/ (double (JR/add (* @l_vy @l_original) (* @l_otherY @l_transferred))) @l_total))
        true)))

    
(defn jm_center_3 [p_layer p_x p_y]
  (let [this nil l_layer p_layer l_x p_x l_y p_y]
        (JR/invoke l_layer :jm_setPosition_3 (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getXP_0) l_x)) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterX_0))) (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/invoke l_layer :jm_getYP_0) l_y)) (JR/invoke (JR/fget l_layer :gdObject) :jm_CenterY_0))) (JR/invoke l_layer :jm_getZP_0))
        (JR/invoke l_layer :jm_updateGDObject_1 0)))

    
(defn jm_resize_3 [p_physics p_layer p_size]
  (let [this nil l_physics p_physics l_layer p_layer l_size p_size l_anyType (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)]
        (vreset! l_anyType (JR/fget l_layer :gdObject))
        (vreset! l_x (JR/invoke @l_anyType :jm_CenterX_0))
        (vreset! l_y (JR/invoke @l_anyType :jm_CenterY_0))
        (JR/fset @l_anyType :scaleX (* (JR/fget @l_anyType :scaleX) (/ (double (JR/f32 l_size)) (max 1 (JR/fget @l_anyType :width)))))
        (JR/fset @l_anyType :scaleY (* (JR/fget @l_anyType :scaleY) (/ (double (JR/f32 l_size)) (max 1 (JR/fget @l_anyType :height)))))
        (JR/invoke @l_anyType :jm_updateSize_2 l_size l_size)
        (JR/invoke l_layer :jm_updateSize_0)
        (JR/invoke l_layer :jm_setScalable_0)
        (GDAbsorbus/jm_center_3 l_layer @l_x @l_y)
        (JR/invoke l_physics :jm_resizeCircle_2 l_layer l_size)))



