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
from org.allbinary.game.resource.ResourceInitialization import ResourceInitialization


@java_inherited_overloads
class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization(ResourceInitialization):
    

    def __init__(self) -> None:
        super().__init__()
    

    # throws Exception
    def init(self) -> None:
        from org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory import GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory import GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory import GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory import TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
        from org.allbinary.input.motion.button.TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory import TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory())
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS))
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory())
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory())
# from org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory import GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
# from org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory import GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
# from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
# from org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory import GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
# from org.allbinary.input.motion.button.TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory import TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
# from org.allbinary.input.motion.button.TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory import TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory


