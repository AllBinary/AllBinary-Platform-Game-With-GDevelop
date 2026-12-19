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
(defn- GDRectOnlyPrimitiveDrawing/jnew_0 [& args] (JR/call jfile "./GDRectOnlyPrimitiveDrawing" "jnew_0" args))

# Java class GDRectOnlyPrimitiveDrawingAnimationFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getInstanceAnimation nil)
(var jm_setInitialScale nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDRectOnlyPrimitiveDrawingAnimationFactory" :jname "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (GDRectOnlyPrimitiveDrawing/jnew_0)))
    
(set jm_getInstanceAnimation (fn jm_getInstanceAnimation [this _animationInterface]
        (GDRectOnlyPrimitiveDrawing/jnew_0)))
    
(set jm_setInitialScale (fn jm_setInitialScale [this _scaleProperties]
    nil))

(set jproto @{:java-type "GDRectOnlyPrimitiveDrawingAnimationFactory" :java-interfaces ["AnimationInterfaceFactoryInterface" "ProceduralAnimationInterfaceFactoryInterface" ] :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance :jm_getInstanceAnimation jm_getInstanceAnimation :types_jm_getInstanceAnimation_1 ["Any" "Animation" ]  :jm_getInstanceAnimation_1 jm_getInstanceAnimation :jm_setInitialScale jm_setInitialScale :types_jm_setInitialScale_1 ["Any" "ScaleProperties" ]  :jm_setInitialScale_1 jm_setInitialScale})


