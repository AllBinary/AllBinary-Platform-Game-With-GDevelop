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

using System;
using System.Linq;
using MultiGeographicMapBehavior = org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior;
using AllBinaryTiledLayer = org.allbinary.game.layer.AllBinaryTiledLayer;
using GDCustomGameLayer = org.allbinary.game.layer.GDCustomGameLayer;
using GravityUtil = org.allbinary.game.physics.acceleration.GravityUtil;
using VelocityProperties = org.allbinary.game.physics.velocity.VelocityProperties;
using GPoint = org.allbinary.graphics.GPoint;
using Rectangle = org.allbinary.graphics.Rectangle;
using AllBinaryLayer = org.allbinary.layer.AllBinaryLayer;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using BasicGeographicMap = org.allbinary.media.graphics.geography.map.BasicGeographicMap;
using GeographicMapCellPosition = org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
using GeographicMapCellType = org.allbinary.media.graphics.geography.map.GeographicMapCellType;
using SimpleGeographicMapCellPositionFactory = org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
using ViewPositionBase = org.allbinary.view.ViewPositionBase;

namespace org.allbinary.game.behavior.topview;

public class GeographicMapTopViewMaskGameLayerBehavior : GeographicMapTopViewLayerBehavior
{
    public readonly LogUtil logUtil = LogUtil.getInstance();
    private readonly GravityUtil gravityUtil = GravityUtil.getInstance();
    private readonly MultiGeographicMapBehavior geographicMapBehavior = new MultiGeographicMapBehavior();
    public readonly BasicArrayList unsafeGeographicMapCellPositionList = new BasicArrayListD();
    public readonly BasicArrayList unsafePossibleGeographicMapCellPositionList = new BasicArrayListD();
    private readonly bool autoStepBlocks;
    public GeographicMapTopViewMaskGameLayerBehavior(int maxGravityActionIndex, bool autoStepBlocks, int offsetY) : base(maxGravityActionIndex)
    {
        // Constructor invocation emitted in the initializer.
        this.autoStepBlocks = autoStepBlocks;
    }

    // throws Exception
    public override void gravity(VelocityProperties velocityProperties, BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
    {
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                this.gravityUtil.process(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravity();
            } else {
            }
        }
    }

    // throws Exception
    private BasicArrayList get(BasicGeographicMap[] geographicMapInterfaceArray, BasicArrayList geographicMapCellPositionList, AllBinaryLayer layer, int x, int y)
    {
        GDCustomGameLayer customGameLayer = ((GDCustomGameLayer) layer);
        int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        Rectangle maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        GPoint maskPoint = maskRectangle.getPoint();
        ViewPositionBase viewPosition = customGameLayer.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        int xCellPosition = viewX + maskPoint.getX() + -x;
        int yCellPosition = viewY + maskPoint.getY() + -y;
        int x2CellPosition = viewX + maskPoint.getX() + -x + maskRectangle.getWidth();
        int y2CellPosition = viewY + maskPoint.getY() + -y + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList);
    }

    // throws Exception
    private GeographicMapCellPosition getLeftPosition(BasicGeographicMap[] geographicMapInterfaceArray, AllBinaryLayer layer)
    {
        GDCustomGameLayer customGameLayer = ((GDCustomGameLayer) layer);
        int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        Rectangle maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        GPoint maskPoint = maskRectangle.getPoint();
        ViewPositionBase viewPosition = customGameLayer.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        int xCellPosition = viewX + maskPoint.getX();
        int yCellPosition = viewY + maskPoint.getY() + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }

    // throws Exception
    private GeographicMapCellPosition getRightPosition(BasicGeographicMap[] geographicMapInterfaceArray, AllBinaryLayer layer)
    {
        GDCustomGameLayer customGameLayer = ((GDCustomGameLayer) layer);
        int frame = customGameLayer.getIndexedAnimationInterface().getFrame();
        Rectangle maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        GPoint maskPoint = maskRectangle.getPoint();
        ViewPositionBase viewPosition = customGameLayer.getViewPosition();
        int viewX = viewPosition.getX();
        int viewY = viewPosition.getY();
        int xCellPosition = viewX + maskPoint.getX() + maskRectangle.getWidth();
        int yCellPosition = viewY + maskPoint.getY() + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }

    // throws Exception
    public override GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
    {
        BasicArrayList geographicMapCellPositionList = this.unsafeGeographicMapCellPositionList;
        this.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y);
        GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer);
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        } else {
        }
        return geographicMapCellPosition;
    }

    // throws Exception
    public override GeographicMapCellPosition getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, BasicArrayList geographicMapCellPositionList, VelocityProperties velocityProperties, AllBinaryLayer layer)
    {
        this.unsafePossibleGeographicMapCellPositionList.clear();
        if (geographicMapCellPositionList.size() > 0) {
            int size = geographicMapCellPositionList.size();
            for (int index = 0; index < size; index++) {
                GeographicMapCellPosition possibleStepGeographicMapCellPosition = ((GeographicMapCellPosition) geographicMapCellPositionList.get(index));
                AllBinaryTiledLayer tiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer();
                if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                    this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                    bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    bool hasOffMap = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    if (hasSolidBlock || hasOffMap) {
                        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    } else {
                        this.unsafePossibleGeographicMapCellPositionList.add(possibleStepGeographicMapCellPosition);
                    }
                }
            }
            if (this.unsafePossibleGeographicMapCellPositionList.size() > 0) {
                return ((GeographicMapCellPosition) this.unsafePossibleGeographicMapCellPositionList.get(0));
            }
        } else {
        }
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }

    // throws Exception
    public override void moveAndLand(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
    {
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            TopViewCharacterInterface topViewCharacterInterface = (((TopViewCharacterInterface) layer));
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }

    // throws Exception
    public override bool move(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false;
        } else {
            return true;
        }
    }

    // throws Exception
    public override void left(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            TopViewCharacterInterface topViewCharacterInterface = (((TopViewCharacterInterface) layer));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface.leftp();
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0);
                }
            } else {
                topViewCharacterInterface.leftp();
            }
        }
    }

    // throws Exception
    public override void right(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            TopViewCharacterInterface topViewCharacterInterface = (((TopViewCharacterInterface) layer));
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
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

