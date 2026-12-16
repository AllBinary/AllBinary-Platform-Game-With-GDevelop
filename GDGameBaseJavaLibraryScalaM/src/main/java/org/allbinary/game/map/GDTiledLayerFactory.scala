/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.map

import _root_.javax.microedition.lcdui.Image
import _root_.javax.microedition.lcdui.game.TiledLayer
import _root_.org.allbinary.game.layer.AllBinaryTiledLayer
import _root_.org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer
import _root_.org.allbinary.graphics.color.BasicColor
import _root_.org.allbinary.logic.math.SmallIntegerSingletonFactory
import _root_.org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
import _root_.org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
import _root_.org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
import _root_.org.mapeditor.core.TileLayer
import _root_.org.mapeditor.core.TiledMap

/**  *  * @author User  */
class GDTiledLayerFactory(param_tileLayer : TileLayer, param_cellTypeIdToGeographicMapCellType : Array[Int], param_map : TiledMap, param_tileSetImage : Image, param_debugColor : BasicColor) extends AllBinaryTiledLayerFactoryInterface {

    private var tileLayer : TileLayer = scala.compiletime.uninitialized

    private var map : TiledMap = scala.compiletime.uninitialized

    private var tileSetImage : Image = scala.compiletime.uninitialized

    private var debugColor : BasicColor = scala.compiletime.uninitialized

    private var useAsMiniAllBinaryTiledLayerLateInit : AllBinaryTiledLayer = scala.compiletime.uninitialized

    //Constructor
    {
        val tileLayer : TileLayer = param_tileLayer
        val cellTypeIdToGeographicMapCellType : Array[Int] = param_cellTypeIdToGeographicMapCellType
        val map : TiledMap = param_map
        val tileSetImage : Image = param_tileSetImage
        val debugColor : BasicColor = param_debugColor
        this.tileLayer = tileLayer
        this.map = map
        this.tileSetImage = tileSetImage
        this.debugColor = debugColor
    }

    override def getInstance(raceTrackInfo : RaceTrackInfo, raceTrackData : RaceTrackData) : AllBinaryTiledLayer = {
        this.useAsMiniAllBinaryTiledLayerLateInit = new PlacementAllBinaryJ2METiledLayer(SmallIntegerSingletonFactory.getInstance().getAt(-1), new TiledLayer(this.map.getWidth(), this.map.getHeight(), this.tileSetImage, (this.map.getTileWidth()).toInt, (this.map.getTileHeight()).toInt), this.tileLayer.getMapArray(), this.debugColor.intValue())
        return this.useAsMiniAllBinaryTiledLayerLateInit
    }

    override def getMiniInstance(raceTrackData : RaceTrackData) : AllBinaryTiledLayer = {
        return this.useAsMiniAllBinaryTiledLayerLateInit
    }

}

object GDTiledLayerFactory {
}


