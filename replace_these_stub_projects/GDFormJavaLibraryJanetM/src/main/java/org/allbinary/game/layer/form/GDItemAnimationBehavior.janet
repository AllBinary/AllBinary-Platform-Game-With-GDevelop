# Generated Code Do Not Modify
# package org.allbinary.game.layer.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/GameKeyFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/layer/GDAnimationBehaviorBase :as GDAnimationBehaviorBase)

# Java class GDItemAnimationBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_select nil)
(var jm_onMotionGestureEvent nil)
(var jm_keyPressed nil)
(var jm_isFocusable nil)
(var jm_setFocus nil)
(var jm_hasFocus nil)
(var jm_traverse nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDItemAnimationBehavior" :jname "org.allbinary.game.layer.form.GDItemAnimationBehavior" :f_gameKeyFactory nil :f_hasFocus false} jproto))
    (JR/initReceiver this GDAnimationBehaviorBase/jproto GDAnimationBehaviorBase/jnew_0)
    (put this :f_gameKeyFactory (GameKeyFactory/jm_getInstance))
    
    this))

    
(set jm_select (fn jm_select [this _gameKey _keyCode]
        0))
    
(set jm_onMotionGestureEvent (fn jm_onMotionGestureEvent [this _motionGestureEvent]
    nil))
    
(set jm_keyPressed (fn jm_keyPressed [this _keyCode]
    nil))
    
(set jm_isFocusable (fn jm_isFocusable [this]
        true))
    
(set jm_setFocus (fn jm_setFocus [this _hasFocus]
        (set (this :f_hasFocus) _hasFocus)))
    
(set jm_hasFocus (fn jm_hasFocus [this]
        (this :f_hasFocus)))
    
(set jm_traverse (fn jm_traverse [this _gameKeyCode _top _bottom _action]
        0))

(set jproto (table/setproto @{:java-type "GDItemAnimationBehavior" :java-interfaces [] :jm_select jm_select :types_jm_select_2 ["Any" "GameKey" "INT" ]  :jm_select_2 jm_select :jm_onMotionGestureEvent jm_onMotionGestureEvent :types_jm_onMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onMotionGestureEvent_1 jm_onMotionGestureEvent :jm_keyPressed jm_keyPressed :jm_keyPressed_1 jm_keyPressed :jm_isFocusable jm_isFocusable :jm_isFocusable_0 jm_isFocusable :jm_setFocus jm_setFocus :jm_setFocus_1 jm_setFocus :jm_hasFocus jm_hasFocus :jm_hasFocus_0 jm_hasFocus :jm_traverse jm_traverse :jm_traverse_4 jm_traverse} GDAnimationBehaviorBase/jproto))


