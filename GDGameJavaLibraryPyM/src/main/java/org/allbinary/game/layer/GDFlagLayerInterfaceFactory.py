# 
# To change this template, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.layer.LayerInterfaceFactoryInterface import LayerInterfaceFactoryInterface


class GDFlagLayerInterfaceFactory(LayerInterfaceFactoryInterface):
    instance: GDFlagLayerInterfaceFactory = None
    NAME: str = "GDFlagLayerInterfaceFactory"

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.index: int = 0
    

    @staticmethod
    def getInstance() -> GDFlagLayerInterfaceFactory:
        return GDFlagLayerInterfaceFactory.instance
    

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    # throws Exception
    def getNextInstance(self, hashtable: ABHashtable[object, object], x: int, y: int, z: int) -> AllBinaryLayer:
        from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory
        from org.allbinary.game.layer.GDRotationBehaviorFactory import GDRotationBehaviorFactory
        from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
        from org.allbinary.game.identification.Group import Group
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.graphics.RectangleFactory import RectangleFactory
        from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.util.ABHashtable import ABHashtable
        from org.allbinary.util.BasicArrayList import BasicArrayList
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        gameLayerList: BasicArrayList = BasicArrayListD()
        gameLayerDestroyedList: BasicArrayList = BasicArrayListD()
        behaviorList: BasicArrayList = BasicArrayListD()
        groupInterface: list[Group] = []
        animationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = [NullRotationAnimationFactory.getFactoryInstance()]
        proceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = [NullRotationAnimationFactory.getFactoryInstance()]
        layerInfo: Rectangle = RectangleFactory.SINGLETON
        rectangleArrayOfArrays: list[list[Rectangle]] = RectangleFactory.ARRAY_OF_ARRAYS
        gameLayerFactory: GDGameLayerFactory = GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), False)
        gdObject: GDObject = GDObject(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().EMPTY_STRING)
        (getattr(gdObject, "set_j4_2", gdObject.set) if type(gdObject).__name__ == "GDObject" else gdObject.set)(StringUtil.getInstance().EMPTY_STRING, x, y, z)
        layer: GDGameLayer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0, 0.0, GDConditionWithGroupActions())
        layer.setAllBinaryGameLayerManager(hashtable.get(AllBinaryGameLayerManager.ID))
        return layer
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.graphics.RectangleFactory import RectangleFactory
# from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.util.ABHashtable import ABHashtable
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD


def _GDFlagLayerInterfaceFactory_instance() -> object:
    return GDFlagLayerInterfaceFactory()

lazy_static(GDFlagLayerInterfaceFactory, "instance", _GDFlagLayerInterfaceFactory_instance)

