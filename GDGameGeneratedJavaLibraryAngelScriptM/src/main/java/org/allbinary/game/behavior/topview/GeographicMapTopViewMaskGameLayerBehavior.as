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

class GeographicMapTopViewMaskGameLayerBehavior : GeographicMapTopViewLayerBehavior
{
    LogUtil@ logUtil;
    GravityUtil@ gravityUtil_GeographicMapTopViewMaskGameLayerBehavior;
    MultiGeographicMapBehavior@ geographicMapBehavior_GeographicMapTopViewMaskGameLayerBehavior;
    BasicArrayList@ unsafeGeographicMapCellPositionList;
    BasicArrayList@ unsafePossibleGeographicMapCellPositionList;
    bool autoStepBlocks_GeographicMapTopViewMaskGameLayerBehavior;

    // Java field initializers run after the super constructor
    void jfields_GeographicMapTopViewMaskGameLayerBehavior()
    {
    @this.logUtil = LogUtil::getInstance();
    @this.gravityUtil_GeographicMapTopViewMaskGameLayerBehavior = GravityUtil::getInstance();
    @this.geographicMapBehavior_GeographicMapTopViewMaskGameLayerBehavior = MultiGeographicMapBehavior().jinit_MultiGeographicMapBehavior();
    @this.unsafeGeographicMapCellPositionList = BasicArrayListD().jinit_BasicArrayListD();
    @this.unsafePossibleGeographicMapCellPositionList = BasicArrayListD().jinit_BasicArrayListD();
    
    }
    

    GeographicMapTopViewMaskGameLayerBehavior@ jinit_GeographicMapTopViewMaskGameLayerBehavior(int maxGravityActionIndex, bool autoStepBlocks, int offsetY)
    {
        this.jinit_GeographicMapTopViewLayerBehavior(maxGravityActionIndex);
        this.jfields_GeographicMapTopViewMaskGameLayerBehavior();
        this.autoStepBlocks_GeographicMapTopViewMaskGameLayerBehavior = autoStepBlocks;
        return this;
    }
    

    void gravity(VelocityProperties@ velocityProperties, BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, GeographicMapCellPosition@ geographicMapCellPosition)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            this.geographicMapBehavior_GeographicMapTopViewMaskGameLayerBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                this.gravityUtil_GeographicMapTopViewMaskGameLayerBehavior.process(velocityProperties, this.gravityUtil_GeographicMapTopViewMaskGameLayerBehavior.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravity();
            } else {
            }
        }
    }
    

    BasicArrayList@ get(BasicGeographicMap@[]@ geographicMapInterfaceArray, BasicArrayList@ geographicMapCellPositionList, AllBinaryLayer@ layer, int x, int y)
    {
        GDCustomGameLayer@ customGameLayer = cast<GDCustomGameLayer>(layer);
        int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        Rectangle@ maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        GPoint@ maskPoint = maskRectangle.getPoint();
        ViewPositionBase@ viewPosition = customGameLayer.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        int xCellPosition = viewX + maskPoint.getX() + -x;
        int yCellPosition = viewY + maskPoint.getY() + -y;
        int x2CellPosition = viewX + maskPoint.getX() + -x + maskRectangle.getWidth();
        int y2CellPosition = viewY + maskPoint.getY() + -y + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList);
    }
    

    GeographicMapCellPosition@ getLeftPosition(BasicGeographicMap@[]@ geographicMapInterfaceArray, AllBinaryLayer@ layer)
    {
        GDCustomGameLayer@ customGameLayer = cast<GDCustomGameLayer>(layer);
        int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        Rectangle@ maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        GPoint@ maskPoint = maskRectangle.getPoint();
        ViewPositionBase@ viewPosition = customGameLayer.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        int xCellPosition = viewX + maskPoint.getX();
        int yCellPosition = viewY + maskPoint.getY() + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition@ getRightPosition(BasicGeographicMap@[]@ geographicMapInterfaceArray, AllBinaryLayer@ layer)
    {
        GDCustomGameLayer@ customGameLayer = cast<GDCustomGameLayer>(layer);
        int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        Rectangle@ maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        GPoint@ maskPoint = maskRectangle.getPoint();
        ViewPositionBase@ viewPosition = customGameLayer.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        int xCellPosition = viewX + maskPoint.getX() + maskRectangle.getWidth();
        int yCellPosition = viewY + maskPoint.getY() + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }
    

    GeographicMapCellPosition@ getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer, int x, int y)
    {
        BasicArrayList@ geographicMapCellPositionList = this.unsafeGeographicMapCellPositionList;
        this.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y);
        GeographicMapCellPosition@ geographicMapCellPosition = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        } else {
        }
        return geographicMapCellPosition;
    }
    

    GeographicMapCellPosition@ getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, BasicArrayList@ geographicMapCellPositionList, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer)
    {
        this.unsafePossibleGeographicMapCellPositionList.clear();
        if (geographicMapCellPositionList.size() > 0) {
            int size = geographicMapCellPositionList.size();
            for (int index = 0; index < size; index++) {
                GeographicMapCellPosition@ possibleStepGeographicMapCellPosition = cast<GeographicMapCellPosition>(geographicMapCellPositionList.get(index));
                AllBinaryTiledLayer@ tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer();
                if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                    this.geographicMapBehavior_GeographicMapTopViewMaskGameLayerBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                    bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    bool hasOffMap = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    if (hasSolidBlock || hasOffMap) {
                        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    } else {
                        this.unsafePossibleGeographicMapCellPositionList.add(possibleStepGeographicMapCellPosition);
                    }
                }
            }
            if (this.unsafePossibleGeographicMapCellPositionList.size() > 0) {
                return cast<GeographicMapCellPosition>(this.unsafePossibleGeographicMapCellPositionList.get(0));
            }
        } else {
        }
        return SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    void moveAndLand(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, GeographicMapCellPosition@ geographicMapCellPosition, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer, int x, int y)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            TopViewCharacterInterface@ topViewCharacterInterface = (cast<TopViewCharacterInterface>(layer));
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }
    

    bool move(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer, int x, int y)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    void left(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition@ possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior_GeographicMapTopViewMaskGameLayerBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            TopViewCharacterInterface@ topViewCharacterInterface = (cast<TopViewCharacterInterface>(layer));
            if (hasSolidBlock) {
                if (this.autoStepBlocks_GeographicMapTopViewMaskGameLayerBehavior) {
                    topViewCharacterInterface.leftp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                topViewCharacterInterface.leftp();
            }
        }
    }
    

    void right(BasicGeographicMap@[]@ geographicMapInterfaceArray, GeographicMapCellType@[]@ geographicMapCellTypeArray, VelocityProperties@ velocityProperties, AllBinaryLayer@ layer)
    {
        GeographicMapCellPosition@ geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition@ possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior_GeographicMapTopViewMaskGameLayerBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            TopViewCharacterInterface@ topViewCharacterInterface = (cast<TopViewCharacterInterface>(layer));
            if (hasSolidBlock) {
                if (this.autoStepBlocks_GeographicMapTopViewMaskGameLayerBehavior) {
                    topViewCharacterInterface.rightp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                topViewCharacterInterface.rightp();
            }
        }
    }
}

