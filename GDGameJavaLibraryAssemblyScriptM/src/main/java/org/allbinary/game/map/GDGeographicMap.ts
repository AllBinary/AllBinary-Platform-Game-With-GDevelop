/*
 * 
 *Copyright (c) 2006 All Binary 
 *All Rights Reserved. 
 *Don't Duplicate or Distributed. 
 *Trade Secret Information 
 *For Internal Use Only 
 *Confidential 
 *Unpublished 
 * 
 *Created By: Travis Berthelot 
 *Date: August 6, 2006 
 * 
 * 
 *Modified By         When       ? 
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.map
// import javax.microedition.lcdui.Image
// import javax.microedition.lcdui.game.TiledLayer
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.layer.AllBinaryJ2METiledLayer
// import org.allbinary.game.layer.AllBinaryTiledLayer
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
// import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
// import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
// import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
// import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory
// import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
// import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties
// import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
// import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.mapeditor.core.MapAnimation
// import org.mapeditor.core.Frame
// import org.mapeditor.core.Tile
// import org.mapeditor.core.TileLayer
// import org.mapeditor.core.TileSet
// import org.mapeditor.core.TiledMap

@global export class GDGeographicMap extends RaceTrackGeographicMap {

    jclassName(): string {
        return "org.allbinary.game.map.GDGeographicMap";
    }
    map: TiledMap | null = null;
    animationTileIndexArray: StaticArray<i32> | null = null;
    startTimeFrameArray: StaticArray<i64> | null = null;
    currentFrameArray: StaticArray<i32> | null = null;
    animationArray: StaticArray<MapAnimation | null> | null = null;

    jfields_GDGeographicMap(): void {
    
    
    
    
    
    }
    

    jinit_GDGeographicMap_10(tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface | null, tileLayer: TileLayer | null, cellTypeIdToGeographicMapCellType: StaticArray<i32> | null, map: TiledMap | null, tileSetImage: Image | null, geographicMapCellTypeFactory: GeographicMapCellTypeFactory | null, foregroundColor: BasicColor | null, backgroundColor: BasicColor | null, debugColor: BasicColor | null, customMapGeneratorBaseFactory: CustomMapGeneratorBaseFactory | null): GDGeographicMap {
        if (JThrowable.pending !== null) return this;
        super.jinit_RaceTrackGeographicMap_7(new RaceTrackInfo().jinit_RaceTrackInfo_8(jnp(SmallIntegerSingletonFactory.getInstance()).getAt(tileLayer!.getId()), JObject.jtoString(jnp(SmallIntegerSingletonFactory.getInstance()).getAt(tileLayer!.getId())), new RaceTrackFrictionProperties().jinit_RaceTrackFrictionProperties_2(0, 0), foregroundColor, backgroundColor, 0, 0, 0), new RaceTrackData().jinit_RaceTrackData_7(jnp(SmallIntegerSingletonFactory.getInstance()).getAt(0), map!.getTileWidth(), map!.getTileHeight(), map!.getTileWidth() / 4, map!.getTileHeight() / 4, cellTypeIdToGeographicMapCellType, tileLayer!.getMapArray()), tiledLayerFactoryInterface, new SimpleGeographicMapCellPositionFactory().jinit_SimpleGeographicMapCellPositionFactory_0(), new GeographicMapCellPositionBaseFactory().jinit_GeographicMapCellPositionBaseFactory_0(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory);
        this.jfields_GDGeographicMap(); if (JThrowable.pending !== null) return this;
        this.map = map;
        let tileList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        this.createAnimationTiles(tileList); if (JThrowable.pending !== null) return this;
        let size: i32 = tileList!.size(); if (JThrowable.pending !== null) return this;
        this.animationTileIndexArray = new StaticArray<i32>(size);
        this.startTimeFrameArray = new StaticArray<i64>(size);
        this.currentFrameArray = new StaticArray<i32>(size);
        this.animationArray = new StaticArray<MapAnimation | null>(size);
        this.setAnimations(tileList); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    getMap(): TiledMap | null {
        return this.map;
    }
    

    createAnimationTiles(tileList: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        let tileSetList: BasicArrayList | null = this.map!.getTileSets(); if (JThrowable.pending !== null) return;
        let size: i32 = tileSetList!.size(); if (JThrowable.pending !== null) return;
        if (size > 0) {
            let tileSet: TileSet | null = null;
            let tile: Tile | null = null;
            let animation: MapAnimation | null = null;
            let tileCount: i32 = 0;
            for (let index: i32 = 0; index < size; index++) {
                { const jt = changetype<TileSet | null>(tileSetList!.get(index)); if (JThrowable.pending !== null) return; tileSet = jt; }; if (JThrowable.pending !== null) return;
                { const jt = tileSet!.getTilecount(); if (JThrowable.pending !== null) return; tileCount = jt; }; if (JThrowable.pending !== null) return;
                for (let index2: i32 = 0; index2 < tileCount; index2++) {
                    { const jt = tileSet!.getTile(index2); if (JThrowable.pending !== null) return; tile = jt; }; if (JThrowable.pending !== null) return;
                    { const jt = tile!.getAnimation(); if (JThrowable.pending !== null) return; animation = jt; }; if (JThrowable.pending !== null) return;
                    if (animation != MapAnimation.NULL_ANIMATION) {
                        tileList!.add(tile); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setAnimations(tileList: BasicArrayList | null): void {
        if (JThrowable.pending !== null) return;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return;
        let openGLFeatureFactory: OpenGLFeatureFactory | null = OpenGLFeatureFactory.getInstance(); if (JThrowable.pending !== null) return;
        if (features!.isFeature(openGLFeatureFactory!.OPENGL_2D_AND_3D) || features!.isFeature(openGLFeatureFactory!.OPENGL_3D)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let size: i32 = tileList!.size(); if (JThrowable.pending !== null) return;
        let animationTileIndex: i32 = 0;
        let CREATING_ANIMATION_TILE: string | null = "Creating AnimationTile: ";
        let tile: Tile | null = null;
        let animation: MapAnimation | null = null;
        let allBinaryJ2METiledLayer: AllBinaryJ2METiledLayer | null = changetype<AllBinaryJ2METiledLayer | null>(this.getAllBinaryTiledLayer()); if (JThrowable.pending !== null) return;
        let tiledLayer: TiledLayer | null = allBinaryJ2METiledLayer!.getTiledLayer(); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size; index++) {
            { const jt = changetype<Tile | null>(tileList!.get(index)); if (JThrowable.pending !== null) return; tile = jt; }; if (JThrowable.pending !== null) return;
            { const jt = tiledLayer!.createAnimatedTile(tile!.getId()); if (JThrowable.pending !== null) return; animationTileIndex = jt; }; if (JThrowable.pending !== null) return;
            this.logUtil!.putF(jstr(CREATING_ANIMATION_TILE) + jstr(animationTileIndex), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return;
            { const jt = tile!.getAnimation(); if (JThrowable.pending !== null) return; JArrays.put(this.animationArray, index, (animation = jt)); }; if (JThrowable.pending !== null) return;
            JArrays.put(this.animationTileIndexArray, index, animationTileIndex); if (JThrowable.pending !== null) return;
            allBinaryJ2METiledLayer!.updateCells(jnp((changetype<TileLayer | null>(this.map!.getLayer(0)))).getMapArray(), jnp((changetype<Frame | null>(jnp(animation!.getFrame()).get(0)))).getTileid(), animationTileIndex); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    update(): void {
        if (JThrowable.pending !== null) return;
        let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) return;
        let openGLFeatureFactory: OpenGLFeatureFactory | null = OpenGLFeatureFactory.getInstance(); if (JThrowable.pending !== null) return;
        if (features!.isFeature(openGLFeatureFactory!.OPENGL_2D_AND_3D) || features!.isFeature(openGLFeatureFactory!.OPENGL_3D)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let startTime: i64 = jnp(GameTickTimeDelayHelperFactory.getInstance()).startTime; if (JThrowable.pending !== null) return;
        let size: i32 = this.animationArray!.length;
        let animation: MapAnimation | null = null;
        let frame: Frame | null = null;
        let tiledLayer: TiledLayer | null = jnp((changetype<AllBinaryJ2METiledLayer | null>(this.getAllBinaryTiledLayer()))).getTiledLayer(); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < size; index++) {
            animation = changetype<MapAnimation | null>(JArrays.get(this.animationArray, index)); if (JThrowable.pending !== null) return;
            { const jt = changetype<Frame | null>(jnp(animation!.getFrame()).get(JArrays.get(this.currentFrameArray, index))); if (JThrowable.pending !== null) return; frame = jt; }; if (JThrowable.pending !== null) return;
            if (startTime - JArrays.get(this.startTimeFrameArray, index) > frame!.getDuration()) { if (JThrowable.pending !== null) return;
                JArrays.put(this.startTimeFrameArray, index, startTime); if (JThrowable.pending !== null) return;
                tiledLayer!.setAnimatedTile(JArrays.get(this.animationTileIndexArray, index), frame!.getTileid()); if (JThrowable.pending !== null) return;
                if (JArrays.get(this.currentFrameArray, index) + 1 < jnp(animation!.getFrame()).size()) { if (JThrowable.pending !== null) return;
                    JArrays.at(this.currentFrameArray, index)[JArrays.ci]++; if (JThrowable.pending !== null) return;
                } else { if (JThrowable.pending !== null) return;
                    JArrays.put(this.currentFrameArray, index, 0); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        let allBinaryTiledLayer: AllBinaryTiledLayer | null = this.getAllBinaryTiledLayer(); if (JThrowable.pending !== null) return;
        let lastHeight: i32 = jnp(GameTickDisplayInfoSingleton.getInstance()).getLastHeight(); if (JThrowable.pending !== null) return;
        let y: i32 = -lastHeight + allBinaryTiledLayer!.getHeight(); if (JThrowable.pending !== null) return;
        allBinaryTiledLayer!.setPosition(0, -y, allBinaryTiledLayer!.getZP()); if (JThrowable.pending !== null) return;
    }
    

    getCellPositionAtXY(x: i32, y: i32): GeographicMapCellPosition | null {
        if (JThrowable.pending !== null) return null;
        let allBinaryTiledLayer: AllBinaryTiledLayer | null = this.getAllBinaryTiledLayer(); if (JThrowable.pending !== null) return null;
        return super.getCellPositionAtXY(x + allBinaryTiledLayer!.getXP(), y + allBinaryTiledLayer!.getYP());
    }
    

    getCellPositionAtXYNoThrow(x: i32, y: i32): GeographicMapCellPosition | null {
        if (JThrowable.pending !== null) return null;
        let allBinaryTiledLayer: AllBinaryTiledLayer | null = this.getAllBinaryTiledLayer(); if (JThrowable.pending !== null) return null;
        return super.getCellPositionAtXYNoThrow(x + allBinaryTiledLayer!.getXP(), y + allBinaryTiledLayer!.getYP());
    }
}

