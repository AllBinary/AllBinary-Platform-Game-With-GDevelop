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
# package org.allbinary.game.init

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.init.GDGameStaticInitializer import GDGameStaticInitializer


@java_inherited_overloads
class J2MEGDGameStaticInitializer(GDGameStaticInitializer):
    

    def __init__(self, resourceInitializationArray: list[ResourceInitialization], portion: int) -> None:
        from org.allbinary.game.resource.ResourceInitialization import ResourceInitialization
        super().__init__(resourceInitializationArray, portion)
    

    # throws Exception
    def initFeatureResources(self) -> None:
        from org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory import GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS))
# from org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory import GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
# from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
# from org.allbinary.game.resource.ResourceInitialization import ResourceInitialization


