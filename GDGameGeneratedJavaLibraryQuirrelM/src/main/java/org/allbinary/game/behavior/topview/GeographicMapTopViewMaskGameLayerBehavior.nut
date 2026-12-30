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

::GeographicMapTopViewMaskGameLayerBehavior <- class(::GeographicMapTopViewLayerBehavior) {
    static jclassname = "GeographicMapTopViewMaskGameLayerBehavior";
    static jpackage = "org.allbinary.game.behavior.topview";
    static jinterfaces = " ";
    logUtil = null;
    gravityUtil = null;
    geographicMapBehavior = null;
    unsafeGeographicMapCellPositionList = null;
    unsafePossibleGeographicMapCellPositionList = null;
    autoStepBlocks = false;

    function initFields_GeographicMapTopViewMaskGameLayerBehavior() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.gravityUtil = ::GravityUtil.getInstance_0();
        this.geographicMapBehavior = ::MultiGeographicMapBehavior().jinit_MultiGeographicMapBehavior_0();
        this.unsafeGeographicMapCellPositionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.unsafePossibleGeographicMapCellPositionList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
    }
    

    function jinit_GeographicMapTopViewMaskGameLayerBehavior_3(maxGravityActionIndex, autoStepBlocks, offsetY) {
        ::GeographicMapTopViewLayerBehavior.jinit_GeographicMapTopViewLayerBehavior_1.call(this, maxGravityActionIndex);
        this.initFields_GeographicMapTopViewMaskGameLayerBehavior();
        this.autoStepBlocks = autoStepBlocks;
        return this;
    }
    

    function gravity_4(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            this.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            local hasSolidBlock = this.hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                this.gravityUtil.process_2(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity_0();
                this.gravity_0();
            } else {
            }
        }
    }
    

    function get_5(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y) {
        local customGameLayer = layer;
        local frame = customGameLayer.getIndexedAnimationInterface_0().getFrame_0();
        local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        local maskPoint = maskRectangle.getPoint_0();
        local viewPosition = customGameLayer.getViewPosition_0();
        local viewX = viewPosition.getX_0();
        local viewY = viewPosition.getY_0();
        local xCellPosition = ::jint(::jint(viewX + maskPoint.getX_0()) + ::jint(-x));
        local yCellPosition = ::jint(::jint(viewY + maskPoint.getY_0()) + ::jint(-y));
        local x2CellPosition = ::jint(::jint(::jint(viewX + maskPoint.getX_0()) + ::jint(-x)) + maskRectangle.getWidth_0());
        local y2CellPosition = ::jint(::jint(::jint(viewY + maskPoint.getY_0()) + ::jint(-y)) + maskRectangle.getHeight_0());
        return geographicMapInterfaceArray[0].getCellPositionAtNoThrow_5(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList);
    }
    

    function getLeftPosition_2(geographicMapInterfaceArray, layer) {
        local customGameLayer = layer;
        local frame = customGameLayer.getIndexedAnimationInterface_0().getFrame_0();
        local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        local maskPoint = maskRectangle.getPoint_0();
        local viewPosition = customGameLayer.getViewPosition_0();
        local viewX = viewPosition.getX_0();
        local viewY = viewPosition.getY_0();
        local xCellPosition = ::jint(viewX + maskPoint.getX_0());
        local yCellPosition = ::jint(::jint(viewY + maskPoint.getY_0()) + maskRectangle.getHeight_0());
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition);
    }
    

    function getRightPosition_2(geographicMapInterfaceArray, layer) {
        local customGameLayer = layer;
        local frame = customGameLayer.getIndexedAnimationInterface_0().getFrame_0();
        local maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        local maskPoint = maskRectangle.getPoint_0();
        local viewPosition = customGameLayer.getViewPosition_0();
        local viewX = viewPosition.getX_0();
        local viewY = viewPosition.getY_0();
        local xCellPosition = ::jint(::jint(viewX + maskPoint.getX_0()) + maskRectangle.getWidth_0());
        local yCellPosition = ::jint(::jint(viewY + maskPoint.getY_0()) + maskRectangle.getHeight_0());
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow_2(xCellPosition, yCellPosition);
    }
    

    function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        local geographicMapCellPositionList = this.unsafeGeographicMapCellPositionList;
        this.get_5(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y);
        local geographicMapCellPosition = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer);
        if ((geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
        } else {
        }
        return geographicMapCellPosition;
    }
    

    function getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer) {
        this.unsafePossibleGeographicMapCellPositionList.clear_0();
        if ((geographicMapCellPositionList.size_0() > 0)) {
            local size = geographicMapCellPositionList.size_0();
            for (local index = 0; (index < size); index++) {
                local possibleStepGeographicMapCellPosition = geographicMapCellPositionList.get_1(index);
                local tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer_0();
                if (((((possibleStepGeographicMapCellPosition.getColumn_0() > 0) && (possibleStepGeographicMapCellPosition.getRow_0() > 0)) && (possibleStepGeographicMapCellPosition.getColumn_0() < tiledLayer.getColumns_0())) && (possibleStepGeographicMapCellPosition.getRow_0() < tiledLayer.getRows_0()))) {
                    this.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                    local hasSolidBlock = this.hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    local hasOffMap = this.isOffMap_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    if ((hasSolidBlock || hasOffMap)) {
                        return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
                    } else {
                        this.unsafePossibleGeographicMapCellPositionList.add_1(possibleStepGeographicMapCellPosition);
                    }
                }
            }
            if ((this.unsafePossibleGeographicMapCellPositionList.size_0() > 0)) {
                return this.unsafePossibleGeographicMapCellPositionList.get_1(0);
            }
        } else {
        }
        return ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
    }
    

    function moveAndLand_7(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y) {
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            local topViewCharacterInterface = (layer);
            topViewCharacterInterface.terrainMove_4(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }
    

    function move_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        local geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand_7(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if ((geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            return false;
        } else {
            return true;
        }
    }
    

    function left_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
        local geographicMapCellPosition = this.getLeftPosition_2(geographicMapInterfaceArray, layer);
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            local possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2(geographicMapCellPosition.getColumn_0(), ::jint(geographicMapCellPosition.getRow_0() - 1));
            this.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            local hasSolidBlock = this.hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
            local topViewCharacterInterface = (layer);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface.leftp_0();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
                }
            } else {
                topViewCharacterInterface.leftp_0();
            }
        }
    }
    

    function right_4(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
        local geographicMapCellPosition = this.getRightPosition_2(geographicMapInterfaceArray, layer);
        if ((geographicMapCellPosition != ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            local possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory_0().getAt_2(geographicMapCellPosition.getColumn_0(), ::jint(geographicMapCellPosition.getRow_0() - 1));
            this.geographicMapBehavior.getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            local hasSolidBlock = this.hasSolidBlock_2(geographicMapInterfaceArray, geographicMapCellTypeArray);
            local topViewCharacterInterface = (layer);
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface.rightp_0();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0);
                }
            } else {
                topViewCharacterInterface.rightp_0();
            }
        }
    }
}


