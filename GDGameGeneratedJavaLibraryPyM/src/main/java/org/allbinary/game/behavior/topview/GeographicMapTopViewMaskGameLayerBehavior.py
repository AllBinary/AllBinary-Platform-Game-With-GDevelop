# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior import GeographicMapTopViewLayerBehavior


@java_inherited_overloads
class GeographicMapTopViewMaskGameLayerBehavior(GeographicMapTopViewLayerBehavior):
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)
        vars(self).setdefault("gravityUtil", None)
        vars(self).setdefault("geographicMapBehavior", None)
        vars(self).setdefault("unsafeGeographicMapCellPositionList", None)
        vars(self).setdefault("unsafePossibleGeographicMapCellPositionList", None)
        vars(self).setdefault("autoStepBlocks", False)

    def _init_fields(self) -> None:
        from org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior import MultiGeographicMapBehavior
        from org.allbinary.game.physics.acceleration.GravityUtil import GravityUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.gravityUtil: GravityUtil = GravityUtil.getInstance()
        self.geographicMapBehavior: MultiGeographicMapBehavior = MultiGeographicMapBehavior()
        self.unsafeGeographicMapCellPositionList: BasicArrayList = BasicArrayListD()
        self.unsafePossibleGeographicMapCellPositionList: BasicArrayList = BasicArrayListD()
        if "autoStepBlocks" not in vars(self): self.autoStepBlocks: bool = False
    

    def __init__(self, maxGravityActionIndex: int, autoStepBlocks: bool, offsetY: int) -> None:
        __class__._java_defaults(self)
        super().__init__(maxGravityActionIndex)
        __class__._init_fields(self)
        self.autoStepBlocks = autoStepBlocks
    

    # throws Exception
    def gravity(self, velocityProperties: VelocityProperties, geographicMapInterfaceArray: list[BasicGeographicMap], geographicMapCellTypeArray: list[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition) -> None:
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        if geographicMapCellPosition is not SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
            self.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            hasSolidBlock: bool = self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if not (hasSolidBlock):
                self.gravityUtil.process(velocityProperties, self.gravityUtil.GAME_GRAVITY_VELOCITY)
                velocityProperties.limitXYToForwardAndReverseMaxVelocity()
                self.gravity()
            else:
                pass
    _declared_gravity = gravity
    def gravity(self, *args, **kwargs):
        if len(args) + len(kwargs) == 4 and (kwargs or (True and (args[0] is None or any(base.__name__ == "VelocityProperties" for base in type(args[0]).__mro__)) and (args[1] is None or isinstance(args[1], list)) and (args[2] is None or isinstance(args[2], list)) and (args[3] is None or any(base.__name__ == "GeographicMapCellPosition" for base in type(args[3]).__mro__)))): return __class__._declared_gravity(self, *args, **kwargs)
        return super().gravity(*args, **kwargs)
    

    # throws Exception
    def get(self, geographicMapInterfaceArray: list[BasicGeographicMap], geographicMapCellPositionList: BasicArrayList, layer: AllBinaryLayer, x: int, y: int) -> BasicArrayList:
        from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.view.ViewPositionBase import ViewPositionBase
        customGameLayer: GDCustomGameLayer = layer
        frame: int = customGameLayer.getIndexedAnimationInterface().getFrame()
        maskRectangle: Rectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
        maskPoint: GPoint = maskRectangle.getPoint()
        viewPosition: ViewPositionBase = customGameLayer.getViewPosition()
        viewX: int = viewPosition.getX()
        viewY: int = viewPosition.getY()
        xCellPosition: int = viewX + maskPoint.getX() + (_jw if (_jw := -x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        yCellPosition: int = viewY + maskPoint.getY() + (_jw if (_jw := -y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        x2CellPosition: int = viewX + maskPoint.getX() + (_jw if (_jw := -x) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maskRectangle.getWidth()
        y2CellPosition: int = viewY + maskPoint.getY() + (_jw if (_jw := -y) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + maskRectangle.getHeight()
        return geographicMapInterfaceArray[0].getCellPositionAtNoThrow(xCellPosition, yCellPosition, x2CellPosition, y2CellPosition, geographicMapCellPositionList)
    

    # throws Exception
    def getLeftPosition(self, geographicMapInterfaceArray: list[BasicGeographicMap], layer: AllBinaryLayer) -> GeographicMapCellPosition:
        from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.view.ViewPositionBase import ViewPositionBase
        customGameLayer: GDCustomGameLayer = layer
        frame: int = customGameLayer.getIndexedAnimationInterface().getFrame()
        maskRectangle: Rectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
        maskPoint: GPoint = maskRectangle.getPoint()
        viewPosition: ViewPositionBase = customGameLayer.getViewPosition()
        viewX: int = viewPosition.getX()
        viewY: int = viewPosition.getY()
        xCellPosition: int = viewX + maskPoint.getX()
        yCellPosition: int = viewY + maskPoint.getY() + maskRectangle.getHeight()
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    

    # throws Exception
    def getRightPosition(self, geographicMapInterfaceArray: list[BasicGeographicMap], layer: AllBinaryLayer) -> GeographicMapCellPosition:
        from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
        from org.allbinary.graphics.GPoint import GPoint
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.view.ViewPositionBase import ViewPositionBase
        customGameLayer: GDCustomGameLayer = layer
        frame: int = customGameLayer.getIndexedAnimationInterface().getFrame()
        maskRectangle: Rectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
        maskPoint: GPoint = maskRectangle.getPoint()
        viewPosition: ViewPositionBase = customGameLayer.getViewPosition()
        viewX: int = viewPosition.getX()
        viewY: int = viewPosition.getY()
        xCellPosition: int = viewX + maskPoint.getX() + maskRectangle.getWidth()
        yCellPosition: int = viewY + maskPoint.getY() + maskRectangle.getHeight()
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    

    # throws Exception
    def getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(self, geographicMapInterfaceArray: list[BasicGeographicMap], geographicMapCellTypeArray: list[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int, y: int) -> GeographicMapCellPosition:
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        geographicMapCellPositionList: BasicArrayList = self.unsafeGeographicMapCellPositionList
        self.get(geographicMapInterfaceArray, geographicMapCellPositionList, layer, x, y)
        geographicMapCellPosition: GeographicMapCellPosition = self.getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        if geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        else:
            pass
        return geographicMapCellPosition
    

    # throws Exception
    def getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(self, geographicMapInterfaceArray: list[BasicGeographicMap], geographicMapCellTypeArray: list[GeographicMapCellType], geographicMapCellPositionList: BasicArrayList, velocityProperties: VelocityProperties, layer: AllBinaryLayer) -> GeographicMapCellPosition:
        from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        from org.allbinary.util.BasicArrayList import BasicArrayList
        self.unsafePossibleGeographicMapCellPositionList.clear()
        if geographicMapCellPositionList.size() > 0:
            size: int = geographicMapCellPositionList.size()
            for index in range(0, size):
                possibleStepGeographicMapCellPosition: GeographicMapCellPosition = geographicMapCellPositionList.get(index)
                tiledLayer: AllBinaryTiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer()
                if possibleStepGeographicMapCellPosition.getColumn() > 0 and possibleStepGeographicMapCellPosition.getRow() > 0 and possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() and possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows():
                    self.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                    hasSolidBlock: bool = self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    hasOffMap: bool = self.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)
                    if hasSolidBlock or hasOffMap:
                        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    else:
                        self.unsafePossibleGeographicMapCellPositionList.add(possibleStepGeographicMapCellPosition)
            if self.unsafePossibleGeographicMapCellPositionList.size() > 0:
                return self.unsafePossibleGeographicMapCellPositionList.get(0)
        else:
            pass
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    

    # throws Exception
    def moveAndLand(self, geographicMapInterfaceArray: list[BasicGeographicMap], geographicMapCellTypeArray: list[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition, velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int, y: int) -> None:
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        if geographicMapCellPosition is not SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
            topViewCharacterInterface: TopViewCharacterInterface = (layer)
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        else:
            pass
    

    # throws Exception
    def move(self, geographicMapInterfaceArray: list[BasicGeographicMap], geographicMapCellTypeArray: list[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int, y: int) -> bool:
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        geographicMapCellPosition: GeographicMapCellPosition = self.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        self.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if geographicMapCellPosition is SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
            return False
        else:
            return True
    

    # throws Exception
    def left(self, geographicMapInterfaceArray: list[BasicGeographicMap], geographicMapCellTypeArray: list[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer) -> None:
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        geographicMapCellPosition: GeographicMapCellPosition = self.getLeftPosition(geographicMapInterfaceArray, layer)
        if geographicMapCellPosition is not SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
            possibleStepGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1)
            self.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            hasSolidBlock: bool = self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            topViewCharacterInterface: TopViewCharacterInterface = (layer)
            if hasSolidBlock:
                if self.autoStepBlocks:
                    topViewCharacterInterface.leftp()
                else:
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
            else:
                topViewCharacterInterface.leftp()
    

    # throws Exception
    def right(self, geographicMapInterfaceArray: list[BasicGeographicMap], geographicMapCellTypeArray: list[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer) -> None:
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
        geographicMapCellPosition: GeographicMapCellPosition = self.getRightPosition(geographicMapInterfaceArray, layer)
        if geographicMapCellPosition is not SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION:
            possibleStepGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() - 1)
            self.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            hasSolidBlock: bool = self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            topViewCharacterInterface: TopViewCharacterInterface = (layer)
            if hasSolidBlock:
                if self.autoStepBlocks:
                    topViewCharacterInterface.rightp()
                else:
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
            else:
                topViewCharacterInterface.rightp()
# from org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior import MultiGeographicMapBehavior
# from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
# from org.allbinary.game.layer.GDCustomGameLayer import GDCustomGameLayer
# from org.allbinary.game.physics.acceleration.GravityUtil import GravityUtil
# from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
# from org.allbinary.graphics.GPoint import GPoint
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
# from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
# from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
# from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.view.ViewPositionBase import ViewPositionBase


