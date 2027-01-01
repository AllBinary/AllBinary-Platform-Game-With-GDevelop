;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

;; Per-emitter history in update frames, independent of render frequency. 
(ns GDShadowClones)

(JR/register 'GDShadowClones nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :owner nil)
  (JR/fdefault this :clones nil)
  (JR/fdefault this :history nil)
  (JR/fdefault this :head 0)
    (JR/fset this :clones (JR/jvm-new java.util.ArrayList))
    (JR/fset this :history (JR/jvm-new java.util.ArrayList))
  this)

    
(defn jinit_1 [this p_owner]
  (let [ l_owner p_owner]
    nil (jinitfields this)
        (JR/fset this :owner l_owner))
  this)

(defn jnew_1 [p_owner ]
  (let [o (JR/alloc 'GDShadowClones)] (jinit_1 o p_owner) o))

    
(defn jm_trim_1 [this p_count]
  (let [ l_count p_count l_clone (volatile! nil)]
        (JR/jwhile false false (> (JR/invoke (JR/fget this :clones) :jm_size_0) l_count)
            (vreset! l_clone (JR/remove-at (JR/fget this :clones) (int (unchecked-int (unchecked-subtract (JR/invoke (JR/fget this :clones) :jm_size_0) 1)))))
            (JR/invoke (JR/fget (JR/fget this :owner) :linkedGDGameLayerList) :jm_remove_1 @l_clone)
            (JR/invoke (JR/fget @l_clone :linkedGDGameLayerList) :jm_remove_1 (JR/fget this :owner))
            (if (not (JR/invoke @l_clone :jm_isDestroyed_0))
                (do
                (JR/invoke @l_clone :jm_setDestroyed_1 true))))))
(JR/signature 'GDShadowClones :jm_trim_1 "I" 'jm_trim_1)

    
(defn jm_expired_0 [this]
  (let [](JR/method
        (if (not (JR/invoke (JR/fget this :owner) :jm_isDestroyed_0))
            (do
            (JR/jreturn false)))
        (GDShadowClones/jm_trim_1 this 0)
        true)))

    
(defn jm_scale_5 [p_value p_end p_ratio p_copyScale p_copyFlip]
  (let [this nil l_value p_value l_end p_end l_ratio p_ratio l_copyScale p_copyScale l_copyFlip p_copyFlip l_magnitude (volatile! nil)]
        (vreset! l_magnitude (if (not (== l_end 1.0)) (JR/add (* (abs l_value) (- 1.0 l_ratio)) (* l_end l_ratio)) (if l_copyScale (abs l_value) 1)))
        (JR/f32 (if (and l_copyFlip (< l_value 0.0)) (- @l_magnitude) @l_magnitude))))

    
(defn jm_animate_14 [this p_state p_factory p_count p_gap p_start p_end p_targetScale p_scaleX p_scaleY p_angle p_animation p_frame p_horizontal p_vertical]
  (let [ l_state p_state l_factory p_factory l_count p_count l_gap p_gap l_start p_start l_end p_end l_targetScale p_targetScale l_scaleX p_scaleX l_scaleY p_scaleY l_angle p_angle l_animation p_animation l_frame p_frame l_horizontal p_horizontal l_vertical p_vertical l_source (volatile! nil) l_size (volatile! nil) l_initial (volatile! nil) l_i (volatile! nil) l_lastOpacity (volatile! nil) l_lastScale (volatile! nil) l_pose (volatile! nil) l_next (volatile! nil) l_clone (volatile! nil) l_anyType (volatile! nil) l_ratio (volatile! nil)]
        (if (or (or (< l_count 0) (< l_gap 0)) (>= (unchecked-multiply l_count (max l_gap 1)) java.lang.Integer/MAX_VALUE))
            (do
            (JR/jthrow (JR/jvm-new java.lang.IllegalArgumentException "Invalid shadow history size"))))
        (vreset! l_source (JR/fget (JR/fget this :owner) :gdObject))
        (vreset! l_size (unchecked-int (unchecked-add (unchecked-int (unchecked-multiply l_count l_gap)) 1)))
        (if (not (== (JR/invoke (JR/fget this :history) :jm_size_0) @l_size))
            (do
            (JR/invoke (JR/fget this :history) :jm_clear_0)
            (JR/fset this :head 0)
            (do (vreset! l_i 0)
                (JR/jfor false false (< @l_i @l_size) (do (JR/vinc l_i 1 :int false))
                (vreset! l_initial (GDShadowClones_Pose/jnew_0))
                (JR/invoke @l_initial :jm_read_1 (JR/fget this :owner))
                (JR/invoke (JR/fget this :history) :jm_add_1 @l_initial)))))
        (JR/invoke (JR/invoke (JR/fget this :history) :jm_get_1 (JR/fget this :head)) :jm_read_1 (JR/fget this :owner))
        (GDShadowClones/jm_trim_1 this l_count)
        (vreset! l_lastOpacity (max l_end (/ (double (- l_start l_end)) (double (JR/c2i (unchecked-int (unchecked-add l_count 1)))))))
        (vreset! l_lastScale (max l_targetScale (/ (double 1.0) (double (JR/c2i (unchecked-int (unchecked-add l_count 1)))))))
        (do (vreset! l_i 0)
            (JR/jfor false false (< @l_i l_count) (do (JR/vinc l_i 1 :int false))
            (vreset! l_pose (JR/invoke (JR/fget this :history) :jm_get_1 (rem (unchecked-int (unchecked-subtract (unchecked-int (unchecked-add (JR/fget this :head) @l_size)) (unchecked-int (unchecked-multiply (unchecked-int (unchecked-add @l_i 1)) l_gap)))) @l_size)))
            (if (or (== (JR/invoke (JR/fget this :clones) :jm_size_0) @l_i) (JR/invoke (JR/invoke (JR/fget this :clones) :jm_get_1 @l_i) :jm_isDestroyed_0))
                (do
                (vreset! l_next (JR/invoke l_factory :jm_create_4 l_state (JR/fget @l_pose :x) (JR/fget @l_pose :y) (JR/fget @l_source :gdLayerName)))
                (if (== (JR/invoke (JR/fget this :clones) :jm_size_0) @l_i)
                    (do
                    (JR/invoke (JR/fget this :clones) :jm_add_1 @l_next))
                    (do
                    (JR/invoke (JR/fget (JR/fget this :owner) :linkedGDGameLayerList) :jm_remove_1 (JR/invoke (JR/fget this :clones) :jm_set_2 @l_i @l_next))))
                (JR/invoke (JR/fget (JR/fget this :owner) :linkedGDGameLayerList) :jm_add_1 @l_next)
                (JR/invoke (JR/fget @l_next :linkedGDGameLayerList) :jm_add_1 (JR/fget this :owner))
                (JR/fset (JR/fget @l_next :gdObject) :zOrder (unchecked-int (unchecked-subtract (JR/fget @l_source :zOrder) 1)))
                (JR/invoke @l_next :jm_moveDXYZ_3 0 0 (unchecked-int (unchecked-subtract (JR/fget (JR/fget @l_next :gdObject) :zOrder) (JR/invoke @l_next :jm_getZP_0))))
                (JR/invoke l_state :jm_updateDepth_1 @l_next)))
            (vreset! l_clone (JR/invoke (JR/fget this :clones) :jm_get_1 @l_i))
            (vreset! l_anyType (JR/fget @l_clone :gdObject))
            (vreset! l_ratio (/ (double (JR/add (double (JR/c2i @l_i)) 1.0)) (double (JR/c2i l_count))))
            (JR/invoke @l_clone :jm_setPosition_3 (JR/fget @l_pose :x) (JR/fget @l_pose :y) (JR/fget @l_anyType :zOrder))
            (JR/fset @l_anyType :opacity (JR/f32 (* (double (JR/c2i (JR/fget @l_source :opacity))) (JR/add (* l_start (- 1.0 @l_ratio)) (* @l_lastOpacity @l_ratio)))))
            (JR/fset @l_anyType :scaleX (GDShadowClones/jm_scale_5 (JR/fget @l_pose :scaleX) @l_lastScale @l_ratio l_scaleX l_horizontal))
            (JR/fset @l_anyType :scaleY (GDShadowClones/jm_scale_5 (JR/fget @l_pose :scaleY) @l_lastScale @l_ratio l_scaleY l_vertical))
            (if l_angle
                (do
                (JR/invoke @l_anyType :jm_setAngle_2 (JR/fget @l_pose :angle) @l_clone)))
            (if (and l_animation (JR/invoke @l_anyType :jm_setAnimationByIndex_1 (JR/fget @l_pose :animation)))
                (do
                (JR/invoke @l_clone :jm_resetAnimation_0)))
            (if l_frame
                (do
                (JR/invoke @l_clone :jm_pauseAnimation_0)
                (JR/invoke @l_clone :jm_changeFrame_1 (JR/fget @l_pose :frame))))
            (JR/invoke @l_clone :jm_updateGDObject_1 0)))
        (JR/fset this :head (rem (unchecked-int (unchecked-add (JR/fget this :head) 1)) @l_size))))
(JR/signature 'GDShadowClones :jm_animate_14 "Lorg/allbinary/game/canvas/GDInstructionState;Lorg/allbinary/game/canvas/GDExtensionObjectList;IIDDDZZZZZZZ" 'jm_animate_14)


(ns GDShadowClones_Pose)

(JR/register 'GDShadowClones_Pose nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :x 0)
  (JR/fdefault this :y 0)
  (JR/fdefault this :angle 0)
  (JR/fdefault this :scaleX 0.0)
  (JR/fdefault this :scaleY 0.0)
  (JR/fdefault this :animation 0)
  (JR/fdefault this :frame 0)
  this)

(defn jinit_0 [this]
  nil
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDShadowClones_Pose)] (jinit_0 o) o))

        
(defn jm_read_1 [this p_owner]
  (let [ l_owner p_owner l_anyType (volatile! nil)]
            (vreset! l_anyType (JR/fget l_owner :gdObject))
            (JR/fset this :x (JR/invoke @l_anyType :jm_X_0))
            (JR/fset this :y (JR/invoke @l_anyType :jm_Y_0))
            (JR/fset this :angle (JR/invoke @l_anyType :jm_Angle_0))
            (JR/fset this :scaleX (JR/fget @l_anyType :scaleX))
            (JR/fset this :scaleY (JR/fget @l_anyType :scaleY))
            (JR/fset this :animation (JR/fget @l_anyType :animation))
            (JR/fset this :frame (JR/invoke (JR/invoke l_owner :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))))
(JR/signature 'GDShadowClones_Pose :jm_read_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_read_1)



