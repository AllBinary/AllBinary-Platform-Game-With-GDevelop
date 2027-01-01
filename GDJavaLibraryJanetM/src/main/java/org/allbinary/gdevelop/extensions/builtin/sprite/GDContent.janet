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
(import ../../../../../../java/lang/Double :as Double)

# Java class GDContent
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_jsonObject]
    (var this (JR/constructorTable @{:jclass "GDContent" :jname "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent" :f_tilemapJsonFile nil :f_tilesetJsonFile nil :f_tilemapAtlasImage nil :f_displayMode nil :f_layerIndex 0 :f_levelIndex 0 :f_animationSpeedScale nil :f_animationFps nil :f_directionList nil} jproto))
    
    
    
    
    
    
    
    
    (put this :f_directionList (BasicArrayListD/jnew_0))
        (var _projectStrings (GDProjectStrings/jm_getInstance))
        (set (this :f_tilemapJsonFile) (JR/invoke _jsonObject :jm_getString (_projectStrings :f_TILEMAP_JSON_FILE)))
        (set (this :f_tilesetJsonFile) (JR/invoke _jsonObject :jm_getString (_projectStrings :f_TILESET_JSON_FILE)))
        (set (this :f_tilemapAtlasImage) (JR/invoke _jsonObject :jm_getString (_projectStrings :f_TILEMAP_ATLAS_IMAGE)))
        (set (this :f_displayMode) (JR/invoke _jsonObject :jm_getString (_projectStrings :f_DISPLAY_MODE)))
        (set (this :f_layerIndex) (JR/invoke _jsonObject :jm_getInt (_projectStrings :f_LAYER_INDEX)))
        (var _levelIndex 0)
        (if (JR/invoke _jsonObject :jm_has (_projectStrings :f_LEVEL_INDEX))
            (do
            (set _levelIndex (JR/invoke _jsonObject :jm_getInt (_projectStrings :f_LEVEL_INDEX)))))
        (set (this :f_levelIndex) _levelIndex)
        (set (this :f_animationSpeedScale) (JR/invoke _jsonObject :jm_getDouble (_projectStrings :f_ANIMATION_SPEED_SCALE)))
        (set (this :f_animationFps) (JR/invoke _jsonObject :jm_getDouble (_projectStrings :f_ANIMATION_FPS)))
    this))

(set jproto @{:java-type "GDContent" :java-interfaces [] })


