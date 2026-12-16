/*  *Copyright (c) 2006 All Binary  *All Rights Reserved.  *Don't Duplicate or Distributed.  *Trade Secret Information  *For Internal Use Only  *Confidential  *Unpublished  *  *Created By: Travis Berthelot  *Date: August 6, 2006  *  *  *Modified By         When       ?  *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.map

import _root_.javax.microedition.lcdui.Image
import _root_.javax.microedition.lcdui.game.TiledLayer
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.layer.AllBinaryJ2METiledLayer
import _root_.org.allbinary.game.layer.AllBinaryTiledLayer
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import _root_.org.allbinary.graphics.opengles.OpenGLFeatureFactory
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.logic.math.SmallIntegerSingletonFactory
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
import _root_.org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
import _root_.org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import _root_.org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
import _root_.org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory
import _root_.org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
import _root_.org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties
import _root_.org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
import _root_.org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
import _root_.org.allbinary.time.GameTickTimeDelayHelperFactory
import _root_.org.allbinary.util.BasicArrayList
import _root_.org.allbinary.util.BasicArrayListD
import _root_.org.mapeditor.core.Animation
import _root_.org.mapeditor.core.Frame
import _root_.org.mapeditor.core.Tile
import _root_.org.mapeditor.core.TileLayer
import _root_.org.mapeditor.core.TileSet
import _root_.org.mapeditor.core.TiledMap

class GDGeographicMap(param_tiledLayerFactoryInterface : AllBinaryTiledLayerFactoryInterface, param_tileLayer : TileLayer, param_cellTypeIdToGeographicMapCellType : Array[Int], param_map : TiledMap, param_tileSetImage : Image, param_geographicMapCellTypeFactory : GeographicMapCellTypeFactory, param_foregroundColor : BasicColor, param_backgroundColor : BasicColor, param_debugColor : BasicColor, param_customMapGeneratorBaseFactory : CustomMapGeneratorBaseFactory) extends RaceTrackGeographicMap(new RaceTrackInfo(SmallIntegerSingletonFactory.getInstance().getAt(param_tileLayer.getId()), SmallIntegerSingletonFactory.getInstance().getAt(param_tileLayer.getId()).toString(), new RaceTrackFrictionProperties(0, 0), param_foregroundColor, param_backgroundColor, 0, 0, 0), new RaceTrackData(SmallIntegerSingletonFactory.getInstance().getAt(0), param_map.getTileWidth(), param_map.getTileHeight(), param_map.getTileWidth() / 4, param_map.getTileHeight() / 4, param_cellTypeIdToGeographicMapCellType, param_tileLayer.getMapArray()), param_tiledLayerFactoryInterface, new SimpleGeographicMapCellPositionFactory(), new GeographicMapCellPositionBaseFactory(), param_geographicMapCellTypeFactory, param_customMapGeneratorBaseFactory) {

    private var map : TiledMap = scala.compiletime.uninitialized

    private var animationTileIndexArray : Array[Int] = scala.compiletime.uninitialized

    private var startTimeFrameArray : Array[Long] = scala.compiletime.uninitialized

    private var currentFrameArray : Array[Int] = scala.compiletime.uninitialized

    private var animationArray : Array[Animation] = scala.compiletime.uninitialized

    //Constructor
    {
        val tiledLayerFactoryInterface : AllBinaryTiledLayerFactoryInterface = param_tiledLayerFactoryInterface
        val tileLayer : TileLayer = param_tileLayer
        val cellTypeIdToGeographicMapCellType : Array[Int] = param_cellTypeIdToGeographicMapCellType
        val map : TiledMap = param_map
        val tileSetImage : Image = param_tileSetImage
        val geographicMapCellTypeFactory : GeographicMapCellTypeFactory = param_geographicMapCellTypeFactory
        val foregroundColor : BasicColor = param_foregroundColor
        val backgroundColor : BasicColor = param_backgroundColor
        val debugColor : BasicColor = param_debugColor
        val customMapGeneratorBaseFactory : CustomMapGeneratorBaseFactory = param_customMapGeneratorBaseFactory
        this.map = map
        val tileList : BasicArrayList = new BasicArrayListD()
        this.createAnimationTiles(tileList)
        val size : Int = tileList.size()
        this.animationTileIndexArray = new Array[Int](size)
        this.startTimeFrameArray = new Array[Long](size)
        this.currentFrameArray = new Array[Int](size)
        this.animationArray = new Array[Animation](size)
        this.setAnimations(tileList)
    }

    def getMap() : TiledMap = {
        return this.map
    }

    def createAnimationTiles(tileList : BasicArrayList) : Unit = {
        val tileSetList : BasicArrayList = this.map.getTileSets()
        val size : Int = tileSetList.size()
        if (size > 0) {
            var tileSet : TileSet = null
            var tile : Tile = null
            var animation : Animation = null
            var tileCount : Int = 0

            {
                var index : Int = 0
                while (index < size) {
                    tileSet = tileSetList.get(index).asInstanceOf[TileSet]
                    tileCount = tileSet.getTilecount()

                    {
                        var index2 : Int = 0
                        while (index2 < tileCount) {
                            tile = tileSet.getTile(index2)
                            animation = tile.getAnimation()
                            if (animation ne Animation.NULL_ANIMATION) {
                                tileList.add(tile)
                            }
                            index2 += 1
                        }
                    }
                    index += 1
                }
            }
        }
    }

    def setAnimations(tileList : BasicArrayList) : Unit = {
        val features : Features = Features.getInstance()
        val openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return
        }
        val size : Int = tileList.size()
        var animationTileIndex : Int = 0
        val CREATING_ANIMATION_TILE : String = "Creating AnimationTile: "
        var tile : Tile = null
        var animation : Animation = null
        val allBinaryJ2METiledLayer : AllBinaryJ2METiledLayer = this.getAllBinaryTiledLayer().asInstanceOf[AllBinaryJ2METiledLayer]
        val tiledLayer : TiledLayer = allBinaryJ2METiledLayer.getTiledLayer()

        {
            var index : Int = 0
            while (index < size) {
                tile = tileList.get(index).asInstanceOf[Tile]
                animationTileIndex = tiledLayer.createAnimatedTile(tile.getId())
                this.logUtil.putF(CREATING_ANIMATION_TILE + animationTileIndex, this, this.commonStrings.PROCESS)
                this.animationArray(index) = { animation = tile.getAnimation(); animation }
                this.animationTileIndexArray(index) = animationTileIndex
                allBinaryJ2METiledLayer.updateCells((this.map.getLayer(0).asInstanceOf[TileLayer]).getMapArray(), (animation.getFrame().get(0).asInstanceOf[Frame]).getTileid(), animationTileIndex)
                index += 1
            }
        }
    }

    def update() : Unit = {
        val features : Features = Features.getInstance()
        val openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return
        }
        val startTime : Long = GameTickTimeDelayHelperFactory.getInstance().startTime
        val size : Int = this.animationArray.length
        var animation : Animation = null
        var frame : Frame = null
        val tiledLayer : TiledLayer = (this.getAllBinaryTiledLayer().asInstanceOf[AllBinaryJ2METiledLayer]).getTiledLayer()

        {
            var index : Int = 0
            while (index < size) {
                animation = this.animationArray(index).asInstanceOf[Animation]
                frame = animation.getFrame().get(this.currentFrameArray(index)).asInstanceOf[Frame]
                if ((startTime - this.startTimeFrameArray(index)) > frame.getDuration()) {
                    //logUtil.put(new StringMaker().append("AnimationTile: ").append(this.animationTileIndexArray[index]).append(":").append(frame.getTileid()).toString(), this, commonStrings.PROCESS);
                    this.startTimeFrameArray(index) = startTime
                    tiledLayer.setAnimatedTile(this.animationTileIndexArray(index), frame.getTileid())
                    if ((this.currentFrameArray(index) + 1) < animation.getFrame().size()) {
                        this.currentFrameArray(index) += 1
                    } else {
                        this.currentFrameArray(index) = 0
                    }
                }
                index += 1
            }
        }
    }

    override def reset() : Unit = {
        val allBinaryTiledLayer : AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        val lastHeight : Int = GameTickDisplayInfoSingleton.getInstance().getLastHeight()
        //logUtil.put("GameTickDisplayInfoSingleton lastHeight: " + lastHeight, this, "reset");
        val y : Int = -lastHeight + allBinaryTiledLayer.getHeight()
        allBinaryTiledLayer.setPosition(0, -y, allBinaryTiledLayer.getZP())
    }

    //TWB temp hack for the strange positioning I use for GD builds.
    override def getCellPositionAtXY(x : Int, y : Int) : GeographicMapCellPosition = {
        val allBinaryTiledLayer : AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        //ForcedLogUtil.log(new StringMaker().append("getCellPositionAt").append(x + allBinaryTiledLayer.getX()).append(',').append(y + allBinaryTiledLayer.getY()).toString(), this);
        return super.getCellPositionAtXY(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP())
    }

    override def getCellPositionAtXYNoThrow(x : Int, y : Int) : GeographicMapCellPosition = {
        val allBinaryTiledLayer : AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        //ForcedLogUtil.log(new StringMaker().append("getCellPositionAt").append(x + allBinaryTiledLayer.getX()).append(',').append(y + allBinaryTiledLayer.getY()).toString(), this);
        return super.getCellPositionAtXYNoThrow(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP())
    }

}

object GDGeographicMap {
}


