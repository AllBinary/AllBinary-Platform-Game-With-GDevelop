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

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layer.GDGameLayerFactory import GDGameLayerFactory


@java_inherited_overloads
class NullGDGameLayerFactory(GDGameLayerFactory):
    NULL_GD_GAME_LAYER_FACTORY: NullGDGameLayerFactory = None
    

    def __init__(self) -> None:
        from org.allbinary.game.layer.GDRotationBehaviorFactory import GDRotationBehaviorFactory
        from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
        from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
        from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
        from org.allbinary.game.identification.GroupFactory import GroupFactory
        from org.allbinary.graphics.RectangleFactory import RectangleFactory
        from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
        super().__init__(BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance(), GroupFactory.getInstance().NULL_GROUP_ARRAY, BasicArrayListUtil.getInstance().getImmutableInstance(), [NullRotationAnimationFactory.getFactoryInstance()], [NullRotationAnimationFactory.getFactoryInstance()], RectangleFactory.SINGLETON, RectangleFactory.ARRAY_OF_ARRAYS, GDRotationBehaviorFactory.getInstance(), False)
    

    def create(self, gdObject: GDObject) -> GDGameLayer:
        from org.allbinary.game.layout.GDObject import GDObject
        raise RuntimeError()
# from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
# from org.allbinary.animation.BasicAnimationInterfaceFactoryInterface import BasicAnimationInterfaceFactoryInterface
# from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
# from org.allbinary.game.identification.GroupFactory import GroupFactory
# from org.allbinary.game.layout.GDObject import GDObject
# from org.allbinary.graphics.RectangleFactory import RectangleFactory
# from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil


def _NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY() -> object:
    return NullGDGameLayerFactory()

lazy_static(NullGDGameLayerFactory, "NULL_GD_GAME_LAYER_FACTORY", _NullGDGameLayerFactory_NULL_GD_GAME_LAYER_FACTORY)

