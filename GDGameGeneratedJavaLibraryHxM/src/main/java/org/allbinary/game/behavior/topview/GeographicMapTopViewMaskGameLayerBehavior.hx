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
package org.allbinary.game.behavior.topview;

import org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.game.layer.GDCustomGameLayer;
import org.allbinary.game.physics.acceleration.GravityUtil;
import org.allbinary.game.physics.velocity.VelocityProperties;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.Rectangle;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.graphics.geography.map.BasicGeographicMap;
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition;
import org.allbinary.media.graphics.geography.map.GeographicMapCellType;
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.view.ViewPositionBase;

class GeographicMapTopViewMaskGameLayerBehavior extends GeographicMapTopViewLayerBehavior {
    public final logUtil : LogUtil;
    private final gravityUtil : GravityUtil;
    private final geographicMapBehavior : MultiGeographicMapBehavior;
    public final unsafeGeographicMapCellPositionList : BasicArrayList;
    public final unsafePossibleGeographicMapCellPositionList : BasicArrayList;
    private final autoStepBlocks : Bool;
    public function new(maxGravityActionIndex : Int, autoStepBlocks : Bool, offsetY : Int) {
        super(maxGravityActionIndex);
        this.logUtil = LogUtil.getInstance();
        this.gravityUtil = GravityUtil.getInstance();
        this.geographicMapBehavior = new MultiGeographicMapBehavior();
        this.unsafeGeographicMapCellPositionList = new BasicArrayListD();
        this.unsafePossibleGeographicMapCellPositionList = new BasicArrayListD();
        this.autoStepBlocks = autoStepBlocks;
    }

