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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicGeographicMap/jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" "jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY" args))
(defn- GeographicMapCellType/jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY" args))
(defn- GeographicMapEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/GeographicMapEventHandler" "jm_getInstance" args))
(import ./AllBinaryGameLayerManager :as AllBinaryGameLayerManager)

# Java class GDGameLayerManager
(var jproto nil)
(var jcell_MAX_LEVEL :jnone)
(var jstatic_MAX_LEVEL nil)
(var jsetstatic_MAX_LEVEL nil)
(var jnew_3 nil)
(var jm_remove nil)
(var jm_getGeographicMapInterface nil)
(var jm_setGeographicMapInterface nil)
(var jm_geographicMapCellTypeArray nil)

(set jstatic_MAX_LEVEL (fn jstatic_MAX_LEVEL []
  (when (= jcell_MAX_LEVEL :jnone) (set jcell_MAX_LEVEL 7))
  jcell_MAX_LEVEL))
(set jsetstatic_MAX_LEVEL (fn jsetstatic_MAX_LEVEL [value] (set jcell_MAX_LEVEL value)))

    
(set jnew_3 (fn jnew_3 [_backgroundBasicColor _foregroundBasicColor _gameInfo]
    (var this (JR/constructorTable @{:jclass "GDGameLayerManager" :jname "org.allbinary.game.layer.GDGameLayerManager" :f_geographicMapInterfaceArray nil :f_geographicMapCellTypeArray nil :f_layout 0} jproto))
        (JR/initReceiver this AllBinaryGameLayerManager/jproto AllBinaryGameLayerManager/jnew_3 _backgroundBasicColor _foregroundBasicColor _gameInfo)
    (put this :f_geographicMapInterfaceArray (BasicGeographicMap/jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY))
    (put this :f_geographicMapCellTypeArray (GeographicMapCellType/jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY))
    (put this :f_layout 0)
    this))
    
(set jm_remove (fn jm_remove [this _layerInterface]
        (if (nil? _layerInterface)
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "Remove: null" this "remove")
            (break)))
        (JR/invokeFrom AllBinaryGameLayerManager/jproto this :jm_remove _layerInterface)))
    
(set jm_getGeographicMapInterface (fn jm_getGeographicMapInterface [this]
        (this :f_geographicMapInterfaceArray)))
    
(set jm_setGeographicMapInterface (fn jm_setGeographicMapInterface [this _geographicMapInterfaceArray]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/add (_commonStrings :f_START) this true) this (_commonStrings :f_PROCESS))
        (set (this :f_geographicMapInterfaceArray) _geographicMapInterfaceArray)
        (set (this :f_geographicMapCellTypeArray) (array/new-filled (length (this :f_geographicMapInterfaceArray)) nil))
        (var _geographicMapEventHandler (GeographicMapEventHandler/jm_getInstance))
        (JR/invoke _geographicMapEventHandler :jm_fireEvent)
        (JR/invoke _geographicMapEventHandler :jm_removeAllListeners)))
    
(set jm_geographicMapCellTypeArray (fn jm_geographicMapCellTypeArray [this]
        (this :f_geographicMapCellTypeArray)))

(set jproto (table/setproto @{:java-type "GDGameLayerManager" :java-interfaces ["GeographicMapCompositeInterface" ] :jm_remove jm_remove :types_jm_remove_1 ["Any" "AllBinaryLayer" ]  :jm_remove_1 jm_remove :jm_getGeographicMapInterface jm_getGeographicMapInterface :jm_getGeographicMapInterface_0 jm_getGeographicMapInterface :jm_setGeographicMapInterface jm_setGeographicMapInterface :jm_setGeographicMapInterface_1 jm_setGeographicMapInterface :jm_geographicMapCellTypeArray jm_geographicMapCellTypeArray :jm_geographicMapCellTypeArray_0 jm_geographicMapCellTypeArray} AllBinaryGameLayerManager/jproto))


