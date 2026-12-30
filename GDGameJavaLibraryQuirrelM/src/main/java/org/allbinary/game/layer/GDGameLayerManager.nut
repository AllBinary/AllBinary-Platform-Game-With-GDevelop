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

::GDGameLayerManager <- class(::AllBinaryGameLayerManager) {
    static jclassname = "GDGameLayerManager";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " GeographicMapCompositeInterface ";
    geographicMapInterfaceArray = null;
    geographicMapCellTypeArray = null;
    layout = 0;

    function initFields_GDGameLayerManager() {
        this.geographicMapInterfaceArray = ::BasicGeographicMap.staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY();
        this.geographicMapCellTypeArray = ::GeographicMapCellType.staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY();
        this.layout = 0;
    }
    function staticGet_MAX_LEVEL() {
        if (!("GDGameLayerManager.MAX_LEVEL" in ::jstatic)) {
            ::jstatic["GDGameLayerManager.MAX_LEVEL"] <- 0;
            ::jstatic["GDGameLayerManager.MAX_LEVEL"] <- 7;
        }
        return ::jstatic["GDGameLayerManager.MAX_LEVEL"];
    }
    function staticSet_MAX_LEVEL(value) {
        ::jstatic["GDGameLayerManager.MAX_LEVEL"] <- value;
        return value;
    };
    

    function jinit_GDGameLayerManager_3(backgroundBasicColor, foregroundBasicColor, gameInfo) {
        ::AllBinaryGameLayerManager.jinit_AllBinaryGameLayerManager_3.call(this, backgroundBasicColor, foregroundBasicColor, gameInfo);
        this.initFields_GDGameLayerManager();
        return this;
    }
    

    function remove_1(layerInterface) {
        if ((layerInterface == null)) {
            this.logUtil.putF_3("Remove: null", this, "remove");
            return;
        }
        ::AllBinaryGameLayerManager.remove_1.call(this, layerInterface);
    }
    

    function getGeographicMapInterface_0() {
        return this.geographicMapInterfaceArray;
    }
    

    function setGeographicMapInterface_1(geographicMapInterfaceArray) {
        local commonStrings = ::CommonStrings.getInstance_0();
        this.logUtil.putF_3((commonStrings.START + ::jstr(this)), this, commonStrings.PROCESS);
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.geographicMapCellTypeArray = ::jnewarray(this.geographicMapInterfaceArray.len(), null);
        local geographicMapEventHandler = ::GeographicMapEventHandler.getInstance_0();
        geographicMapEventHandler.fireEvent_0();
        geographicMapEventHandler.removeAllListeners_0();
    }
    

    function geographicMapCellTypeArray_0() {
        return this.geographicMapCellTypeArray;
    }
}


