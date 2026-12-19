#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.animation.compound

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ScaleProperties/jstatic_instance [& args] (JR/call jfile "../../../../org/allbinary/media/ScaleProperties" "jstatic_instance" args))
(import ./CompoundAnimationInterfaceFactory :as CompoundAnimationInterfaceFactory)
(defn- ScrollBarAnimation/jnew_4 [& args] (JR/call jfile "./ScrollBarAnimation" "jnew_4" args))

# Java class ScrollBarAnimationInterfaceFactory
(var jproto nil)
(var jnew_4 nil)
(var jm_createArray nil)
(var jm_createAnimation nil)
(var jm_setInitialScale nil)

    
(set jnew_4 (fn jnew_4 [_basicAnimationInterfaceFactoryInterfaceArray _width _height _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "ScrollBarAnimationInterfaceFactory" :jname "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory" :f_width 0 :f_height 0 :f_scaleProperties nil} jproto))
        (JR/initReceiver this CompoundAnimationInterfaceFactory/jproto CompoundAnimationInterfaceFactory/jnew_2 _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
    
    
    (put this :f_scaleProperties (ScaleProperties/jstatic_instance))
        (set (this :f_width) _width)
        (set (this :f_height) _height)
    this))
    
(set jm_createArray (fn jm_createArray [this _size]
        (array/new-filled _size nil)))
    
(set jm_createAnimation (fn jm_createAnimation [this _animationInterfaceArray]
        (ScrollBarAnimation/jnew_4 _animationInterfaceArray ((this :f_scaleProperties) :f_scaleWidth) ((this :f_scaleProperties) :f_scaleHeight) (JR/invoke (this :f_animationBehaviorFactory) :jm_getOrCreateInstance))))
    
(set jm_setInitialScale (fn jm_setInitialScale [this _scaleProperties]
        (set (this :f_scaleProperties) _scaleProperties)))

(set jproto (table/setproto @{:java-type "ScrollBarAnimationInterfaceFactory" :java-interfaces [] :jm_createArray jm_createArray :jm_createArray_1 jm_createArray :jm_createAnimation jm_createAnimation :jm_createAnimation_1 jm_createAnimation :jm_setInitialScale jm_setInitialScale :types_jm_setInitialScale_1 ["Any" "ScaleProperties" ]  :jm_setInitialScale_1 jm_setInitialScale} CompoundAnimationInterfaceFactory/jproto))