    // throws Exception
    public override function gravity_VelocityProperties_BasicGeographicMapArray_GeographicMapCellTypeArray_GeographicMapCellPosition(velocityProperties : VelocityProperties, geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>, geographicMapCellTypeArray : haxe.ds.Vector<GeographicMapCellType>, geographicMapCellPosition : GeographicMapCellPosition) : Void {
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition);
            final hasSolidBlock : Bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!hasSolidBlock) {
                this.gravityUtil.process(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY);
                velocityProperties.limitXYToForwardAndReverseMaxVelocity();
                this.gravity();
            } else {
            }
        }
    }

    // throws Exception
    private function get(geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>, geographicMapCellPositionList : BasicArrayList, layer : AllBinaryLayer, x : Int, y : Int) : BasicArrayList {
        final customGameLayer : GDCustomGameLayer = (cast layer : GDCustomGameLayer);
        final frame : Int = customGameLayer.getIndexedAnimationInterface().getFrame();
        final maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        final maskPoint : GPoint = maskRectangle.getPoint();
        final viewPosition : ViewPositionBase = customGameLayer.getViewPosition();
        final viewX : Int = viewPosition.getX();
        final viewY : Int = viewPosition.getY();
        final xCellPosition : Int = viewX + maskPoint.getX() + -x;
        final yCellPosition : Int = viewY + maskPoint.getY() + -y;
        final x2CellPosition : Int = viewX + maskPoint.getX() + -x + maskRectangle.getWidth();
        final y2CellPosition : Int = viewY + maskPoint.getY() + -y + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList);
    }

    // throws Exception
    private function getLeftPosition(geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>, layer : AllBinaryLayer) : GeographicMapCellPosition {
        final customGameLayer : GDCustomGameLayer = (cast layer : GDCustomGameLayer);
        final frame : Int = customGameLayer.getIndexedAnimationInterface().getFrame();
        final maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        final maskPoint : GPoint = maskRectangle.getPoint();
        final viewPosition : ViewPositionBase = customGameLayer.getViewPosition();
        final viewX : Int = viewPosition.getX();
        final viewY : Int = viewPosition.getY();
        final xCellPosition : Int = viewX + maskPoint.getX();
        final yCellPosition : Int = viewY + maskPoint.getY() + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }

    // throws Exception
    private function getRightPosition(geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>, layer : AllBinaryLayer) : GeographicMapCellPosition {
        final customGameLayer : GDCustomGameLayer = (cast layer : GDCustomGameLayer);
        final frame : Int = customGameLayer.getIndexedAnimationInterface().getFrame();
        final maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame];
        final maskPoint : GPoint = maskRectangle.getPoint();
        final viewPosition : ViewPositionBase = customGameLayer.getViewPosition();
        final viewX : Int = viewPosition.getX();
        final viewY : Int = viewPosition.getY();
        final xCellPosition : Int = viewX + maskPoint.getX() + maskRectangle.getWidth();
        final yCellPosition : Int = viewY + maskPoint.getY() + maskRectangle.getHeight();
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition);
    }

    // throws Exception
    public override function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>, geographicMapCellTypeArray : haxe.ds.Vector<GeographicMapCellType>, velocityProperties : VelocityProperties, layer : AllBinaryLayer, x : Int, y : Int) : GeographicMapCellPosition {
        final geographicMapCellPositionList : BasicArrayList = this.unsafeGeographicMapCellPositionList;
        this.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y);
        final geographicMapCellPosition : GeographicMapCellPosition = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer);
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        } else {
        }
        return geographicMapCellPosition;
    }

    // throws Exception
    public override function getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>, geographicMapCellTypeArray : haxe.ds.Vector<GeographicMapCellType>, geographicMapCellPositionList : BasicArrayList, velocityProperties : VelocityProperties, layer : AllBinaryLayer) : GeographicMapCellPosition {
        this.unsafePossibleGeographicMapCellPositionList.clear();
        if (geographicMapCellPositionList.size() > 0) {
            final size : Int = geographicMapCellPositionList.size();
            for (index in 0...size) {
                final possibleStepGeographicMapCellPosition : GeographicMapCellPosition = (cast geographicMapCellPositionList.get(index) : GeographicMapCellPosition);
                final tiledLayer : AllBinaryTiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer();
                if (possibleStepGeographicMapCellPosition.getColumn() > 0 && possibleStepGeographicMapCellPosition.getRow() > 0 && possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() && possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) {
                    this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
                    final hasSolidBlock : Bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    final hasOffMap : Bool = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray);
                    if (hasSolidBlock || hasOffMap) {
                        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    } else {
                        this.unsafePossibleGeographicMapCellPositionList.add(possibleStepGeographicMapCellPosition);
                    }
                }
            }
            if (this.unsafePossibleGeographicMapCellPositionList.size() > 0) {
                return (cast this.unsafePossibleGeographicMapCellPositionList.get(0) : GeographicMapCellPosition);
            }
        } else {
        }
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }

    // throws Exception
    public override function moveAndLand(geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>, geographicMapCellTypeArray : haxe.ds.Vector<GeographicMapCellType>, geographicMapCellPosition : GeographicMapCellPosition, velocityProperties : VelocityProperties, layer : AllBinaryLayer, x : Int, y : Int) : Void {
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final topViewCharacterInterface : TopViewCharacterInterface = ((cast layer : TopViewCharacterInterface));
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y);
        } else {
        }
    }

    // throws Exception
    public override function move(geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>, geographicMapCellTypeArray : haxe.ds.Vector<GeographicMapCellType>, velocityProperties : VelocityProperties, layer : AllBinaryLayer, x : Int, y : Int) : Bool {
        final geographicMapCellPosition : GeographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y);
        if (geographicMapCellPosition == SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false;
        } else {
            return true;
        }
    }

    // throws Exception
    public override function left(geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>, geographicMapCellTypeArray : haxe.ds.Vector<GeographicMapCellType>, velocityProperties : VelocityProperties, layer : AllBinaryLayer) : Void {
        final geographicMapCellPosition : GeographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final possibleStepGeographicMapCellPosition : GeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            final hasSolidBlock : Bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            final topViewCharacterInterface : TopViewCharacterInterface = ((cast layer : TopViewCharacterInterface));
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
    public override function right(geographicMapInterfaceArray : haxe.ds.Vector<BasicGeographicMap>, geographicMapCellTypeArray : haxe.ds.Vector<GeographicMapCellType>, velocityProperties : VelocityProperties, layer : AllBinaryLayer) : Void {
        final geographicMapCellPosition : GeographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer);
        if (geographicMapCellPosition != SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            final possibleStepGeographicMapCellPosition : GeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1);
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition);
            final hasSolidBlock : Bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            final topViewCharacterInterface : TopViewCharacterInterface = ((cast layer : TopViewCharacterInterface));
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

