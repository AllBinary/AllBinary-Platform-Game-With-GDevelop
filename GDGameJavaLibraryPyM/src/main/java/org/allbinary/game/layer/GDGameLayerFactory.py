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

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int


class GDGameLayerFactory:

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        if "behaviorList" not in vars(self): self.behaviorList: BasicArrayList = None
        if "groupInterface" not in vars(self): self.groupInterface: list[Group] = None
        if "animationInterfaceFactoryInterfaceArray" not in vars(self): self.animationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface] = None
        if "proceduralAnimationInterfaceFactoryInterfaceArray" not in vars(self): self.proceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface] = None
        if "layerInfo" not in vars(self): self.layerInfo: Rectangle = None
        if "rectangleArrayOfArrays" not in vars(self): self.rectangleArrayOfArrays: list[list[Rectangle]] = None
        if "animationBehaviorFactory" not in vars(self): self.animationBehaviorFactory: GDAnimationBehaviorBaseFactory = None
        if "gameLayerList" not in vars(self): self.gameLayerList: BasicArrayList = None
        if "gameLayerDestroyedList" not in vars(self): self.gameLayerDestroyedList: BasicArrayList = None
        if "resetAnimationBehavior" not in vars(self): self.resetAnimationBehavior: bool = False
    

    def __init__(self, gameLayerList: BasicArrayList, gameLayerDestroyedList: BasicArrayList, groupInterface: list[Group], behaviorList: BasicArrayList, animationInterfaceFactoryInterfaceArray: list[AnimationInterfaceFactoryInterface], proceduralAnimationInterfaceFactoryInterfaceArray: list[BasicAnimationInterfaceFactoryInterface], layerInfo: Rectangle, rectangleArrayOfArrays: list[list[Rectangle]], animationBehaviorFactory: GDAnimationBehaviorBaseFactory, resetAnimationBehavior: bool) -> None:
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.game.identification.Group import Group
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.util.BasicArrayList import BasicArrayList
        __class__._init_fields(self)
        self.groupInterface = groupInterface
        self.behaviorList = behaviorList
        self.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray
        self.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray
        self.layerInfo = layerInfo
        self.rectangleArrayOfArrays = rectangleArrayOfArrays
        self.animationBehaviorFactory = animationBehaviorFactory
        self.gameLayerList = gameLayerList
        self.gameLayerDestroyedList = gameLayerDestroyedList
        self.resetAnimationBehavior = resetAnimationBehavior
    

    # throws Exception
    def create(self, layoutIndex: int, name: str, gdObject: GDObject, scaleX: float, scaleY: float, collidableBehavior: GDConditionWithGroupActions) -> GDGameLayer:
        from org.allbinary.game.layer.GDGameLayer import GDGameLayer
        from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
        from org.allbinary.game.layout.GDObject import GDObject
        from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
        from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
        from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
        from org.allbinary.graphics.PointFactory import PointFactory
        from org.allbinary.graphics.Rectangle import Rectangle
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.view.ViewPosition import ViewPosition
        if not (name.startswith(gdObject.name)):
            animationName: str = (str(self.animationInterfaceFactoryInterfaceArray[0]) if len(self.animationInterfaceFactoryInterfaceArray) > 0 else "empty")
            self.logUtil.put(str(StringMaker().append(name).append(" GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(len(self.animationInterfaceFactoryInterfaceArray)).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName)), self, "create", Exception())
        rectangle: Rectangle = Rectangle(PointFactory.getInstance().ZERO_ZERO, int((self.layerInfo.getWidth() * scaleX)), int((self.layerInfo.getHeight() * scaleY)))
        gdObject.updateScale(scaleX, scaleY)
        gameLayer: GDGameLayer = GDGameLayer(NullAnimationFactory.getFactoryInstance().getInstance(0), self.gameLayerList, self.gameLayerDestroyedList, self.behaviorList, VelocityProperties(9600, 9600), RemoteInfo.REMOTE_INFO, self.groupInterface, name, self.animationInterfaceFactoryInterfaceArray, self.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, self.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, self.animationBehaviorFactory.create(), self.resetAnimationBehavior)
        return gameLayer
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
# from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.layer.special.GDConditionWithGroupActions import GDConditionWithGroupActions
# from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
# from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
# from org.allbinary.graphics.PointFactory import PointFactory
# from org.allbinary.graphics.Rectangle import Rectangle
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.view.ViewPosition import ViewPosition


