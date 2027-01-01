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
module org_allbinary_game_behavior_topview_GeographicMapTopViewMaskGameLayerBehavior;

import jall;
static import org_allbinary_media_graphics_geography_map_MultiGeographicMapBehavior;
static import org_allbinary_game_layer_AllBinaryTiledLayer;
static import org_allbinary_game_layer_GDCustomGameLayer;
static import org_allbinary_game_physics_acceleration_GravityUtil;
static import org_allbinary_game_physics_velocity_VelocityProperties;
static import org_allbinary_graphics_GPoint;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_media_graphics_geography_map_BasicGeographicMap;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellPosition;
static import org_allbinary_media_graphics_geography_map_GeographicMapCellType;
static import org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_view_ViewPositionBase;
static import org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior;
static import org_allbinary_game_behavior_topview_TopViewCharacterInterface;

class GeographicMapTopViewMaskGameLayerBehavior : org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior
{
    alias MultiGeographicMapBehavior = org_allbinary_media_graphics_geography_map_MultiGeographicMapBehavior.MultiGeographicMapBehavior;
    alias AllBinaryTiledLayer = org_allbinary_game_layer_AllBinaryTiledLayer.AllBinaryTiledLayer;
    alias GDCustomGameLayer = org_allbinary_game_layer_GDCustomGameLayer.GDCustomGameLayer;
    alias GravityUtil = org_allbinary_game_physics_acceleration_GravityUtil.GravityUtil;
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias BasicGeographicMap = org_allbinary_media_graphics_geography_map_BasicGeographicMap.BasicGeographicMap;
    alias GeographicMapCellPosition = org_allbinary_media_graphics_geography_map_GeographicMapCellPosition.GeographicMapCellPosition;
    alias GeographicMapCellType = org_allbinary_media_graphics_geography_map_GeographicMapCellType.GeographicMapCellType;
    alias SimpleGeographicMapCellPositionFactory = org_allbinary_media_graphics_geography_map_SimpleGeographicMapCellPositionFactory.SimpleGeographicMapCellPositionFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias ViewPositionBase = org_allbinary_view_ViewPositionBase.ViewPositionBase;
    alias GeographicMapTopViewLayerBehavior = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior;
    alias TopViewCharacterInterface = org_allbinary_game_behavior_topview_TopViewCharacterInterface.TopViewCharacterInterface;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private GravityUtil gravityUtil; alias gravityUtil_jfield = gravityUtil;
    private MultiGeographicMapBehavior geographicMapBehavior; alias geographicMapBehavior_jfield = geographicMapBehavior;
    BasicArrayList unsafeGeographicMapCellPositionList; alias unsafeGeographicMapCellPositionList_jfield = unsafeGeographicMapCellPositionList;
    BasicArrayList unsafePossibleGeographicMapCellPositionList; alias unsafePossibleGeographicMapCellPositionList_jfield = unsafePossibleGeographicMapCellPositionList;
    private bool autoStepBlocks; alias autoStepBlocks_jfield = autoStepBlocks;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GeographicMapTopViewMaskGameLayerBehavior()
{
    this.logUtil = LogUtil.getInstance();
    this.gravityUtil = GravityUtil.getInstance();
    this.geographicMapBehavior = new MultiGeographicMapBehavior();
    this.unsafeGeographicMapCellPositionList = new BasicArrayListD();
    this.unsafePossibleGeographicMapCellPositionList = new BasicArrayListD();
}
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "gravity") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "gravity").length > 0) alias gravity = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.gravity;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation").length > 0) alias getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap").length > 0) alias getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "moveAndLand") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "moveAndLand").length > 0) alias moveAndLand = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.moveAndLand;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "move") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "move").length > 0) alias move = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.move;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "left") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "left").length > 0) alias left = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.left;
    static if (__traits(hasMember, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "right") && __traits(getOverloads, org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior, "right").length > 0) alias right = org_allbinary_game_behavior_topview_GeographicMapTopViewLayerBehavior.GeographicMapTopViewLayerBehavior.right;
    

    this(int maxGravityActionIndex, bool autoStepBlocks, int offsetY)
    {
        super(maxGravityActionIndex);
        this.jfields_GeographicMapTopViewMaskGameLayerBehavior();
        this.autoStepBlocks = autoStepBlocks;
    }
    

    override void gravity(VelocityProperties velocityProperties, BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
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
    

    private BasicArrayList get(BasicGeographicMap[] geographicMapInterfaceArray, BasicArrayList geographicMapCellPositionList, AllBinaryLayer layer, int x, int y)
    {
        GDCustomGameLayer customGameLayer = jcast!(GDCustomGameLayer)(layer);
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
    

    private GeographicMapCellPosition getLeftPosition(BasicGeographicMap[] geographicMapInterfaceArray, AllBinaryLayer layer)
    {
        GDCustomGameLayer customGameLayer = jcast!(GDCustomGameLayer)(layer);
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
    

    private GeographicMapCellPosition getRightPosition(BasicGeographicMap[] geographicMapInterfaceArray, AllBinaryLayer layer)
    {
        GDCustomGameLayer customGameLayer = jcast!(GDCustomGameLayer)(layer);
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
    

    override GeographicMapCellPosition getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
    {
        BasicArrayList geographicMapCellPositionList = this.unsafeGeographicMapCellPositionList;
        this.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y);
        GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        } else {
        }
        return geographicMapCellPosition;
    }
    

    override GeographicMapCellPosition getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, BasicArrayList geographicMapCellPositionList, VelocityProperties velocityProperties, AllBinaryLayer layer)
    {
        this.unsafePossibleGeographicMapCellPositionList.clear();
        if (geographicMapCellPositionList.size() > 0) {
            int size = geographicMapCellPositionList.size();
            for (int index = 0; index < size; index++) {
                GeographicMapCellPosition possibleStepGeographicMapCellPosition = jcast!(GeographicMapCellPosition)(geographicMapCellPositionList.get(index));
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
                return jcast!(GeographicMapCellPosition)(this.unsafePossibleGeographicMapCellPositionList.get(0));
            }
        } else {
        }
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    

    override void moveAndLand(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
    {
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            TopViewCharacterInterface topViewCharacterInterface = (jcast!(TopViewCharacterInterface)(layer));
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }
    

    override bool move(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer, int x, int y)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false;
        } else {
            return true;
        }
        return false;
    }
    

    override void left(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            TopViewCharacterInterface topViewCharacterInterface = (jcast!(TopViewCharacterInterface)(layer));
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
    

    override void right(BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, VelocityProperties velocityProperties, AllBinaryLayer layer)
    {
        GeographicMapCellPosition geographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition !is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            GeographicMapCellPosition possibleStepGeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            TopViewCharacterInterface topViewCharacterInterface = (jcast!(TopViewCharacterInterface)(layer));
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

