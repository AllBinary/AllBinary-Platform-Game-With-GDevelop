# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.map

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TiledLayer/jnew_5 [& args] (JR/call jfile "../../../../javax/microedition/lcdui/game/TiledLayer" "jnew_5" args))
(defn- PlacementAllBinaryJ2METiledLayer/jnew_4 [& args] (JR/call jfile "../../../../org/allbinary/game/layer/PlacementAllBinaryJ2METiledLayer" "jnew_4" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))

# Java class GDTiledLayerFactory
(var jproto nil)
(var jnew_5 nil)
(var jm_getInstance nil)
(var jm_getMiniInstance nil)

    
(set jnew_5 (fn jnew_5 [_tileLayer _cellTypeIdToGeographicMapCellType _map _tileSetImage _debugColor]
    (var this (JR/constructorTable @{:jclass "GDTiledLayerFactory" :jname "org.allbinary.game.map.GDTiledLayerFactory" :f_tileLayer nil :f_map nil :f_tileSetImage nil :f_debugColor nil :f_useAsMiniAllBinaryTiledLayerLateInit nil} jproto))
    
    
    
    
    
        (set (this :f_tileLayer) _tileLayer)
        (set (this :f_map) _map)
        (set (this :f_tileSetImage) _tileSetImage)
        (set (this :f_debugColor) _debugColor)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _raceTrackInfo _raceTrackData]
        (set (this :f_useAsMiniAllBinaryTiledLayerLateInit) (PlacementAllBinaryJ2METiledLayer/jnew_4 (JR/invoke (SmallIntegerSingletonFactory/jm_getInstance) :jm_getAt (JR/i32 (- 1))) (TiledLayer/jnew_5 (JR/invoke (this :f_map) :jm_getWidth) (JR/invoke (this :f_map) :jm_getHeight) (this :f_tileSetImage) (JR/invoke (this :f_map) :jm_getTileWidth) (JR/invoke (this :f_map) :jm_getTileHeight)) (JR/invoke (this :f_tileLayer) :jm_getMapArray) (JR/invoke (this :f_debugColor) :jm_intValue)))
        (this :f_useAsMiniAllBinaryTiledLayerLateInit)))
    
(set jm_getMiniInstance (fn jm_getMiniInstance [this _raceTrackData]
        (this :f_useAsMiniAllBinaryTiledLayerLateInit)))

(set jproto @{:java-type "GDTiledLayerFactory" :java-interfaces ["AllBinaryTiledLayerFactoryInterface" ] :jm_getInstance jm_getInstance :types_jm_getInstance_2 ["Any" "RaceTrackInfo" "RaceTrackData" ]  :jm_getInstance_2 jm_getInstance :jm_getMiniInstance jm_getMiniInstance :types_jm_getMiniInstance_1 ["Any" "RaceTrackData" ]  :jm_getMiniInstance_1 jm_getMiniInstance})


