/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.layer

import org.allbinary.layer.AllBinaryLayer
import org.allbinary.graphics.color.BasicColor
import org.allbinary.media.graphics.geography.map.BasicGeographicMap
import org.allbinary.string.CommonStrings
import org.allbinary.game.GameInfo
import org.allbinary.media.graphics.geography.map.GeographicMapCellType
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
import org.allbinary.media.graphics.geography.map.GeographicMapEventHandler
import org.allbinary.logic.communication.log.LogUtil

open class GDGameLayerManager : AllBinaryGameLayerManager, GeographicMapCompositeInterface {
    companion object {
        @JvmField var MAX_LEVEL: Int = 7

    }

    private var geographicMapInterfaceArray: Array<BasicGeographicMap?>? = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY

    private var geographicMapCellTypeArray: Array<GeographicMapCellType?>? = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY

    @JvmField var layout: Int = 0

    constructor(backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor, gameInfo: GameInfo) : super(backgroundBasicColor, foregroundBasicColor, gameInfo) {
    }

    public override fun remove(layerInterface: AllBinaryLayer) {
        if (layerInterface == null) {
            this.logUtil.putF("Remove: null", this, "remove")
            return
        }
        super.remove(layerInterface)
    }

    public override fun getGeographicMapInterface(): Array<BasicGeographicMap?> {
        return this.geographicMapInterfaceArray!!
    }

    public override fun setGeographicMapInterface(geographicMapInterfaceArray: Array<BasicGeographicMap?>) {
        val commonStrings: CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF(commonStrings.START + this, this, commonStrings.PROCESS)
        this.geographicMapInterfaceArray = geographicMapInterfaceArray
        this.geographicMapCellTypeArray = arrayOfNulls<GeographicMapCellType>(this.geographicMapInterfaceArray!!.size)
        val geographicMapEventHandler: GeographicMapEventHandler = GeographicMapEventHandler.getInstance()
        geographicMapEventHandler.fireEvent()
        geographicMapEventHandler.removeAllListeners()
    }

    public override fun geographicMapCellTypeArray(): Array<GeographicMapCellType?> {
        return this.geographicMapCellTypeArray!!
    }

}


