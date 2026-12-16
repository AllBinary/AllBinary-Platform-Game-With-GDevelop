/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.behavior.topview

import _root_.org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior
import _root_.org.allbinary.game.layer.AllBinaryTiledLayer
import _root_.org.allbinary.game.layer.GDCustomGameLayer
import _root_.org.allbinary.game.physics.acceleration.GravityUtil
import _root_.org.allbinary.game.physics.velocity.VelocityProperties
import _root_.org.allbinary.graphics.GPoint
import _root_.org.allbinary.graphics.Rectangle
import _root_.org.allbinary.layer.AllBinaryLayer
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.media.graphics.geography.map.BasicGeographicMap
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCellType
import _root_.org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.allbinary.view.ViewPositionBase

/**  *  * @author User  */
class GeographicMapTopViewMaskGameLayerBehavior(param_maxGravityActionIndex : Int, param_autoStepBlocks : Boolean, param_offsetY : Int) extends GeographicMapTopViewLayerBehavior(param_maxGravityActionIndex) {

    val logUtil : LogUtil = LogUtil.getInstance()

    private val gravityUtil : GravityUtil = GravityUtil.getInstance()

    private val geographicMapBehavior : MultiGeographicMapBehavior = new MultiGeographicMapBehavior()

    val unsafeGeographicMapCellPositionList : BasicArrayList = new BasicArrayListD()

    val unsafePossibleGeographicMapCellPositionList : BasicArrayList = new BasicArrayListD()

    private var autoStepBlocks : Boolean = scala.compiletime.uninitialized

    //    }
    //Constructor
    {
        val maxGravityActionIndex : Int = param_maxGravityActionIndex
        val autoStepBlocks : Boolean = param_autoStepBlocks
        val offsetY : Int = param_offsetY
        this.autoStepBlocks = autoStepBlocks
    }

    override def gravity(velocityProperties : VelocityProperties, geographicMapInterfaceArray : Array[BasicGeographicMap], geographicMapCellTypeArray : Array[GeographicMapCellType], geographicMapCellPosition : GeographicMapCellPosition) : Unit = {
        if (geographicMapCellPosition ne SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            val hasSolidBlock : Boolean = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (!hasSolidBlock) {
                //logUtil.put(new StringMaker().append("Not on Block: ").append(geographicMapCellPosition).append(" cellType: ").append(cellType).toString(), this, "gravity");
                this.gravityUtil.process(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY)
                velocityProperties.limitXYToForwardAndReverseMaxVelocity()
                this.gravity()
            } else {
            }
        }
    }

