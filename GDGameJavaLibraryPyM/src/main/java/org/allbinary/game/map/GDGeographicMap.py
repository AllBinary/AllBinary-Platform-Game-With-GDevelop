# 
#Copyright (c) 2006 All Binary 
#All Rights Reserved. 
#Don't Duplicate or Distributed. 
#Trade Secret Information 
#For Internal Use Only 
#Confidential 
#Unpublished 
# 
#Created By: Travis Berthelot 
#Date: August 6, 2006 
# 
# 
#Modified By         When       ? 
#  
# Generated Code Do Not Modify
# package org.allbinary.game.map

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_divide
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap import RaceTrackGeographicMap


@java_inherited_overloads
class GDGeographicMap(RaceTrackGeographicMap):
    def _java_defaults(self):
        vars(self).setdefault("map", None)
        vars(self).setdefault("animationTileIndexArray", None)
        vars(self).setdefault("startTimeFrameArray", None)
        vars(self).setdefault("currentFrameArray", None)
        vars(self).setdefault("animationArray", None)

    def _init_fields(self) -> None:
        if "map" not in vars(self): self.map: TiledMap = None
        if "animationTileIndexArray" not in vars(self): self.animationTileIndexArray: list[int] = None
        if "startTimeFrameArray" not in vars(self): self.startTimeFrameArray: list[int] = None
        if "currentFrameArray" not in vars(self): self.currentFrameArray: list[int] = None
        if "animationArray" not in vars(self): self.animationArray: list[Animation] = None
    

    def __init__(self, tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, tileLayer: TileLayer, cellTypeIdToGeographicMapCellType: list[int], map: TiledMap, tileSetImage: Image, geographicMapCellTypeFactory: GeographicMapCellTypeFactory, foregroundColor: BasicColor, backgroundColor: BasicColor, debugColor: BasicColor, customMapGeneratorBaseFactory: CustomMapGeneratorBaseFactory) -> None:
        __class__._java_defaults(self)
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.graphics.color.BasicColor import BasicColor
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory import GeographicMapCellPositionBaseFactory
        from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        from org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface import AllBinaryTiledLayerFactoryInterface
        from org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory import CustomMapGeneratorBaseFactory
        from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData import RaceTrackData
        from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties import RaceTrackFrictionProperties
        from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo import RaceTrackInfo
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        from org.mapeditor.core.Animation import Animation
        from org.mapeditor.core.TileLayer import TileLayer
        from org.mapeditor.core.TiledMap import TiledMap
        super().__init__(RaceTrackInfo(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId()), str(SmallIntegerSingletonFactory.getInstance().getAt(tileLayer.getId())), RaceTrackFrictionProperties(0, 0), foregroundColor, backgroundColor, 0, 0, 0), RaceTrackData(SmallIntegerSingletonFactory.getInstance().getAt(0), map.getTileWidth(), map.getTileHeight(), java_divide(map.getTileWidth(), 4), java_divide(map.getTileHeight(), 4), cellTypeIdToGeographicMapCellType, tileLayer.getMapArray()), tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory(), GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
        __class__._init_fields(self)
        self.map = map
        tileList: BasicArrayList = BasicArrayListD()
        self.createAnimationTiles(tileList)
        size: int = tileList.size()
        self.animationTileIndexArray = [0] * (size)
        self.startTimeFrameArray = [0] * (size)
        self.currentFrameArray = [0] * (size)
        self.animationArray = [None] * (size)
        self.setAnimations(tileList)
    

    def getMap(self) -> TiledMap:
        from org.mapeditor.core.TiledMap import TiledMap
        return self.map
    

    def createAnimationTiles(self, tileList: BasicArrayList) -> None:
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.mapeditor.core.Animation import Animation
        from org.mapeditor.core.Tile import Tile
        from org.mapeditor.core.TileSet import TileSet
        tileSetList: BasicArrayList = self.map.getTileSets()
        size: int = tileSetList.size()
        if size > 0:
            tileSet: TileSet = None
            tile: Tile = None
            animation: Animation = None
            tileCount: int = 0
            for index in range(0, size):
                tileSet = tileSetList.get(index)
                tileCount = tileSet.getTilecount()
                for index2 in range(0, tileCount):
                    tile = tileSet.getTile(index2)
                    animation = tile.getAnimation()
                    if animation is not Animation.NULL_ANIMATION:
                        tileList.add(tile)
    

    def setAnimations(self, tileList: BasicArrayList) -> None:
        from javax.microedition.lcdui.game.TiledLayer import TiledLayer
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.layer.AllBinaryJ2METiledLayer import AllBinaryJ2METiledLayer
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.mapeditor.core.Animation import Animation
        from org.mapeditor.core.Frame import Frame
        from org.mapeditor.core.Tile import Tile
        from org.mapeditor.core.TileLayer import TileLayer
        features: Features = Features.getInstance()
        openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature(openGLFeatureFactory.OPENGL_3D):
            return
        size: int = tileList.size()
        animationTileIndex: int = 0
        CREATING_ANIMATION_TILE: str = "Creating AnimationTile: "
        tile: Tile = None
        animation: Animation = None
        allBinaryJ2METiledLayer: AllBinaryJ2METiledLayer = self.getAllBinaryTiledLayer()
        tiledLayer: TiledLayer = allBinaryJ2METiledLayer.getTiledLayer()
        for index in range(0, size):
            tile = tileList.get(index)
            animationTileIndex = tiledLayer.createAnimatedTile(tile.getId())
            self.logUtil.putF((CREATING_ANIMATION_TILE if CREATING_ANIMATION_TILE is not None else "null") + str(animationTileIndex), self, self.commonStrings.PROCESS)
            (_ja0 := self.animationArray).__setitem__((_ji0 := index), (animation := tile.getAnimation()))
            self.animationTileIndexArray[index] = animationTileIndex
            allBinaryJ2METiledLayer.updateCells((self.map.getLayer(0)).getMapArray(), (animation.getFrame().get(0)).getTileid(), animationTileIndex)
    

    def update(self) -> None:
        from javax.microedition.lcdui.game.TiledLayer import TiledLayer
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.layer.AllBinaryJ2METiledLayer import AllBinaryJ2METiledLayer
        from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
        from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
        from org.mapeditor.core.Animation import Animation
        from org.mapeditor.core.Frame import Frame
        features: Features = Features.getInstance()
        openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        if features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) or features.isFeature(openGLFeatureFactory.OPENGL_3D):
            return
        startTime: int = GameTickTimeDelayHelperFactory.getInstance().startTime
        size: int = len(self.animationArray)
        animation: Animation = None
        frame: Frame = None
        tiledLayer: TiledLayer = (self.getAllBinaryTiledLayer()).getTiledLayer()
        for index in range(0, size):
            animation = self.animationArray[index]
            frame = animation.getFrame().get(self.currentFrameArray[index])
            if (_jw if (_jw := startTime - self.startTimeFrameArray[index]) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x8000000000000000) & 0xFFFFFFFFFFFFFFFF) - 0x8000000000000000) > frame.getDuration():
                self.startTimeFrameArray[index] = startTime
                tiledLayer.setAnimatedTile(self.animationTileIndexArray[index], frame.getTileid())
                if (_jw if (_jw := self.currentFrameArray[index] + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < animation.getFrame().size():
                    self.currentFrameArray[index] = self.currentFrameArray[index] + 1 if self.currentFrameArray[index] != 2147483647 else -2147483648
                else:
                    self.currentFrameArray[index] = 0
    

    def reset(self) -> None:
        from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
        from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
        allBinaryTiledLayer: AllBinaryTiledLayer = self.getAllBinaryTiledLayer()
        lastHeight: int = GameTickDisplayInfoSingleton.getInstance().getLastHeight()
        y: int = (_jw if (_jw := -lastHeight) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + allBinaryTiledLayer.getHeight()
        allBinaryTiledLayer.setPosition(0, (_jw if (_jw := -y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000), allBinaryTiledLayer.getZP())
    

    # throws Exception
    def getCellPositionAtXY(self, x: int, y: int) -> GeographicMapCellPosition:
        from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        allBinaryTiledLayer: AllBinaryTiledLayer = self.getAllBinaryTiledLayer()
        return java_super_call(super(), "getCellPositionAtXY", x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP())
    

    def getCellPositionAtXYNoThrow(self, x: int, y: int) -> GeographicMapCellPosition:
        from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        allBinaryTiledLayer: AllBinaryTiledLayer = self.getAllBinaryTiledLayer()
        return java_super_call(super(), "getCellPositionAtXYNoThrow", x + allBinaryTiledLayer.getXP(), y + allBinaryTiledLayer.getYP())
# from javax.microedition.lcdui.Image import Image
# from javax.microedition.lcdui.game.TiledLayer import TiledLayer
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.layer.AllBinaryJ2METiledLayer import AllBinaryJ2METiledLayer
# from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
# from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory import GeographicMapCellPositionBaseFactory
# from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory
# from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
# from org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface import AllBinaryTiledLayerFactoryInterface
# from org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory import CustomMapGeneratorBaseFactory
# from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData import RaceTrackData
# from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties import RaceTrackFrictionProperties
# from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo import RaceTrackInfo
# from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.mapeditor.core.Animation import Animation
# from org.mapeditor.core.Frame import Frame
# from org.mapeditor.core.Tile import Tile
# from org.mapeditor.core.TileLayer import TileLayer
# from org.mapeditor.core.TileSet import TileSet
# from org.mapeditor.core.TiledMap import TiledMap


