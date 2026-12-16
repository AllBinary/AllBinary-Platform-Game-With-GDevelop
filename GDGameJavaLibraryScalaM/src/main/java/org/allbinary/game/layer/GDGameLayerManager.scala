/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import _root_.org.allbinary.game.GameInfo
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.layer.AllBinaryLayer
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.media.graphics.geography.map.BasicGeographicMap
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCellType
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapEventHandler

class GDGameLayerManager(param_backgroundBasicColor : BasicColor, param_foregroundBasicColor : BasicColor, param_gameInfo : GameInfo) extends AllBinaryGameLayerManager(param_backgroundBasicColor, param_foregroundBasicColor, param_gameInfo) with GeographicMapCompositeInterface {
    import _root_.org.allbinary.game.layer.GDGameLayerManager.{*}

    private var geographicMapInterfaceArray : Array[BasicGeographicMap] = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY

    private var geographicMapCellTypeArray_GDGameLayerManager : Array[GeographicMapCellType] = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY

    //private PlayerLayer playerLayer;
    var layout : Int = 0

    //Constructor
    {
        val backgroundBasicColor : BasicColor = param_backgroundBasicColor
        val foregroundBasicColor : BasicColor = param_foregroundBasicColor
        val gameInfo : GameInfo = param_gameInfo
    }

    override def remove(layerInterface : AllBinaryLayer) : Unit = {
        if (layerInterface == null) {
            this.logUtil.putF("Remove: null", this, "remove")
            return
        }
        super.remove(layerInterface)
    }

    override def getGeographicMapInterface() : Array[BasicGeographicMap] = {
        return this.geographicMapInterfaceArray
    }

    override def setGeographicMapInterface(geographicMapInterfaceArray : Array[BasicGeographicMap]) : Unit = {
        val commonStrings : CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF(commonStrings.START + this, this, commonStrings.PROCESS)
        this.geographicMapInterfaceArray = geographicMapInterfaceArray
        this.geographicMapCellTypeArray_GDGameLayerManager = new Array[GeographicMapCellType](this.geographicMapInterfaceArray.length)
        val geographicMapEventHandler : GeographicMapEventHandler = GeographicMapEventHandler.getInstance()
        geographicMapEventHandler.fireEvent()
        geographicMapEventHandler.removeAllListeners()
    }

    override def geographicMapCellTypeArray() : Array[GeographicMapCellType] = {
        return this.geographicMapCellTypeArray_GDGameLayerManager
    }

}

object GDGameLayerManager {
    export AllBinaryGameLayerManager.{*}
    //Integer.MAX_VALUE;
    var MAX_LEVEL : Int = 7

}