    private def get(geographicMapInterfaceArray : Array[BasicGeographicMap], geographicMapCellPositionList : BasicArrayList, layer : AllBinaryLayer, x : Int, y : Int) : BasicArrayList = {
        val customGameLayer : GDCustomGameLayer = layer.asInstanceOf[GDCustomGameLayer]
        val frame : Int = customGameLayer.getIndexedAnimationInterface().getFrame()
        val maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays(customGameLayer.gdObject.animation)(frame)
        val maskPoint : GPoint = maskRectangle.getPoint()
        val viewPosition : ViewPositionBase = customGameLayer.getViewPosition()
        val viewX : Int = viewPosition.getX()
        val viewY : Int = viewPosition.getY()
        //                .toString(), this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap");
        val xCellPosition : Int = (viewX + maskPoint.getX()) + -x
        val yCellPosition : Int = (viewY + maskPoint.getY()) + -y
        val x2CellPosition : Int = ((viewX + maskPoint.getX()) + -x) + maskRectangle.getWidth()
        val y2CellPosition : Int = ((viewY + maskPoint.getY()) + -y) + maskRectangle.getHeight()
        return geographicMapInterfaceArray(0).getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList)
    }

    private def getLeftPosition(geographicMapInterfaceArray : Array[BasicGeographicMap], layer : AllBinaryLayer) : GeographicMapCellPosition = {
        val customGameLayer : GDCustomGameLayer = layer.asInstanceOf[GDCustomGameLayer]
        val frame : Int = customGameLayer.getIndexedAnimationInterface().getFrame()
        val maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays(customGameLayer.gdObject.animation)(frame)
        val maskPoint : GPoint = maskRectangle.getPoint()
        val viewPosition : ViewPositionBase = customGameLayer.getViewPosition()
        val viewX : Int = viewPosition.getX()
        val viewY : Int = viewPosition.getY()
        val xCellPosition : Int = viewX + maskPoint.getX()
        val yCellPosition : Int = (viewY + maskPoint.getY()) + maskRectangle.getHeight()
        return geographicMapInterfaceArray(0).getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    }

    private def getRightPosition(geographicMapInterfaceArray : Array[BasicGeographicMap], layer : AllBinaryLayer) : GeographicMapCellPosition = {
        val customGameLayer : GDCustomGameLayer = layer.asInstanceOf[GDCustomGameLayer]
        val frame : Int = customGameLayer.getIndexedAnimationInterface().getFrame()
        val maskRectangle : Rectangle = customGameLayer.rectangleArrayOfArrays(customGameLayer.gdObject.animation)(frame)
        val maskPoint : GPoint = maskRectangle.getPoint()
        val viewPosition : ViewPositionBase = customGameLayer.getViewPosition()
        val viewX : Int = viewPosition.getX()
        val viewY : Int = viewPosition.getY()
        val xCellPosition : Int = (viewX + maskPoint.getX()) + maskRectangle.getWidth()
        val yCellPosition : Int = (viewY + maskPoint.getY()) + maskRectangle.getHeight()
        return geographicMapInterfaceArray(0).getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    }

    override def getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray : Array[BasicGeographicMap], geographicMapCellTypeArray : Array[GeographicMapCellType], velocityProperties : VelocityProperties, layer : AllBinaryLayer, x : Int, y : Int) : GeographicMapCellPosition = {
        val geographicMapCellPositionList : BasicArrayList = this.unsafeGeographicMapCellPositionList
        this.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)
        //logUtil.put("Blocks Touching Total: " + geographicMapCellPositionList.size(), this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap");
        val geographicMapCellPosition : GeographicMapCellPosition = this.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        if (geographicMapCellPosition eq SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            //            }
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        } else {
        }
        return geographicMapCellPosition
    }

    override def getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray : Array[BasicGeographicMap], geographicMapCellTypeArray : Array[GeographicMapCellType], geographicMapCellPositionList : BasicArrayList, velocityProperties : VelocityProperties, layer : AllBinaryLayer) : GeographicMapCellPosition = {
        //GeographicMapCellPosition previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;        
        this.unsafePossibleGeographicMapCellPositionList.clear()
        //this.previousGeographicMapCellPosition != geographicMapCellPosition && 
        if (geographicMapCellPositionList.size() > 0) {
            val size : Int = geographicMapCellPositionList.size()

            {
                var index : Int = 0
                while (index < size) {
                    val possibleStepGeographicMapCellPosition : GeographicMapCellPosition = geographicMapCellPositionList.get(index).asInstanceOf[GeographicMapCellPosition]
                    //logUtil.put(possibleStepGeographicMapCellPosition.toString(), this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap");
                    val tiledLayer : AllBinaryTiledLayer = geographicMapInterfaceArray(0).getAllBinaryTiledLayer()
                    //logUtil.put(new StringMaker().append("tileLayer: ").append(tiledLayer.getColumns()).append(CommonSeps.getInstance().COLON).append(tiledLayer.getRows()).toString(), this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap");
                    if ((((possibleStepGeographicMapCellPosition.getColumn() > 0) && (possibleStepGeographicMapCellPosition.getRow() > 0)) && (possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns())) && (possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows())) {
                        this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                        val hasSolidBlock : Boolean = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
                        val hasOffMap : Boolean = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)
                        //|| basicPlatormGeographicMapCellTypeFactory.JUMP_THRU_CELL_TYPE.isType(cellType)
                        if (hasSolidBlock || hasOffMap) {
                            //previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                        } else {
                            //previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition;
                            this.unsafePossibleGeographicMapCellPositionList.add(possibleStepGeographicMapCellPosition)
                        }
                    }
                    index += 1
                }
            }
            if (this.unsafePossibleGeographicMapCellPositionList.size() > 0) {
                //logUtil.put("Tile with movement allowed total: " + unsafePossibleGeographicMapCellPositionList.size(), this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMap");
                return this.unsafePossibleGeographicMapCellPositionList.get(0).asInstanceOf[GeographicMapCellPosition]
            }
        } else {
        }
        //previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    }

    override def moveAndLand(geographicMapInterfaceArray : Array[BasicGeographicMap], geographicMapCellTypeArray : Array[GeographicMapCellType], geographicMapCellPosition : GeographicMapCellPosition, velocityProperties : VelocityProperties, layer : AllBinaryLayer, x : Int, y : Int) : Unit = {
        //logUtil.put(new StringMaker().append("x: ").append(x).append(" y: ").append(y).append(CommonSeps.getInstance().SPACE).append(layer.getViewPosition().getX()).toString(), this, "moveAndLand");
        if (geographicMapCellPosition ne SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            val topViewCharacterInterface : TopViewCharacterInterface = (layer.asInstanceOf[TopViewCharacterInterface])
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        } else {
        }
    }

    override def move(geographicMapInterfaceArray : Array[BasicGeographicMap], geographicMapCellTypeArray : Array[GeographicMapCellType], velocityProperties : VelocityProperties, layer : AllBinaryLayer, x : Int, y : Int) : Boolean = {
        val geographicMapCellPosition : GeographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        //this.gravity(velocityProperties, geographicMapInterfaceArray, geographicMapCellPosition);
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if (geographicMapCellPosition eq SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            return false
        } else {
            return true
        }
        throw new IllegalStateException()
    }

    override def left(geographicMapInterfaceArray : Array[BasicGeographicMap], geographicMapCellTypeArray : Array[GeographicMapCellType], velocityProperties : VelocityProperties, layer : AllBinaryLayer) : Unit = {
        val geographicMapCellPosition : GeographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer)
        if (geographicMapCellPosition ne SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            val possibleStepGeographicMapCellPosition : GeographicMapCellPosition = geographicMapInterfaceArray(0).getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1)
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            val hasSolidBlock : Boolean = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            val topViewCharacterInterface : TopViewCharacterInterface = (layer.asInstanceOf[TopViewCharacterInterface])
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface.leftp()
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
                }
            } else {
                topViewCharacterInterface.leftp()
            }
        }
    }

    override def right(geographicMapInterfaceArray : Array[BasicGeographicMap], geographicMapCellTypeArray : Array[GeographicMapCellType], velocityProperties : VelocityProperties, layer : AllBinaryLayer) : Unit = {
        val geographicMapCellPosition : GeographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer)
        if (geographicMapCellPosition ne SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) {
            val possibleStepGeographicMapCellPosition : GeographicMapCellPosition = geographicMapInterfaceArray(0).getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1)
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            val hasSolidBlock : Boolean = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            val topViewCharacterInterface : TopViewCharacterInterface = (layer.asInstanceOf[TopViewCharacterInterface])
            if (hasSolidBlock) {
                if (this.autoStepBlocks) {
                    topViewCharacterInterface.rightp()
                } else {
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
                }
            } else {
                topViewCharacterInterface.rightp()
            }
        }
    }

}

object GeographicMapTopViewMaskGameLayerBehavior {
}


