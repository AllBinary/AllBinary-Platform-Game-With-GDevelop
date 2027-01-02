/*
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

/* Generated Code Do Not Modify */
package org.allbinary.game.map

import org.allbinary.game.layer.AllBinaryJ2METiledLayer
import org.allbinary.game.layer.AllBinaryTiledLayer
import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
import org.mapeditor.core.Animation
import org.allbinary.util.BasicArrayList
import org.allbinary.util.BasicArrayListD
import org.allbinary.graphics.color.BasicColor
import org.allbinary.string.CommonStrings
import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory
import org.allbinary.game.configuration.feature.Feature
import org.allbinary.game.configuration.feature.Features
import org.mapeditor.core.Frame
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import org.allbinary.time.GameTickTimeDelayHelper
import org.allbinary.time.GameTickTimeDelayHelperFactory
import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface
import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
import javax.microedition.lcdui.Image
import org.allbinary.logic.communication.log.LogUtil
import org.mapeditor.core.MapLayer
import org.allbinary.graphics.opengles.OpenGLFeature
import org.allbinary.graphics.opengles.OpenGLFeatureFactory
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
import org.allbinary.logic.math.SmallIntegerSingletonFactory
import org.mapeditor.core.Tile
import org.mapeditor.core.TileLayer
import org.mapeditor.core.TileSet
import javax.microedition.lcdui.game.TiledLayer
import org.mapeditor.core.TiledMap

open class GDGeographicMap : RaceTrackGeographicMap {
    private var map: TiledMap? = null

    private var animationTileIndexArray: IntArray? = null

    private var startTimeFrameArray: LongArray? = null

    private var currentFrameArray: IntArray? = null

    private var animationArray: Array<Animation?>? = null

    constructor(tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, tileLayer: TileLayer, cellTypeIdToGeographicMapCellType: IntArray, map: TiledMap, tileSetImage: Image, geographicMapCellTypeFactory: GeographicMapCellTypeFactory, foregroundColor: BasicColor, backgroundColor: BasicColor, debugColor: BasicColor, customMapGeneratorBaseFactory: CustomMapGeneratorBaseFactory) : super(RaceTrackInfo(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()) as Int as java.lang.Integer, (SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()) as Int).toString(), RaceTrackFrictionProperties(0, 0), foregroundColor, backgroundColor, 0, 0, 0), RaceTrackData(SmallIntegerSingletonFactory.getInstance().getAt(0) as Int as java.lang.Integer, map.getTileWidth(), map.getTileHeight(), map.getTileWidth() / 4, map.getTileHeight() / 4, cellTypeIdToGeographicMapCellType, tileLayer.getMapArray()), tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory(), GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory) {
        this.map = map
        val tileList: BasicArrayList = BasicArrayListD()
        this.createAnimationTiles(tileList)
        val size: Int = tileList.size()
        this.animationTileIndexArray = IntArray(size)
        this.startTimeFrameArray = LongArray(size)
        this.currentFrameArray = IntArray(size)
        this.animationArray = arrayOfNulls<Animation>(size)
        this.setAnimations(tileList)
    }

    open fun getMap(): TiledMap {
        return this.map!!
    }

    open fun createAnimationTiles(tileList: BasicArrayList) {
        val tileSetList: BasicArrayList = this.map!!.getTileSets()
        val size: Int = tileSetList.size()
        if (size > 0) {
            var tileSet: TileSet? = null
            var tile: Tile? = null
            var animation: Animation? = null
            var tileCount: Int = 0
            var index: Int = 0
            while (index < size) {
                tileSet = tileSetList.get(index) as TileSet
                tileCount = tileSet!!.getTilecount()
                var index2: Int = 0
                while (index2 < tileCount) {
                    tile = tileSet!!.getTile(index2)
                    animation = tile!!.getAnimation()
                    if (animation !== Animation.NULL_ANIMATION) {
                        tileList.add(tile!!)
                    }
                    index2++
                }
                index++
            }
        }
    }

    open fun setAnimations(tileList: BasicArrayList) {
        val features: Features = Features.getInstance()
        val openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return
        }
        val size: Int = tileList.size()
        var animationTileIndex: Int = 0
        val CREATING_ANIMATION_TILE: String = "Creating AnimationTile: "
        var tile: Tile? = null
        var animation: Animation? = null
        val allBinaryJ2METiledLayer: AllBinaryJ2METiledLayer = this.getAllBinaryTiledLayer() as AllBinaryJ2METiledLayer
        val tiledLayer: TiledLayer = allBinaryJ2METiledLayer.getTiledLayer()
        var index: Int = 0
        while (index < size) {
            tile = tileList.get(index) as Tile
            animationTileIndex = tiledLayer.createAnimatedTile(tile!!.getId())
            this.logUtil.putF(CREATING_ANIMATION_TILE + animationTileIndex, this, this.commonStrings.PROCESS)
            this.animationArray!![index] = tile!!.getAnimation().also { animation = it }
            this.animationTileIndexArray!![index] = animationTileIndex
            allBinaryJ2METiledLayer.updateCells((this.map!!.getLayer(0) as TileLayer?)!!.getMapArray(), (animation!!.getFrame().get(0) as Frame).getTileid(), animationTileIndex)
            index++
        }
    }

    open fun update() {
        val features: Features = Features.getInstance()
        val openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D)) {
            return
        }
        val startTime: Long = GameTickTimeDelayHelperFactory.getInstance().startTime
        val size: Int = this.animationArray!!.size
        var animation: Animation? = null
        var frame: Frame? = null
        val tiledLayer: TiledLayer = (this.getAllBinaryTiledLayer() as AllBinaryJ2METiledLayer).getTiledLayer()
        var index: Int = 0
        while (index < size) {
            animation = this.animationArray!![index] as Animation?
            frame = animation!!.getFrame().get(this.currentFrameArray!![index]) as Frame
            if (startTime - this.startTimeFrameArray!![index] > frame!!.getDuration().toLong()) {
                this.startTimeFrameArray!![index] = startTime
                tiledLayer.setAnimatedTile(this.animationTileIndexArray!![index], frame!!.getTileid())
                if (this.currentFrameArray!![index] + 1 < animation!!.getFrame().size()) {
                    this.currentFrameArray!![index]++
                } else {
                    this.currentFrameArray!![index] = 0
                }
            }
            index++
        }
    }

    public override fun reset() {
        val allBinaryTiledLayer: AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        val lastHeight: Int = GameTickDisplayInfoSingleton.getInstance().getLastHeight()
        val y: Int = -lastHeight + allBinaryTiledLayer.getHeight()
        allBinaryTiledLayer.setPosition(0, -y, allBinaryTiledLayer.getZP())
    }

    public override fun getCellPositionAtXY(x: Int, y: Int): GeographicMapCellPosition {
        val allBinaryTiledLayer: AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        return super.getCellPositionAtXY(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP())
    }

    public override fun getCellPositionAtXYNoThrow(x: Int, y: Int): GeographicMapCellPosition {
        val allBinaryTiledLayer: AllBinaryTiledLayer = this.getAllBinaryTiledLayer()
        return super.getCellPositionAtXYNoThrow(x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP())
    }

}


