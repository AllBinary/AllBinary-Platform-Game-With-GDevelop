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

class GDGameLayerManager : AllBinaryGameLayerManager, GeographicMapCompositeInterface
{
    BasicGeographicMap@[]@ geographicMapInterfaceArray_GDGameLayerManager;
    GeographicMapCellType@[]@ geographicMapCellTypeArray_GDGameLayerManager;
    int layout;

    // Java field initializers run after the super constructor
    void jfields_GDGameLayerManager()
    {
    @this.geographicMapInterfaceArray_GDGameLayerManager = BasicGeographicMap::NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
    @this.geographicMapCellTypeArray_GDGameLayerManager = GeographicMapCellType::NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
    this.layout = 0;
    }
    

    GDGameLayerManager@ jinit_GDGameLayerManager(BasicColor@ backgroundBasicColor, BasicColor@ foregroundBasicColor, GameInfo@ gameInfo)
    {
        this.jinit_AllBinaryGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo);
        this.jfields_GDGameLayerManager();
        return this;
    }
    

    void remove(AllBinaryLayer@ layerInterface)
    {
        if (layerInterface is null) {
            this.logUtil.putF("Remove: null", this, "remove");
            return;
        }
        AllBinaryGameLayerManager::remove(layerInterface);
    }
    

    BasicGeographicMap@[]@ getGeographicMapInterface()
    {
        return this.geographicMapInterfaceArray_GDGameLayerManager;
    }
    

    void setGeographicMapInterface(BasicGeographicMap@[]@ geographicMapInterfaceArray)
    {
        CommonStrings@ commonStrings = CommonStrings::getInstance();
        this.logUtil.putF(commonStrings.START + this.toString(), this, commonStrings.PROCESS);
        @this.geographicMapInterfaceArray_GDGameLayerManager = geographicMapInterfaceArray;
        @this.geographicMapCellTypeArray_GDGameLayerManager = array<GeographicMapCellType@>(int(this.geographicMapInterfaceArray_GDGameLayerManager.length()));
        GeographicMapEventHandler@ geographicMapEventHandler = GeographicMapEventHandler::getInstance();
        geographicMapEventHandler.fireEvent();
        geographicMapEventHandler.removeAllListeners();
    }
    

    GeographicMapCellType@[]@ geographicMapCellTypeArray()
    {
        return this.geographicMapCellTypeArray_GDGameLayerManager;
    }
}

namespace GDGameLayerManager
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        jcell_MAX_LEVEL = 7;
    }

    int jcell_MAX_LEVEL;
    int get_MAX_LEVEL() property { jclinit(); return jcell_MAX_LEVEL; }
    void set_MAX_LEVEL(int value) property { jclinit(); jcell_MAX_LEVEL = value; }
    int jpostAdd_MAX_LEVEL(int delta) { jclinit(); int old = jcell_MAX_LEVEL; jcell_MAX_LEVEL = int(old + delta); return old; }
}

