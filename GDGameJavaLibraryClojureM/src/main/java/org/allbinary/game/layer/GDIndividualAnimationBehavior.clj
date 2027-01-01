;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
;;  
;; By agreeing to this license you and any business entity you represent are 
;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;  
;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;  
;; Created By: Travis Berthelot 
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(ns GDIndividualAnimationBehavior)

(JR/register 'GDIndividualAnimationBehavior 'GDAnimationBehaviorBase '[])

(def jsv_instance (atom nil))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_instance [] (JR/ensure-init jclinit-state jclinit) @jsv_instance)
(defn jstatic_set_instance [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_instance v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_instance (GDIndividualAnimationBehavior/jnew_0))
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

(defn jinit_0 [this]
  (GDAnimationBehaviorBase/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDIndividualAnimationBehavior)] (jinit_0 o) o))

    
(defn jm_getInstance_0 []
  (let [this nil]
        (GDIndividualAnimationBehavior/jstatic_instance)))

    
(defn jm_hasAnimationEnded_1 [p_current]
  (let [this nil l_current p_current l_behavior (volatile! nil)](JR/method
        (if (or (not (JR/invoke l_current :jm_isLastFrame_0)) (not (JR/instance-of (JR/invoke l_current :jm_getAnimationBehavior_0) 'IndexedAnimationBehavior)))
            (do
            (JR/jreturn false)))
        (vreset! l_behavior (JR/invoke l_current :jm_getAnimationBehavior_0))
        (and (>= (JR/fget @l_behavior :loopTotal) 0) (>= (JR/fget @l_behavior :elapsedTime) (JR/fget @l_behavior :frameDelayTime))))))

    
(defn jm_animate_3 [this p_gdObject p_initIndexedAnimationInterfaceArray p_timeDelta]
  (let [ l_gdObject p_gdObject l_initIndexedAnimationInterfaceArray p_initIndexedAnimationInterfaceArray l_timeDelta p_timeDelta l_indexedAnimation (volatile! nil) l_expected (volatile! nil) l_timing (volatile! nil) l_forward (volatile! nil) l_looping (volatile! nil) l_delay (volatile! nil) l_scaledDelta (volatile! nil) l_elapsed (volatile! nil) l_steps (volatile! nil) l_size (volatile! nil) l_commonStrings (volatile! nil) l_e (volatile! nil)](JR/method
        (try (do
            (if (or (<= l_timeDelta 0) (== (JR/fget l_gdObject :timeScale) 0.0))
                (do
                (JR/jreturn)))
            (vreset! l_indexedAnimation (JR/aget* l_initIndexedAnimationInterfaceArray (JR/fget l_gdObject :animation)))
            (vreset! l_expected (JR/invoke l_gdObject :jm_animationFrameCount_0))
            (if (and (> @l_expected 0) (not (== @l_expected (JR/invoke @l_indexedAnimation :jm_getSize_0))))
                (do
                (JR/jreturn)))
            (vreset! l_timing (JR/invoke @l_indexedAnimation :jm_getAnimationBehavior_0))
            (vreset! l_forward (> (JR/fget l_gdObject :timeScale) 0.0))
            (vreset! l_looping (< (JR/fget @l_timing :loopTotal) 0))
            (vreset! l_delay (JR/fget @l_timing :frameDelayTime))
            (vreset! l_scaledDelta (java.lang.Math/round (double (unchecked-multiply l_timeDelta (abs (double (JR/c2i (JR/fget l_gdObject :timeScale))))))))
            (vreset! l_elapsed (unchecked-add (min (JR/fget @l_timing :elapsedTime) (unchecked-subtract java.lang.Long/MAX_VALUE @l_scaledDelta)) @l_scaledDelta))
            (vreset! l_steps (if (> @l_delay 0) (JR/ldiv @l_elapsed @l_delay) 1))
            (JR/fset @l_timing :elapsedTime (if (> @l_delay 0) (rem @l_elapsed @l_delay) 0))
            (vreset! l_size (JR/invoke @l_indexedAnimation :jm_getSize_0))
            (if (and @l_looping (> @l_size 0))
                (do
                (vreset! l_steps (rem @l_steps @l_size)))
                (do
                (vreset! l_steps (min @l_steps (max 1 @l_size)))))
            (JR/jwhile true false (> @l_steps 0)
                (if (and (and (not @l_looping) @l_forward) (JR/invoke @l_indexedAnimation :jm_isLastFrame_0))
                    (do
                    (JR/fset @l_timing :elapsedTime @l_delay)
                    (JR/jbreak)))
                (if @l_forward
                    (do
                    (JR/invoke @l_indexedAnimation :jm_nextFrame_0))
                    (do
                    (JR/invoke @l_indexedAnimation :jm_previousFrame_0)))
                (JR/vinc l_steps -1 :long false)))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget @l_commonStrings :EXCEPTION) this "animate" @l_e)) :else (throw jt))))))))
(JR/signature 'GDIndividualAnimationBehavior :jm_animate_3 "Lorg/allbinary/game/layout/GDObject;[Lorg/allbinary/animation/IndexedAnimation;J" 'jm_animate_3)



