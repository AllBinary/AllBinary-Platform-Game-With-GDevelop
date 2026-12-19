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
(defn- GDPoint/jnew_1 [& args] (JR/call jfile "./GDPoint" "jnew_1" args))
(defn- GDPolygon2d/jnew_1 [& args] (JR/call jfile "./GDPolygon2d" "jnew_1" args))

# Java class GDSprite
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDSprite" :jname "org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite" :f_hasCustomCollisionMask false :f_imageAsString nil :f_pointList nil :f_originPoint nil :f_centerPoint nil :f_polygon2dList nil} jproto))
    
    
    (put this :f_pointList (BasicArrayListD/jnew_0))
    
    
    (put this :f_polygon2dList (BasicArrayListD/jnew_0))
        (var _projectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_hasCustomCollisionMask) (JR/invoke _jsonObject :jm_getBoolean (_projectStrings :f_HAS_CUSTOM_COLLISION_MASK)))
        (set (this :f_imageAsString) (JR/invoke _jsonObject :jm_getString (_projectStrings :f_IMAGE)))
        (var _jsonArray (JR/invoke _jsonObject :jm_getJSONArray (_projectStrings :f_POINTS)))
        (var _size (JR/invoke _jsonArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke (this :f_pointList) :jm_add (GDPoint/jnew_1 (JR/invoke _jsonArray :jm_getJSONObject _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_originPoint) (GDPoint/jnew_1 (JR/invoke _jsonObject :jm_getJSONObject (_projectStrings :f_ORIGIN_POINTS))))
        (set (this :f_centerPoint) (GDPoint/jnew_1 (JR/invoke _jsonObject :jm_getJSONObject (_projectStrings :f_CENTER_POINTS))))
        (var _polygon2dJSONArray (JR/invoke _jsonObject :jm_getJSONArray (_projectStrings :f_CUSTOM_COLLISION_MASK)))
        (var _size2 (JR/invoke _polygon2dJSONArray :jm_length))
        (do
            (var _index 0)
            (while (< _index _size2)
                (do
            (JR/invoke (this :f_polygon2dList) :jm_add (GDPolygon2d/jnew_1 (JR/invoke _polygon2dJSONArray :jm_getJSONArray _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
    this))

(set jproto @{:java-type "GDSprite" :java-interfaces [] })


