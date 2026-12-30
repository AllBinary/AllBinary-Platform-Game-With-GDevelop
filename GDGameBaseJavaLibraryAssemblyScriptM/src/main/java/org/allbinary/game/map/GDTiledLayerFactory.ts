/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.map
// import javax.microedition.lcdui.Image
// import javax.microedition.lcdui.game.TiledLayer
// import org.allbinary.game.layer.AllBinaryTiledLayer
// import org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
// import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
// import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
// import org.mapeditor.core.TileLayer
// import org.mapeditor.core.TiledMap

@global export class GDTiledLayerFactory extends JObject implements AllBinaryTiledLayerFactoryInterface {

    jclassName(): string {
        return "org.allbinary.game.map.GDTiledLayerFactory";
    }
    tileLayer: TileLayer | null = null;
    map: TiledMap | null = null;
    tileSetImage: Image | null = null;
    debugColor: BasicColor | null = null;
    useAsMiniAllBinaryTiledLayerLateInit: AllBinaryTiledLayer | null = null;

    jfields_GDTiledLayerFactory(): void {
    
    
    
    
    this.useAsMiniAllBinaryTiledLayerLateInit = null;
    }
    

    jinit_GDTiledLayerFactory_5(tileLayer: TileLayer | null, cellTypeIdToGeographicMapCellType: StaticArray<i32> | null, map: TiledMap | null, tileSetImage: Image | null, debugColor: BasicColor | null): GDTiledLayerFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDTiledLayerFactory();
        this.tileLayer = tileLayer;
        this.map = map;
        this.tileSetImage = tileSetImage;
        this.debugColor = debugColor;
        return this;
    }
    

    getInstance2(raceTrackInfo: RaceTrackInfo | null, raceTrackData: RaceTrackData | null): AllBinaryTiledLayer | null {
        if (JThrowable.pending !== null) return null;
        { const jt = new PlacementAllBinaryJ2METiledLayer().jinit_PlacementAllBinaryJ2METiledLayer_4(jnp(SmallIntegerSingletonFactory.getInstance()).getAt(-1), new TiledLayer().jinit_TiledLayer_5(this.map!.getWidth(), this.map!.getHeight(), this.tileSetImage, (<i32>((this.map!.getTileWidth()))), (<i32>((this.map!.getTileHeight())))), this.tileLayer!.getMapArray(), this.debugColor!.intValue()); if (JThrowable.pending !== null) return null; this.useAsMiniAllBinaryTiledLayerLateInit = jt; }; if (JThrowable.pending !== null) return null;
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }
    

    getMiniInstance(raceTrackData: RaceTrackData | null): AllBinaryTiledLayer | null {
        return this.useAsMiniAllBinaryTiledLayerLateInit;
    }
}

