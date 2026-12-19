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
(defn- GDContent/jnew_1 [& args] (JR/call jfile "./GDContent" "jnew_1" args))

# Java class GDTileMapObject
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_type _jsonObject]
    (var this (JR/constructorTable @{:jclass "GDTileMapObject" :jname "org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject" :f_content nil} jproto))
        (JR/initReceiver this GDObject/jproto GDObject/jnew_2 _type _jsonObject)
    
        (var _projectStrings (GDProjectStrings/jm_getInstance))
        (var _contentJSONObject (JR/invoke _jsonObject :jm_getJSONObject (_projectStrings :f_CONTENT)))
        (set (this :f_content) (GDContent/jnew_1 _contentJSONObject))
    this))

(set jproto (table/setproto @{:java-type "GDTileMapObject" :java-interfaces [] } GDObject/jproto))


