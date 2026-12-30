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
# package org.allbinary.logic.system.security.licensing

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.logic.system.security.licensing.AbeClientInformation import AbeClientInformation


@java_inherited_overloads
class GDGamePCClientInformation(AbeClientInformation):
    instance: GDGamePCClientInformation = None
    PC_DESC: str = "PC"
    

    def __init__(self) -> None:
        from org.allbinary.string.CommonSeps import CommonSeps
        from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
        super().__init__((_js if (_js := GDGameSoftwareInfo.getInstance().getName()) is not None else "null") + (GDGamePCClientInformation.PC_DESC if GDGamePCClientInformation.PC_DESC is not None else "null"), GDGameSoftwareInfo.getInstance().getVersion(), (_js if (_js := GDGameSoftwareInfo.getInstance().getName()) is not None else "null") + (GDGamePCClientInformation.PC_DESC if GDGamePCClientInformation.PC_DESC is not None else "null") + (_js if (_js := CommonSeps.getInstance().SPACE) is not None else "null") + java_str(GDGameSoftwareInfo.getInstance().getVersion()), GDGameSoftwareInfo.getInstance().toShortString())
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo


def _GDGamePCClientInformation_instance() -> object:
    return GDGamePCClientInformation()

lazy_static(GDGamePCClientInformation, "instance", _GDGamePCClientInformation_instance)

