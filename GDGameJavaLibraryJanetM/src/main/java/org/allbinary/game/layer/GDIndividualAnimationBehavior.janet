# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../java/lang/Long :as Long)
(import ../../../../java/lang/Math :as Math)
(import ./GDAnimationBehaviorBase :as GDAnimationBehaviorBase)

# Java class GDIndividualAnimationBehavior
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_hasAnimationEnded nil)
(var jm_animate nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDIndividualAnimationBehavior" :jname "org.allbinary.game.layer.GDIndividualAnimationBehavior"} jproto))
    (JR/initReceiver this GDAnimationBehaviorBase/jproto GDAnimationBehaviorBase/jnew_0)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_hasAnimationEnded (fn jm_hasAnimationEnded [_current]
        (if (or (not (JR/invoke _current :jm_isLastFrame)) (not (JR/instanceOf (JR/invoke _current :jm_getAnimationBehavior) "IndexedAnimationBehavior")))
            (do
            (break false)))
        (var _behavior (JR/invoke _current :jm_getAnimationBehavior))
        (break (and (>= (_behavior :f_loopTotal) 0) (JR/lge (_behavior :f_elapsedTime) (_behavior :f_frameDelayTime))))))
    
(set jm_animate (fn jm_animate [this _gdObject _initIndexedAnimationInterfaceArray _timeDelta]
    (label jreturn
        (try
            (do
            (if (or (JR/lle _timeDelta 0) (= (_gdObject :f_timeScale) 0))
                (do
                (return jreturn)))
            (var _indexedAnimation (_initIndexedAnimationInterfaceArray (_gdObject :f_animation)))
            (var _expected (JR/invoke _gdObject :jm_animationFrameCount))
            (if (and (> _expected 0) (not= _expected (JR/invoke _indexedAnimation :jm_getSize)))
                (do
                (return jreturn)))
            (var _timing (JR/invoke _indexedAnimation :jm_getAnimationBehavior))
            (var _forward (> (_gdObject :f_timeScale) 0))
            (var _looping (< (_timing :f_loopTotal) 0))
            (var _delay (_timing :f_frameDelayTime))
            (var _scaledDelta (JR/javaRound (* (JR/l2d _timeDelta) (math/abs (_gdObject :f_timeScale))) false))
            (var _elapsed (JR/ladd (min (_timing :f_elapsedTime) (JR/lsub (Long/jstatic_MAX_VALUE) _scaledDelta)) _scaledDelta))
            (var _steps (if (JR/lgt _delay 0) (JR/ldiv _elapsed _delay) 1))
            (set (_timing :f_elapsedTime) (if (JR/lgt _delay 0) (JR/lrem _elapsed _delay) 0))
            (var _size (JR/invoke _indexedAnimation :jm_getSize))
            (if (and _looping (> _size 0))
                (do
                (set _steps (JR/lrem _steps _size)))
                (do
                (set _steps (min _steps (max 1 _size)))))
            (do
                (var jbreak false)
                (while (and (not jbreak) (JR/lgt _steps 0))
                    (while true
                (if (and (and (not _looping) _forward) (JR/invoke _indexedAnimation :jm_isLastFrame))
                    (do
                    (set (_timing :f_elapsedTime) _delay)
                    (do (set jbreak true) (break))))
                (if _forward
                    (do
                    (JR/invoke _indexedAnimation :jm_nextFrame))
                    (do
                    (JR/invoke _indexedAnimation :jm_previousFrame)))
                (set _steps (JR/lsub _steps 1)) (break)))))
            ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "Exception"))
            (do (var _e jexception)
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this "animate" _e)) (propagate jerror jfiber))))))))

(set jproto (table/setproto @{:java-type "GDIndividualAnimationBehavior" :java-interfaces [] :jm_animate jm_animate :types_jm_animate_3 ["Any" "GDObject" "[IndexedAnimation" "LONG" ]  :jm_animate_3 jm_animate} GDAnimationBehaviorBase/jproto))


