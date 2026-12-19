/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./AllBinaryGameLayerManager" for AllBinaryGameLayerManager

class GDGameLayerManager is AllBinaryGameLayerManager {
  javaClassName { "org.allbinary.game.layer.GDGameLayerManager" }

    static MAX_LEVEL {
    if (__MAX_LEVEL_set == null) {
      __MAX_LEVEL_set = true
      __MAX_LEVEL = 7
    }
    return __MAX_LEVEL
  }
  static MAX_LEVEL=(value) {
    __MAX_LEVEL_set = true
    __MAX_LEVEL = value
  }
  geographicMapInterfaceArray { _geographicMapInterfaceArray }
  geographicMapInterfaceArray=(value) { _geographicMapInterfaceArray = value }
  geographicMapCellTypeArray { _geographicMapCellTypeArray }
  geographicMapCellTypeArray=(value) { _geographicMapCellTypeArray = value }
  layout { _layout }
  layout=(value) { _layout = value }

  initZeroes_GDGameLayerManager() {
    _geographicMapInterfaceArray = null
    _geographicMapCellTypeArray = null
    _layout = 0
  }
  initFields_GDGameLayerManager() {
        _geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
        _geographicMapCellTypeArray = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
        _layout = 0
  }
    
    construct new(backgroundBasicColor, foregroundBasicColor, gameInfo) {
    initZeroes_GDGameLayerManager()
        super(backgroundBasicColor, foregroundBasicColor, gameInfo)
        initFields_GDGameLayerManager()
    }
    

    remove(layerInterface) {
        if ((layerInterface == null)) {
            this.logUtil.putF("Remove: null", this, "remove")
            return
        }
        super.remove(layerInterface)
    }
    

    getGeographicMapInterface() {
        return _geographicMapInterfaceArray
    }
    

    setGeographicMapInterface(geographicMapInterfaceArray) {
        var commonStrings = CommonStrings.getInstance()
        this.logUtil.putF((commonStrings.START + this), this, commonStrings.PROCESS)
        _geographicMapInterfaceArray = geographicMapInterfaceArray
        _geographicMapCellTypeArray = List.filled(_geographicMapInterfaceArray.count, null)
        var geographicMapEventHandler = GeographicMapEventHandler.getInstance()
        geographicMapEventHandler.fireEvent()
        geographicMapEventHandler.removeAllListeners()
    }
    

    geographicMapCellTypeArray() {
        return _geographicMapCellTypeArray
    }
}

import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap" for BasicGeographicMap
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" for GeographicMapCellType
import "../../../../org/allbinary/media/graphics/geography/map/GeographicMapEventHandler" for GeographicMapEventHandler

