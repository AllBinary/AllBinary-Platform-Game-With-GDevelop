# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
(defn- FrameUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/FrameUtil" "jm_getInstance" args))
(import ./ResetAnimationBehavior :as ResetAnimationBehavior)

# Java class ResetRotationAnimationBehavior
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_resetAnimation nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ResetRotationAnimationBehavior" :jname "org.allbinary.game.layer.ResetRotationAnimationBehavior" :f_frameUtil nil} jproto))
    (JR/initReceiver this ResetAnimationBehavior/jproto ResetAnimationBehavior/jnew_0)
    (put this :f_frameUtil (FrameUtil/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_resetAnimation (fn jm_resetAnimation [this _indexedAnimationInterfaceArray _animationIndex]
        (JR/invoke (_indexedAnimationInterfaceArray _animationIndex) :jm_setFrame (JR/invoke (this :f_frameUtil) :jm_getFrameForAngle (JR/i16 0) 1))))

(set jproto (table/setproto @{:java-type "ResetRotationAnimationBehavior" :java-interfaces [] :jm_resetAnimation jm_resetAnimation :jm_resetAnimation_2 jm_resetAnimation} ResetAnimationBehavior/jproto))


