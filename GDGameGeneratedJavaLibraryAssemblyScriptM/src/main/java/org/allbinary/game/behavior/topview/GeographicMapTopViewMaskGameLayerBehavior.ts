/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.behavior.topview
// import org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior
// import org.allbinary.game.layer.AllBinaryTiledLayer
// import org.allbinary.game.layer.GDCustomGameLayer
// import org.allbinary.game.physics.acceleration.GravityUtil
// import org.allbinary.game.physics.velocity.VelocityProperties
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.Rectangle
// import org.allbinary.layer.AllBinaryLayer
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.media.graphics.geography.map.BasicGeographicMap
// import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// import org.allbinary.media.graphics.geography.map.GeographicMapCellType
// import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.view.ViewPositionBase

@global export class GeographicMapTopViewMaskGameLayerBehavior extends GeographicMapTopViewLayerBehavior {

    jclassName(): string {
        return "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior";
    }
    logUtil: LogUtil | null = null;
    gravityUtil: GravityUtil | null = null;
    geographicMapBehavior: MultiGeographicMapBehavior | null = null;
    unsafeGeographicMapCellPositionList: BasicArrayList | null = null;
    unsafePossibleGeographicMapCellPositionList: BasicArrayList | null = null;
    autoStepBlocks: bool = false;

    jfields_GeographicMapTopViewMaskGameLayerBehavior(): void {
    this.logUtil = LogUtil.getInstance();
    this.gravityUtil = GravityUtil.getInstance();
    this.geographicMapBehavior = new MultiGeographicMapBehavior().jinit_MultiGeographicMapBehavior_0();
    this.unsafeGeographicMapCellPositionList = new BasicArrayListD().jinit_BasicArrayListD_0();
    this.unsafePossibleGeographicMapCellPositionList = new BasicArrayListD().jinit_BasicArrayListD_0();
    
    }
    

