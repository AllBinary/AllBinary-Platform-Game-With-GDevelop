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

    
(defn jm_animate_3 [this p_gdObject p_initIndexedAnimationInterfaceArray p_timeDelta]
  (let [ l_gdObject p_gdObject l_initIndexedAnimationInterfaceArray p_initIndexedAnimationInterfaceArray l_timeDelta p_timeDelta l_indexedAnimation (volatile! nil) l_indexedAnimationBehavior (volatile! nil) l_commonStrings (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_indexedAnimation (JR/aget* l_initIndexedAnimationInterfaceArray (JR/fget l_gdObject :animation)))
            (vreset! l_indexedAnimationBehavior (JR/invoke @l_indexedAnimation :jm_getAnimationBehavior_0))
            (if (or (< (JR/fget @l_indexedAnimationBehavior :loopTotal) 0) (not (JR/invoke @l_indexedAnimation :jm_isLastFrame_0)))
                (do
                (JR/fset @l_indexedAnimationBehavior :elapsedTime (unchecked-add (JR/fget @l_indexedAnimationBehavior :elapsedTime) l_timeDelta))
                (if (> (JR/fget @l_indexedAnimationBehavior :elapsedTime) (JR/div (JR/fget @l_indexedAnimationBehavior :frameDelayTime) (abs (JR/fget l_gdObject :timeScale))))
                    (do
                    (JR/fset @l_indexedAnimationBehavior :elapsedTime 0)
                    (if (> (JR/fget l_gdObject :timeScale) 0.0)
                        (do
                        (JR/invoke @l_indexedAnimation :jm_nextFrame_0))
                        (do
                        (JR/invoke @l_indexedAnimation :jm_previousFrame_0))))))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (vreset! l_commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget @l_commonStrings :EXCEPTION) this "animate" @l_e)) :else (throw jt)))))))
(JR/signature 'GDIndividualAnimationBehavior :jm_animate_3 "Lorg/allbinary/game/layout/GDObject;[Lorg/allbinary/animation/IndexedAnimation;J" 'jm_animate_3)



