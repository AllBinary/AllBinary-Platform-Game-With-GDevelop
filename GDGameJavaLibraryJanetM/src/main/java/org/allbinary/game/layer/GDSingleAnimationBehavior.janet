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
(import ./GDAnimationBehaviorBase :as GDAnimationBehaviorBase)

# Java class GDSingleAnimationBehavior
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
    (var this (JR/constructorTable @{:jclass "GDSingleAnimationBehavior" :jname "org.allbinary.game.layer.GDSingleAnimationBehavior" :f_elapsedTime 0} jproto))
    (JR/initReceiver this GDAnimationBehaviorBase/jproto GDAnimationBehaviorBase/jnew_0)
    (put this :f_elapsedTime 0)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_animate (fn jm_animate [this _gdObject _initIndexedAnimationInterfaceArray _timeDelta]
        (try
            (do
            (set (this :f_elapsedTime) (+ (this :f_elapsedTime) _timeDelta))
            (if (> (this :f_elapsedTime) 200)
                (do
                (set (this :f_elapsedTime) (- (this :f_elapsedTime) 200))
                (JR/invoke (_initIndexedAnimationInterfaceArray (_gdObject :f_animation)) :jm_nextFrame))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this "animate" _e))))))

(set jproto (table/setproto @{:java-type "GDSingleAnimationBehavior" :java-interfaces [] :jm_animate jm_animate :types_jm_animate_3 ["Any" "GDObject" "[IndexedAnimation" "LONG" ]  :jm_animate_3 jm_animate} GDAnimationBehaviorBase/jproto))


