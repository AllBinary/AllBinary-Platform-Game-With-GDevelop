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
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.init.BasicBuildGameInitializerFactory import BasicBuildGameInitializerFactory


@java_inherited_overloads
class GDGameStaticInitializerFactory(BasicBuildGameInitializerFactory):
    STATIC: GameInitializationInterface = None

    def __init__(self) -> None:
        super().__init__()
    

    def getInstance(self) -> GameInitializationInterface:
        return GDGameStaticInitializerFactory.STATIC
# from org.allbinary.game.resource.ResourceInitialization import ResourceInitialization
# from org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization import GDGameJ2MEEarlyResourceInitialization


def _GDGameStaticInitializerFactory_STATIC() -> object:
    from org.allbinary.game.init.J2MEGDGameStaticInitializer import J2MEGDGameStaticInitializer
    from org.allbinary.game.init.GDGameResourceInitialization import GDGameResourceInitialization
    from org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization import GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization
    from org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization import GDGameJ2MEAnimationInterfaceFactoryResourceInitialization
    from org.allbinary.game.resource.ResourceInitialization import ResourceInitialization
    from org.allbinary.game.resource.GDGameJ2MEEarlyResourceInitialization import GDGameJ2MEEarlyResourceInitialization
    return J2MEGDGameStaticInitializer([GDGameJ2MEEarlyResourceInitialization(), GDGameResourceInitialization(), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization(), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()], 15)

lazy_static(GDGameStaticInitializerFactory, "STATIC", _GDGameStaticInitializerFactory_STATIC)

