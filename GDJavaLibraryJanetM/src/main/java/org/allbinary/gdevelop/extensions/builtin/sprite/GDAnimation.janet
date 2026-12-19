# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDDirection/jnew_1 [& args] (JR/call jfile "./GDDirection" "jnew_1" args))

# Java class GDAnimation
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDAnimation" :jname "org.allbinary.gdevelop.extensions.builtin.sprite.GDAnimation" :f_name nil :f_useMultipleDirections false :f_directionList nil} jproto))
    
    
    (put this :f_directionList (BasicArrayListD/jnew_0))
        (var _projectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_name) (JR/invoke _jsonObject :jm_getString (_projectStrings :f_NAME)))
        (set (this :f_useMultipleDirections) (JR/invoke _jsonObject :jm_getBoolean (_projectStrings :f_USE_MULTIPLE_DIRECTIONS)))
        (var _jsonArray (JR/invoke _jsonObject :jm_getJSONArray (_projectStrings :f_DIRECTIONS)))
        (var _size (JR/invoke _jsonArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke (this :f_directionList) :jm_add (GDDirection/jnew_1 (JR/invoke _jsonArray :jm_getJSONObject _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto @{:java-type "GDAnimation" :java-interfaces [] })


