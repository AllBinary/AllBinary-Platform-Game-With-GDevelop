# 
# GDevelop to AllBinary Core 
# Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
# reserved. This project is released under the MIT License.  
# Generated Code Do Not Modify
# package org.allbinary.gdevelop.extensions.builtin.sprite

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDProjectStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/gdevelop/json/GDProjectStrings" "jm_getInstance" args))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class GDPolygon2d
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonArray]
    (var this (JR/constructorTable @{:jclass "GDPolygon2d" :jname "org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d" :f_pointList nil} jproto))
    (put this :f_pointList (BasicArrayListD/jnew_0))
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _projectStrings (GDProjectStrings/jm_getInstance))
        (var _size (JR/invoke _jsonArray :jm_length))
        (var _jsonObject nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _jsonObject (JR/invoke _jsonArray :jm_getJSONObject _index))
            (JR/invoke (this :f_pointList) :jm_add (JR/invoke _pointFactory :jm_createXY (JR/invoke _jsonObject :jm_getInt (_projectStrings :f_X)) (JR/invoke _jsonObject :jm_getInt (_projectStrings :f_Y)))))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto @{:java-type "GDPolygon2d" :java-interfaces [] })