    jinit_GeographicMapTopViewMaskGameLayerBehavior_3(maxGravityActionIndex: i32, autoStepBlocks: bool, offsetY: i32): GeographicMapTopViewMaskGameLayerBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_GeographicMapTopViewLayerBehavior_1(maxGravityActionIndex);
        this.jfields_GeographicMapTopViewMaskGameLayerBehavior();
        this.autoStepBlocks = autoStepBlocks;
        return this;
    }
    

    gravity(velocityProperties: VelocityProperties | null, geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null, geographicMapCellTypeArray: StaticArray<GeographicMapCellType | null> | null, geographicMapCellPosition: GeographicMapCellPosition | null): void {
        if (JThrowable.pending !== null) return;
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            this.geographicMapBehavior!.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition); if (JThrowable.pending !== null) return;
            let hasSolidBlock: bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray); if (JThrowable.pending !== null) return;
            if (!hasSolidBlock) {
                this.gravityUtil!.process(velocityProperties, this.gravityUtil!.GAME_GRAVITY_VELOCITY); if (JThrowable.pending !== null) return;
                velocityProperties!.limitXYToForwardAndReverseMaxVelocity(); if (JThrowable.pending !== null) return;
                this.gravity(); if (JThrowable.pending !== null) return;
            } else {
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    get(geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null, geographicMapCellPositionList: BasicArrayList | null, layer: AllBinaryLayer | null, x: i32, y: i32): BasicArrayList | null {
        if (JThrowable.pending !== null) return null;
        let customGameLayer: GDCustomGameLayer | null = changetype<GDCustomGameLayer | null>(layer);
        let frame: i32 = jnp(customGameLayer!.getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) return null;
        let maskRectangle: Rectangle | null = JArrays.get(JArrays.get(customGameLayer!.rectangleArrayOfArrays, customGameLayer!.gdObject!.animation), frame); if (JThrowable.pending !== null) return null;
        let maskPoint: GPoint | null = maskRectangle!.getPoint(); if (JThrowable.pending !== null) return null;
        let viewPosition: ViewPositionBase | null = customGameLayer!.getViewPosition(); if (JThrowable.pending !== null) return null;
        let viewX: i32 = viewPosition!.getX(); if (JThrowable.pending !== null) return null;
        let viewY: i32 = viewPosition!.getY(); if (JThrowable.pending !== null) return null;
        let xCellPosition: i32 = viewX + maskPoint!.getX() + -x; if (JThrowable.pending !== null) return null;
        let yCellPosition: i32 = viewY + maskPoint!.getY() + -y; if (JThrowable.pending !== null) return null;
        let x2CellPosition: i32 = viewX + maskPoint!.getX() + -x + maskRectangle!.getWidth(); if (JThrowable.pending !== null) return null;
        let y2CellPosition: i32 = viewY + maskPoint!.getY() + -y + maskRectangle!.getHeight(); if (JThrowable.pending !== null) return null;
        return jnp(JArrays.get(geographicMapInterfaceArray, 0)).getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList);
    }
    

    getLeftPosition(geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null, layer: AllBinaryLayer | null): GeographicMapCellPosition | null {
        if (JThrowable.pending !== null) return null;
        let customGameLayer: GDCustomGameLayer | null = changetype<GDCustomGameLayer | null>(layer);
        let frame: i32 = jnp(customGameLayer!.getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) return null;
        let maskRectangle: Rectangle | null = JArrays.get(JArrays.get(customGameLayer!.rectangleArrayOfArrays, customGameLayer!.gdObject!.animation), frame); if (JThrowable.pending !== null) return null;
        let maskPoint: GPoint | null = maskRectangle!.getPoint(); if (JThrowable.pending !== null) return null;
        let viewPosition: ViewPositionBase | null = customGameLayer!.getViewPosition(); if (JThrowable.pending !== null) return null;
        let viewX: i32 = viewPosition!.getX(); if (JThrowable.pending !== null) return null;
        let viewY: i32 = viewPosition!.getY(); if (JThrowable.pending !== null) return null;
        let xCellPosition: i32 = viewX + maskPoint!.getX(); if (JThrowable.pending !== null) return null;
        let yCellPosition: i32 = viewY + maskPoint!.getY() + maskRectangle!.getHeight(); if (JThrowable.pending !== null) return null;
        return jnp(JArrays.get(geographicMapInterfaceArray, 0)).getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    getRightPosition(geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null, layer: AllBinaryLayer | null): GeographicMapCellPosition | null {
        if (JThrowable.pending !== null) return null;
        let customGameLayer: GDCustomGameLayer | null = changetype<GDCustomGameLayer | null>(layer);
        let frame: i32 = jnp(customGameLayer!.getIndexedAnimationInterface()).getFrame(); if (JThrowable.pending !== null) return null;
        let maskRectangle: Rectangle | null = JArrays.get(JArrays.get(customGameLayer!.rectangleArrayOfArrays, customGameLayer!.gdObject!.animation), frame); if (JThrowable.pending !== null) return null;
        let maskPoint: GPoint | null = maskRectangle!.getPoint(); if (JThrowable.pending !== null) return null;
        let viewPosition: ViewPositionBase | null = customGameLayer!.getViewPosition(); if (JThrowable.pending !== null) return null;
        let viewX: i32 = viewPosition!.getX(); if (JThrowable.pending !== null) return null;
        let viewY: i32 = viewPosition!.getY(); if (JThrowable.pending !== null) return null;
        let xCellPosition: i32 = viewX + maskPoint!.getX() + maskRectangle!.getWidth(); if (JThrowable.pending !== null) return null;
        let yCellPosition: i32 = viewY + maskPoint!.getY() + maskRectangle!.getHeight(); if (JThrowable.pending !== null) return null;
        return jnp(JArrays.get(geographicMapInterfaceArray, 0)).getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null, geographicMapCellTypeArray: StaticArray<GeographicMapCellType | null> | null, velocityProperties: VelocityProperties | null, layer: AllBinaryLayer | null, x: i32, y: i32): GeographicMapCellPosition | null {
        if (JThrowable.pending !== null) return null;
        let geographicMapCellPositionList: BasicArrayList | null = this.unsafeGeographicMapCellPositionList;
        this.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y); if (JThrowable.pending !== null) return null;
        let geographicMapCellPosition: GeographicMapCellPosition | null = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer); if (JThrowable.pending !== null) return null;
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        } else {
        }
        return geographicMapCellPosition;
    }
    

    getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null, geographicMapCellTypeArray: StaticArray<GeographicMapCellType | null> | null, geographicMapCellPositionList: BasicArrayList | null, velocityProperties: VelocityProperties | null, layer: AllBinaryLayer | null): GeographicMapCellPosition | null {
        if (JThrowable.pending !== null) return null;
        this.unsafePossibleGeographicMapCellPositionList!.clear(); if (JThrowable.pending !== null) return null;
        if (geographicMapCellPositionList!.size() > 0) { if (JThrowable.pending !== null) return null;
            let size: i32 = geographicMapCellPositionList!.size(); if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index < size; index++) {
                let possibleStepGeographicMapCellPosition: GeographicMapCellPosition | null = changetype<GeographicMapCellPosition | null>(geographicMapCellPositionList!.get(index)); if (JThrowable.pending !== null) return null;
                let tiledLayer: AllBinaryTiledLayer | null = jnp(JArrays.get(geographicMapInterfaceArray, 0)).getAllBinaryTiledLayer(); if (JThrowable.pending !== null) return null;
                if (possibleStepGeographicMapCellPosition!.getColumn() > 0 && possibleStepGeographicMapCellPosition!.getRow() > 0 && possibleStepGeographicMapCellPosition!.getColumn() < tiledLayer!.getColumns() && possibleStepGeographicMapCellPosition!.getRow() < tiledLayer!.getRows()) { if (JThrowable.pending !== null) return null;
                    this.geographicMapBehavior!.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition); if (JThrowable.pending !== null) return null;
                    let hasSolidBlock: bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray); if (JThrowable.pending !== null) return null;
                    let hasOffMap: bool = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray); if (JThrowable.pending !== null) return null;
                    if (hasSolidBlock || hasOffMap) {
                        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    } else {
                        this.unsafePossibleGeographicMapCellPositionList!.add(possibleStepGeographicMapCellPosition); if (JThrowable.pending !== null) return null;
                    } if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            if (this.unsafePossibleGeographicMapCellPositionList!.size() > 0) { if (JThrowable.pending !== null) return null;
                return changetype<GeographicMapCellPosition | null>(this.unsafePossibleGeographicMapCellPositionList!.get(0));
            } if (JThrowable.pending !== null) return null;
        } else { if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    moveAndLand(geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null, geographicMapCellTypeArray: StaticArray<GeographicMapCellType | null> | null, geographicMapCellPosition: GeographicMapCellPosition | null, velocityProperties: VelocityProperties | null, layer: AllBinaryLayer | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            let topViewCharacterInterface: TopViewCharacterInterface | null = (changetype<TopViewCharacterInterface | null>(layer));
            topViewCharacterInterface!.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y); if (JThrowable.pending !== null) return;
        } else {
        } if (JThrowable.pending !== null) return;
    }
    

    move(geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null, geographicMapCellTypeArray: StaticArray<GeographicMapCellType | null> | null, velocityProperties: VelocityProperties | null, layer: AllBinaryLayer | null, x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        let geographicMapCellPosition: GeographicMapCellPosition | null = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y); if (JThrowable.pending !== null) return false;
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y); if (JThrowable.pending !== null) return false;
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    left(geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null, geographicMapCellTypeArray: StaticArray<GeographicMapCellType | null> | null, velocityProperties: VelocityProperties | null, layer: AllBinaryLayer | null): void {
        if (JThrowable.pending !== null) return;
        let geographicMapCellPosition: GeographicMapCellPosition | null = this.getLeftPosition(geographicMapInterfaceArray, layer); if (JThrowable.pending !== null) return;
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            let possibleStepGeographicMapCellPosition: GeographicMapCellPosition | null = jnp(jnp(JArrays.get(geographicMapInterfaceArray, 0)).getGeographicMapCellPositionFactory()).getAt(geographicMapCellPosition!.getColumn(), geographicMapCellPosition!.getRow() - 1); if (JThrowable.pending !== null) return;
            this.geographicMapBehavior!.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition); if (JThrowable.pending !== null) return;
            let hasSolidBlock: bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray); if (JThrowable.pending !== null) return;
            let topViewCharacterInterface: TopViewCharacterInterface | null = (changetype<TopViewCharacterInterface | null>(layer));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface!.leftp(); if (JThrowable.pending !== null) return;
                } else {
                    jnp(velocityProperties!.getVelocityXBasicDecimalP()).setint(0); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else {
                topViewCharacterInterface!.leftp(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    right(geographicMapInterfaceArray: StaticArray<BasicGeographicMap | null> | null, geographicMapCellTypeArray: StaticArray<GeographicMapCellType | null> | null, velocityProperties: VelocityProperties | null, layer: AllBinaryLayer | null): void {
        if (JThrowable.pending !== null) return;
        let geographicMapCellPosition: GeographicMapCellPosition | null = this.getRightPosition(geographicMapInterfaceArray, layer); if (JThrowable.pending !== null) return;
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            let possibleStepGeographicMapCellPosition: GeographicMapCellPosition | null = jnp(jnp(JArrays.get(geographicMapInterfaceArray, 0)).getGeographicMapCellPositionFactory()).getAt(geographicMapCellPosition!.getColumn(), geographicMapCellPosition!.getRow() - 1); if (JThrowable.pending !== null) return;
            this.geographicMapBehavior!.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition); if (JThrowable.pending !== null) return;
            let hasSolidBlock: bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray); if (JThrowable.pending !== null) return;
            let topViewCharacterInterface: TopViewCharacterInterface | null = (changetype<TopViewCharacterInterface | null>(layer));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface!.rightp(); if (JThrowable.pending !== null) return;
                } else {
                    jnp(velocityProperties!.getVelocityXBasicDecimalP()).setint(0); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } else {
                topViewCharacterInterface!.rightp(); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

