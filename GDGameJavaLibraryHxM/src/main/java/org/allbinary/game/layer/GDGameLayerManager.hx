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
package org.allbinary.game.layer;

import org.allbinary.game.GameInfo;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.string.CommonStrings;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellType;
import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
import org.allbinary.media.graphics.geography.map.GeographicMapEventHandler;

class GDGameLayerManager extends AllBinaryGameLayerManager implements GeographicMapCompositeInterface {
    private var geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>;
    private var geographicMapCellTypeArrayField : haxe.ds.Vector<GeographicMapCellType>;
    public static var MAX_LEVEL : Int = 7;
    public var layout : Int;
    public function new(backgroundBasicColor : BasicColor, foregroundBasicColor : BasicColor, gameInfo : GameInfo) {
        super(backgroundBasicColor, foregroundBasicColor, gameInfo);
        this.geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
        this.geographicMapCellTypeArrayField = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
        this.layout = 0;
    }

    // throws Exception
    public override function remove(layerInterface : AllBinaryLayer) : Void {
        if (layerInterface == null) {
            this.logUtil.putF("Remove: null", this, "remove");
            return;
        }
        super.remove(layerInterface);
    }

    public function getGeographicMapInterface() : haxe.ds.Vector<BasicGeographicMap> {
        return this.geographicMapInterfaceArray;
    }

    public function setGeographicMapInterface(geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>) : Void {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START + this, this, commonStrings.PROCESS);
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.geographicMapCellTypeArrayField = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.geographicMapInterfaceArray.length) null]);
        final geographicMapEventHandler : GeographicMapEventHandler = GeographicMapEventHandler.getInstance();
        geographicMapEventHandler.fireEvent();
        geographicMapEventHandler.removeAllListeners();
    }

    public function geographicMapCellTypeArray() : haxe.ds.Vector<GeographicMapCellType> {
        return this.geographicMapCellTypeArrayField;
    }

}

