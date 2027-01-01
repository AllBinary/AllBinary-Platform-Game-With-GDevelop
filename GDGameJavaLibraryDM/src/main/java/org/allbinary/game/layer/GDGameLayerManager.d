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
module org_allbinary_game_layer_GDGameLayerManager;

import jall;
static import org_allbinary_game_GameInfo;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface;
static import org_allbinary_media_graphics_geography_map_GeographicMapEventHandler;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;

class GDGameLayerManager : org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager, org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface
{
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias GeographicMapCompositeInterface = org_allbinary_media_graphics_geography_map_GeographicMapCompositeInterface.GeographicMapCompositeInterface;
    alias GeographicMapEventHandler = org_allbinary_media_graphics_geography_map_GeographicMapEventHandler.GeographicMapEventHandler;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    private BasicGeographicMap[] geographicMapInterfaceArray; alias geographicMapInterfaceArray_jfield = geographicMapInterfaceArray;
    private GeographicMapCellType[] geographicMapCellTypeArray_jfield;
    int layout = 0; alias layout_jfield = layout;
    private static __gshared int jcell_MAX_LEVEL;
    static ref int MAX_LEVEL() { jclinit(); return jcell_MAX_LEVEL; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_MAX_LEVEL = 7;
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameLayerManager()
{
    this.geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
    this.geographicMapCellTypeArray_jfield = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
}
    static if (__traits(hasMember, org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager, "remove") && __traits(getOverloads, org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager, "remove").length > 0) alias remove = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager.remove;
    

    this(BasicColor backgroundBasicColor, BasicColor foregroundBasicColor, GameInfo gameInfo)
    {
        super(backgroundBasicColor, foregroundBasicColor, gameInfo);
        this.jfields_GDGameLayerManager();
    }
    

    override void remove(AllBinaryLayer layerInterface)
    {
        if (layerInterface is null) {
            this.logUtil.putF("Remove: null", this, "remove");
            return;
        }
        super.remove(layerInterface);
    }
    

    BasicGeographicMap[] getGeographicMapInterface()
    {
        return this.geographicMapInterfaceArray;
    }
    

    void setGeographicMapInterface(BasicGeographicMap[] geographicMapInterfaceArray)
    {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(jnonNull(jstr(commonStrings.START) ~ jstr(this)), this, commonStrings.PROCESS);
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.geographicMapCellTypeArray_jfield = jnewArray!(GeographicMapCellType[])(cast(int) this.geographicMapInterfaceArray.length);
        GeographicMapEventHandler geographicMapEventHandler = GeographicMapEventHandler.getInstance();
        geographicMapEventHandler.fireEvent();
        geographicMapEventHandler.removeAllListeners();
    }
    

    GeographicMapCellType[] geographicMapCellTypeArray()
    {
        return this.geographicMapCellTypeArray_jfield;
    }
}

