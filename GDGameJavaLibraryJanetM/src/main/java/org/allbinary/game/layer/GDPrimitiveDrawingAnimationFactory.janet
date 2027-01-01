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
(import ../../../../java/lang/Math :as Math)
(defn- GDPrimitiveDrawing/jnew_0 [& args] (JR/call jfile "./GDPrimitiveDrawing" "jnew_0" args))

# Java class GDPrimitiveDrawingAnimationFactory
(var jproto nil)
(var jnew_0 nil)
(var jnew_5 nil)
(var jnew_6 nil)
(var jm_drawing nil)
(var jm_getInstance nil)
(var jm_getInstanceAnimation nil)
(var jm_setInitialScale nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDPrimitiveDrawingAnimationFactory" :jname "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory" :f_clearBetweenFrames false :f_absolute false :f_filled false :f_outlineSize 0 :f_outlineColor 0 :f_fillColor 0} jproto))
        (JR/initReceiver this jproto jnew_5 false true 1 0 0xffffff)
    this))
    
(set jnew_5 (fn jnew_5 [_absolute _filled _outlineSize _outlineColor _fillColor]
    (var this (JR/constructorTable @{:jclass "GDPrimitiveDrawingAnimationFactory" :jname "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory" :f_clearBetweenFrames false :f_absolute false :f_filled false :f_outlineSize 0 :f_outlineColor 0 :f_fillColor 0} jproto))
        (JR/initReceiver this jproto jnew_6 _absolute _filled _outlineSize _outlineColor _fillColor true)
    this))
    
(set jnew_6 (fn jnew_6 [_absolute _filled _outlineSize _outlineColor _fillColor _clearBetweenFrames]
    (var this (JR/constructorTable @{:jclass "GDPrimitiveDrawingAnimationFactory" :jname "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory" :f_clearBetweenFrames false :f_absolute false :f_filled false :f_outlineSize 0 :f_outlineColor 0 :f_fillColor 0} jproto))
    
    
    
    
    
    
        (set (this :f_clearBetweenFrames) _clearBetweenFrames)
        (set (this :f_absolute) _absolute)
        (set (this :f_filled) _filled)
        (set (this :f_outlineSize) (max 0 _outlineSize))
        (set (this :f_outlineColor) _outlineColor)
        (set (this :f_fillColor) _fillColor)
    this))
    
(set jm_drawing (fn jm_drawing [this]
        (var _drawing (GDPrimitiveDrawing/jnew_0))
        (set (_drawing :f_clearBetweenFrames) (this :f_clearBetweenFrames))
        (set (_drawing :f_absolute) (this :f_absolute))
        (set (_drawing :f_filled) (this :f_filled))
        (set (_drawing :f_outlineSize) (this :f_outlineSize))
        (JR/invoke _drawing :jm_color false (this :f_outlineColor))
        (JR/invoke _drawing :jm_color true (this :f_fillColor))
        _drawing))
    
(set jm_getInstance (fn jm_getInstance [this _instanceId]
        (JR/invoke this :jm_drawing)))
    
(set jm_getInstanceAnimation (fn jm_getInstanceAnimation [this _animationInterface]
        (JR/invoke this :jm_drawing)))
    
(set jm_setInitialScale (fn jm_setInitialScale [this _scaleProperties]
    nil))

(set jproto @{:java-type "GDPrimitiveDrawingAnimationFactory" :java-interfaces ["AnimationInterfaceFactoryInterface" "ProceduralAnimationInterfaceFactoryInterface" ] :jm_drawing jm_drawing :jm_drawing_0 jm_drawing :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance :jm_getInstanceAnimation jm_getInstanceAnimation :types_jm_getInstanceAnimation_1 ["Any" "Animation" ]  :jm_getInstanceAnimation_1 jm_getInstanceAnimation :jm_setInitialScale jm_setInitialScale :types_jm_setInitialScale_1 ["Any" "ScaleProperties" ]  :jm_setInitialScale_1 jm_setInitialScale})


