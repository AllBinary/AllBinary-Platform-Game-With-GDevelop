# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# package org.allbinary.game.map

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface import AllBinaryTiledLayerFactoryInterface


class GDTiledLayerFactory(AllBinaryTiledLayerFactoryInterface):

    def _init_fields(self) -> None:
        if "tileLayer" not in vars(self): self.tileLayer: TileLayer = None
        if "map" not in vars(self): self.map: TiledMap = None
        if "tileSetImage" not in vars(self): self.tileSetImage: Image = None
        if "debugColor" not in vars(self): self.debugColor: BasicColor = None
        if "useAsMiniAllBinaryTiledLayerLateInit" not in vars(self): self.useAsMiniAllBinaryTiledLayerLateInit: AllBinaryTiledLayer = None
    

    def __init__(self, tileLayer: TileLayer, cellTypeIdToGeographicMapCellType: list[int], map: TiledMap, tileSetImage: Image, debugColor: BasicColor) -> None:
        from javax.microedition.lcdui.Image import Image
        from org.allbinary.graphics.color.BasicColor import BasicColor
        from org.mapeditor.core.TileLayer import TileLayer
        from org.mapeditor.core.TiledMap import TiledMap
        __class__._init_fields(self)
        self.tileLayer = tileLayer
        self.map = map
        self.tileSetImage = tileSetImage
        self.debugColor = debugColor
    

    # throws Exception
    def getInstance(self, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData) -> AllBinaryTiledLayer:
        from javax.microedition.lcdui.game.TiledLayer import TiledLayer
        from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
        from org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer import PlacementAllBinaryJ2METiledLayer
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData import RaceTrackData
        from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo import RaceTrackInfo
        self.useAsMiniAllBinaryTiledLayerLateInit = PlacementAllBinaryJ2METiledLayer(SmallIntegerSingletonFactory.getInstance().getAt(-1), TiledLayer(self.map.getWidth(), self.map.getHeight(), self.tileSetImage, int((self.map.getTileWidth())), int((self.map.getTileHeight()))), self.tileLayer.getMapArray(), int(self.debugColor))
        return self.useAsMiniAllBinaryTiledLayerLateInit
    

    # throws Exception
    def getMiniInstance(self, raceTrackData: RaceTrackData) -> AllBinaryTiledLayer:
        from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
        from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData import RaceTrackData
        return self.useAsMiniAllBinaryTiledLayerLateInit
# from javax.microedition.lcdui.Image import Image
# from javax.microedition.lcdui.game.TiledLayer import TiledLayer
# from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
# from org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer import PlacementAllBinaryJ2METiledLayer
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData import RaceTrackData
# from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo import RaceTrackInfo
# from org.mapeditor.core.TileLayer import TileLayer
# from org.mapeditor.core.TiledMap import TiledMap


