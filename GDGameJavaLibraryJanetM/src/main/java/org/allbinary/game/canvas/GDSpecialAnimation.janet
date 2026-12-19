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
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(import ../../../../org/allbinary/animation/special/SpecialAnimation :as SpecialAnimation)

# Java class GDSpecialAnimation
(var jproto nil)
(var jnew_0 nil)
(var jm_getGlobals nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDSpecialAnimation" :jname "org.allbinary.game.canvas.GDSpecialAnimation"} jproto))
        (JR/initReceiver this SpecialAnimation/jproto SpecialAnimation/jnew_1 (AnimationBehavior/jm_getInstance))
    this))
    
(set jm_getGlobals (fn jm_getGlobals [this]
        (error (JR/newException "RuntimeException"))))

(set jproto (table/setproto @{:java-type "GDSpecialAnimation" :java-interfaces [] :jm_getGlobals jm_getGlobals :jm_getGlobals_0 jm_getGlobals} SpecialAnimation/jproto))


