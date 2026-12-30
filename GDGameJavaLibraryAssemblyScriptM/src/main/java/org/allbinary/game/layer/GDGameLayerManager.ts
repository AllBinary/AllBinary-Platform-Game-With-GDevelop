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
// import org.allbinary.game.GameInfo
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.string.CommonStrings
// import org.allbinary.media.graphics.geography.map.BasicGeographicMap
// import org.allbinary.media.graphics.geography.map.GeographicMapCellType
// import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// import org.allbinary.media.graphics.geography.map.GeographicMapEventHandler

@global export class GDGameLayerManager extends AllBinaryGameLayerManager implements GeographicMapCompositeInterface {

    jclassName(): string {
        return "org.allbinary.game.layer.GDGameLayerManager";
    }
    @lazy static MAX_LEVEL: i32 = 7;
    geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null = null;
    geographicMapCellTypeArray_f: StaticArray<GeographicMapCellType | null> | null = null;
    layout: i32 = 0;

    jfields_GDGameLayerManager(): void {
    this.geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;
    this.geographicMapCellTypeArray_f = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
    this.layout = 0;
    }
    

    jinit_GDGameLayerManager_3(backgroundBasicColor: BasicColor | null, foregroundBasicColor: BasicColor | null, gameInfo: GameInfo | null): GDGameLayerManager {
        if (JThrowable.pending !== null) return this;
        super.jinit_AllBinaryGameLayerManager_3(backgroundBasicColor, foregroundBasicColor, gameInfo);
        this.jfields_GDGameLayerManager();
        return this;
    }
    

    remove(layerInterface: AllBinaryLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (layerInterface == null) {
            this.logUtil!.putF("Remove: null", this, "remove"); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        super.remove(layerInterface); if (JThrowable.pending !== null) return;
    }
    

    getGeographicMapInterface(): StaticArray<BasicGeographicMap | null> | null {
        return this.geographicMapInterfaceArray;
    }
    

    setGeographicMapInterface(geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null): void {
        if (JThrowable.pending !== null) return;
        let commonStrings: CommonStrings | null = CommonStrings.getInstance(); if (JThrowable.pending !== null) return;
        this.logUtil!.putF(commonStrings!.START + this, this, commonStrings!.PROCESS); if (JThrowable.pending !== null) return;
        this.geographicMapInterfaceArray = geographicMapInterfaceArray;
        this.geographicMapCellTypeArray_f = new StaticArray<GeographicMapCellType | null>(this.geographicMapInterfaceArray!.length);
        let geographicMapEventHandler: GeographicMapEventHandler | null = GeographicMapEventHandler.getInstance(); if (JThrowable.pending !== null) return;
        geographicMapEventHandler!.fireEvent(); if (JThrowable.pending !== null) return;
        geographicMapEventHandler!.removeAllListeners(); if (JThrowable.pending !== null) return;
    }
    

    geographicMapCellTypeArray(): StaticArray<GeographicMapCellType | null> | null {
        return this.geographicMapCellTypeArray_f;
    }
}

