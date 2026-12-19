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
(import ../../../../java/lang/Math :as Math)
(import ./GDAnimationBehaviorBase :as GDAnimationBehaviorBase)

# Java class GDIndividualAnimationBehavior
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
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
    
(set jm_animate (fn jm_animate [this _gdObject _initIndexedAnimationInterfaceArray _timeDelta]
        (try
            (do
            (var _indexedAnimation (_initIndexedAnimationInterfaceArray (_gdObject :f_animation)))
            (var _indexedAnimationBehavior (JR/invoke _indexedAnimation :jm_getAnimationBehavior))
            (if (or (< (_indexedAnimationBehavior :f_loopTotal) 0) (not (JR/invoke _indexedAnimation :jm_isLastFrame)))
                (do
                (set (_indexedAnimationBehavior :f_elapsedTime) (JR/add (_indexedAnimationBehavior :f_elapsedTime) _timeDelta true))
                (if (> (_indexedAnimationBehavior :f_elapsedTime) (JR/idiv (_indexedAnimationBehavior :f_frameDelayTime) (math/abs (_gdObject :f_timeScale))))
                    (do
                    (set (_indexedAnimationBehavior :f_elapsedTime) 0)
                    (if (> (_gdObject :f_timeScale) 0)
                        (do
                        (JR/invoke _indexedAnimation :jm_nextFrame))
                        (do
                        (JR/invoke _indexedAnimation :jm_previousFrame))))))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this "animate" _e))))))

(set jproto (table/setproto @{:java-type "GDIndividualAnimationBehavior" :java-interfaces [] :jm_animate jm_animate :types_jm_animate_3 ["Any" "GDObject" "[IndexedAnimation" "LONG" ]  :jm_animate_3 jm_animate} GDAnimationBehaviorBase/jproto))


