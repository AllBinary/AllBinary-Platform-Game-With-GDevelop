# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/gdevelop/json/GDObject :as GDObject)
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDAnimation/jnew_1 [& args] (JR/call jfile "./GDAnimation" "jnew_1" args))

# Java class GDSpriteObject
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDSpriteObject" :jname "org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject" :f_animationList nil} jproto))
        (JR/initReceiver this GDObject/jproto GDObject/jnew_2 _type _jsonObject)
    (put this :f_animationList (BasicArrayListD/jnew_0))
        (var _projectStrings (GDProjectStrings/jm_getInstance))
        (var _jsonArray (JR/invoke _jsonObject :jm_getJSONArray (_projectStrings :f_ANIMATIONS)))
        (var _size (JR/invoke _jsonArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke (this :f_animationList) :jm_add (GDAnimation/jnew_1 (JR/invoke _jsonArray :jm_getJSONObject _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto (table/setproto @{:java-type "GDSpriteObject" :java-interfaces [] } GDObject/jproto))


