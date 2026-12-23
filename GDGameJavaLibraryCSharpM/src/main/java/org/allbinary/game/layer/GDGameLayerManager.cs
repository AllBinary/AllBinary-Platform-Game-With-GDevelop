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

using System;
using System.Linq;
using GameInfo = org.allbinary.game.GameInfo;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using AllBinaryLayer = org.allbinary.layer.AllBinaryLayer;
using CommonStrings = org.allbinary.@string.CommonStrings;
using BasicGeographicMap = org.allbinary.media.graphics.geography.map.BasicGeographicMap;
using GeographicMapCellType = org.allbinary.media.graphics.geography.map.GeographicMapCellType;
using GeographicMapCompositeInterface = org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface;
using GeographicMapEventHandler = org.allbinary.media.graphics.geography.map.GeographicMapEventHandler;

namespace org.allbinary.game.layer;

public class GDGameLayerManager : AllBinaryGameLayerManager, GeographicMapCompositeInterface
{
    private BasicGeographicMap[] geographicMapInterfaceArray;
    private GeographicMapCellType[] geographicMapCellTypeArrayField;
    public static int MAX_LEVEL = 7;
    public int layout;
    public GDGameLayerManager(BasicColor backgroundBasicColor, BasicColor foregroundBasicColor, GameInfo gameInfo) : base(backgroundBasicColor, foregroundBasicColor, gameInfo)
    {
        this.geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
        this.geographicMapCellTypeArrayField = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
        this.layout = 0;
        // Constructor invocation emitted in the initializer.
    }

    // throws Exception
    public override void remove(AllBinaryLayer layerInterface)
    {
        if (layerInterface == null) {
            this.logUtil.putF("Remove: null", this, "remove");
            return;
        }
        base.remove(layerInterface);
    }

    public virtual BasicGeographicMap[] getGeographicMapInterface()
    {
        return this.geographicMapInterfaceArray;
    }

    public virtual void setGeographicMapInterface(BasicGeographicMap[] geographicMapInterfaceArray)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(JavaOps.plus(commonStrings.START, this), this, commonStrings.PROCESS);
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.geographicMapCellTypeArrayField = new GeographicMapCellType[this.geographicMapInterfaceArray.Length];
        GeographicMapEventHandler geographicMapEventHandler = GeographicMapEventHandler.getInstance();
        geographicMapEventHandler.fireEvent();
        geographicMapEventHandler.removeAllListeners();
    }

    public virtual GeographicMapCellType[] geographicMapCellTypeArray()
    {
        return this.geographicMapCellTypeArrayField;
    }

}

