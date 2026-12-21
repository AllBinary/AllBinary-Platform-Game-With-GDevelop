;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.form

(ns GDItemAnimationBehavior)

(JR/register 'GDItemAnimationBehavior 'GDAnimationBehaviorBase '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gameKeyFactory nil)
  (JR/fdefault this :hasFocus false)
    (JR/fset this :gameKeyFactory (JR/scall 'GameKeyFactory :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  (GDAnimationBehaviorBase/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDItemAnimationBehavior)] (jinit_0 o) o))

    
(defn jm_select_2 [this p_gameKey p_keyCode]
  (let [ l_gameKey p_gameKey l_keyCode p_keyCode]
        0))
(JR/signature 'GDItemAnimationBehavior :jm_select_2 "Lorg/allbinary/game/input/GameKey;I" 'jm_select_2)

    
(defn jm_onMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent]
        nil))
(JR/signature 'GDItemAnimationBehavior :jm_onMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onMotionGestureEvent_1)

    
(defn jm_keyPressed_1 [this p_keyCode]
  (let [ l_keyCode p_keyCode]
        nil))
(JR/signature 'GDItemAnimationBehavior :jm_keyPressed_1 "I" 'jm_keyPressed_1)

    
(defn jm_isFocusable_0 [this]
  (let []
        true))

    
(defn jm_setFocus_1 [this p_hasFocus]
  (let [ l_hasFocus p_hasFocus]
        (JR/fset this :hasFocus l_hasFocus)))
(JR/signature 'GDItemAnimationBehavior :jm_setFocus_1 "Z" 'jm_setFocus_1)

    
(defn jm_hasFocus_0 [this]
  (let []
        (JR/fget this :hasFocus)))

    
(defn jm_traverse_4 [this p_gameKeyCode p_top p_bottom p_action]
  (let [ l_gameKeyCode p_gameKeyCode l_top p_top l_bottom p_bottom l_action p_action]
        0))
(JR/signature 'GDItemAnimationBehavior :jm_traverse_4 "IIIZ" 'jm_traverse_4)



