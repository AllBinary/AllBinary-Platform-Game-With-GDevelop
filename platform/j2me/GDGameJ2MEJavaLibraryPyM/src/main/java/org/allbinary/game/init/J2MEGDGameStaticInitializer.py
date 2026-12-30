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

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.init.GDGameStaticInitializer import GDGameStaticInitializer


@java_inherited_overloads
class J2MEGDGameStaticInitializer(GDGameStaticInitializer):
    def _java_defaults(self):
        vars(self).setdefault("platformGameInitialized", False)

    def _init_fields(self) -> None:
        if "platformGameInitialized" not in vars(self): self.platformGameInitialized: bool = False
    

    def __init__(self, resourceInitializationArray: list[ResourceInitialization], portion: int) -> None:
        __class__._java_defaults(self)
        from org.allbinary.game.resource.ResourceInitialization import ResourceInitialization
        super().__init__(resourceInitializationArray, portion)
        __class__._init_fields(self)
    

    # throws Exception
    def initKey(self, portion: int) -> None:
        java_super_call(super(), "initKey", portion)
    

    # throws Exception
    def init(self, abeClientInformation: AbeClientInformationInterface, commandListener: CommandListener, level: int) -> None:
        from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
        from javax.microedition.lcdui.CommandListener import CommandListener
        from org.allbinary.game.configuration.GDGameGameFeatures import GDGameGameFeatures
        from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
        java_super_call(super(), "init", abeClientInformation, commandListener, level)
        if java_predicate(self, "isPlatformGameInitialized"):
            return
        self.setPlatformGameInitialized(True)
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Game Options")
        GDGameGameFeatures().init()
    

    def setPlatformGameInitialized(self, platformGameInitialized: bool) -> None:
        self.platformGameInitialized = platformGameInitialized
    

    def isPlatformGameInitialized(self) -> bool:
        return self.platformGameInitialized
# from org.allbinary.game.resource.ResourceInitialization import ResourceInitialization
# from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
# from javax.microedition.lcdui.CommandListener import CommandListener
# from org.allbinary.game.configuration.GDGameGameFeatures import GDGameGameFeatures
# from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface


