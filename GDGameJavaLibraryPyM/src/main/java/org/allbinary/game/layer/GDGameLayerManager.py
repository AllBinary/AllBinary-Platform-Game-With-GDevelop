#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_bases
from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager


@java_inherited_overloads
class GDGameLayerManager(*java_bases(AllBinaryGameLayerManager, GeographicMapCompositeInterface)):
    MAX_LEVEL: int = 7
    def _java_defaults(self):
        vars(self).setdefault("geographicMapInterfaceArray", None)
        vars(self).setdefault("geographicMapCellTypeArray_field", None)
        vars(self).setdefault("layout", 0)

    def _init_fields(self) -> None:
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        self.geographicMapInterfaceArray: list[BasicGeographicMap] = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
        self.geographicMapCellTypeArray_field: list[GeographicMapCellType] = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
        self.layout: int = 0
    

    def __init__(self, backgroundBasicColor: BasicColor, foregroundBasicColor: BasicColor, gameInfo: GameInfo) -> None:
        __class__._java_defaults(self)
        from org.allbinary.game.GameInfo import GameInfo
        from org.allbinary.graphics.color.BasicColor import BasicColor
        super().__init__(backgroundBasicColor, foregroundBasicColor, gameInfo)
        __class__._init_fields(self)
    

    # throws Exception
    def remove(self, layerInterface: AllBinaryLayer) -> None:
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        if layerInterface is None:
            self.logUtil.putF("Remove: null", self, "remove")
            return
        java_super_call(super(), "remove", layerInterface)
    

    def getGeographicMapInterface(self) -> list[BasicGeographicMap]:
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        return self.geographicMapInterfaceArray
    

    def setGeographicMapInterface(self, geographicMapInterfaceArray: list[BasicGeographicMap]) -> None:
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        from org.allbinary.media.graphics.geography.map.GeographicMapEventHandler import GeographicMapEventHandler
        commonStrings: CommonStrings = CommonStrings.getInstance()
        self.logUtil.putF((commonStrings.START if commonStrings.START is not None else "null") + java_str(self), self, commonStrings.PROCESS)
        self.geographicMapInterfaceArray = geographicMapInterfaceArray
        self.geographicMapCellTypeArray_field = [None] * (len(self.geographicMapInterfaceArray))
        geographicMapEventHandler: GeographicMapEventHandler = GeographicMapEventHandler.getInstance()
        geographicMapEventHandler.fireEvent()
        geographicMapEventHandler.removeAllListeners()
    

    def geographicMapCellTypeArray(self) -> list[GeographicMapCellType]:
        from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
        return self.geographicMapCellTypeArray_field
# from org.allbinary.game.GameInfo import GameInfo
# from org.allbinary.graphics.color.BasicColor import BasicColor
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
# from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
# from org.allbinary.media.graphics.geography.map.GeographicMapEventHandler import GeographicMapEventHandler


