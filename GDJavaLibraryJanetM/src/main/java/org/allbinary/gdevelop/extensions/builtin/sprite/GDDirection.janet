# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GDSprite/jnew_1 [& args] (JR/call jfile "./GDSprite" "jnew_1" args))

# Java class GDDirection
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDDirection" :jname "org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection" :f_logUtil nil :f_looping false :f_timeBetweenFrames 0 :f_spriteList nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    (put this :f_spriteList (BasicArrayListD/jnew_0))
        (var _projectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_looping) (JR/invoke _jsonObject :jm_getBoolean (_projectStrings :f_LOOPING)))
        (set (this :f_timeBetweenFrames) (JR/invoke _jsonObject :jm_getInt (_projectStrings :f_TIME_BETWEEN_FRAMES)))
        (var _jsonArray (JR/invoke _jsonObject :jm_getJSONArray (_projectStrings :f_SPRITES)))
        (var _size (JR/invoke _jsonArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke (this :f_spriteList) :jm_add (GDSprite/jnew_1 (JR/invoke _jsonArray :jm_getJSONObject _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto @{:java-type "GDDirection" :java-interfaces [] })


