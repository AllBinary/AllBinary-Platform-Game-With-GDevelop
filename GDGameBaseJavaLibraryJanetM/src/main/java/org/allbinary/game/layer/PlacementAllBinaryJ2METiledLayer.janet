# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(import ./AllBinaryJ2METiledLayer :as AllBinaryJ2METiledLayer)

# Java class PlacementAllBinaryJ2METiledLayer
(var jproto nil)
(var jnew_4 nil)
(var jm_setPosition nil)
(var jm_paint nil)
(var jm_paintPlacementDebug nil)

    
(set jnew_4 (fn jnew_4 [_dataId _tiledLayer _i_Map2DArray _debugColor]
    (var this (JR/constructorTable @{:jclass "PlacementAllBinaryJ2METiledLayer" :jname "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer" :f_colorArray nil} jproto))
        (JR/initReceiver this AllBinaryJ2METiledLayer/jproto AllBinaryJ2METiledLayer/jnew_4 _dataId _tiledLayer _i_Map2DArray _debugColor)
    (put this :f_colorArray @[(JR/invoke ((BasicColorFactory/jm_getInstance) :f_RED) :jm_intValue) (JR/invoke ((BasicColorFactory/jm_getInstance) :f_GREEN) :jm_intValue) (JR/invoke ((BasicColorFactory/jm_getInstance) :f_YELLOW) :jm_intValue) (JR/invoke ((BasicColorFactory/jm_getInstance) :f_BLUE) :jm_intValue)])
    this))
    
(set jm_setPosition (fn jm_setPosition [this _x _y _z]
        (JR/invokeFrom AllBinaryJ2METiledLayer/jproto this :jm_setPosition _x _y _z)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invokeFrom AllBinaryJ2METiledLayer/jproto this :jm_paint _graphics)))
    
(set jm_paintPlacementDebug (fn jm_paintPlacementDebug [this _graphics]
    nil))

(set jproto (table/setproto @{:java-type "PlacementAllBinaryJ2METiledLayer" :java-interfaces [] :jm_setPosition jm_setPosition :jm_setPosition_3 jm_setPosition :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintPlacementDebug jm_paintPlacementDebug :types_jm_paintPlacementDebug_1 ["Any" "Graphics" ]  :jm_paintPlacementDebug_1 jm_paintPlacementDebug} AllBinaryJ2METiledLayer/jproto))


