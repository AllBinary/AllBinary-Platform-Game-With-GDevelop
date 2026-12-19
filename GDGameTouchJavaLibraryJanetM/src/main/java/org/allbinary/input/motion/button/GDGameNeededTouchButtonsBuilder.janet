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
# package org.allbinary.input.motion.button

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TouchScreenFactory/jm_getInstance [& args] (JR/call jfile "./TouchScreenFactory" "jm_getInstance" args))
(defn- GDGameNeededMultiTouchButtonsBuilder/jnew_0 [& args] (JR/call jfile "./GDGameNeededMultiTouchButtonsBuilder" "jnew_0" args))
(defn- GDGameNeededWithSensorTouchButtonsBuilder/jnew_0 [& args] (JR/call jfile "./GDGameNeededWithSensorTouchButtonsBuilder" "jnew_0" args))

# Java class GDGameNeededTouchButtonsBuilder
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameNeededTouchButtonsBuilder" :jname "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [_sensorGameUpdateProcessor]
        (if (JR/invoke _sensorGameUpdateProcessor :jm_isAnySensor)
            (do
            (break (GDGameNeededWithSensorTouchButtonsBuilder/jnew_0)))
            (if (JR/invoke (TouchScreenFactory/jm_getInstance) :jm_isMultiTouch)
            (do
            (break (GDGameNeededMultiTouchButtonsBuilder/jnew_0)))
            (do
            (break (GDGameNeededMultiTouchButtonsBuilder/jnew_0)))))))

(set jproto @{:java-type "GDGameNeededTouchButtonsBuilder" :java-interfaces [] })


