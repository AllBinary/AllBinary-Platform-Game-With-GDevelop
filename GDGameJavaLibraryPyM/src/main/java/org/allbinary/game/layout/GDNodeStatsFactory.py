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
# package org.allbinary.game.layout

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats


@java_inherited_overloads
class GDNodeStatsFactory(BaseGDNodeStats):
    instance: BaseGDNodeStats = None
    def _java_defaults(self):
        vars(self).setdefault("callCountGDNodeStats", None)
        vars(self).setdefault("callStackGDNodeStats", None)

    def _init_fields(self) -> None:
        self.callCountGDNodeStats: CallCountGDNodeStats = CallCountGDNodeStats()
        self.callStackGDNodeStats: CallStackGDNodeStats = CallStackGDNodeStats()

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> BaseGDNodeStats:
        return GDNodeStatsFactory.instance
    

    def reset(self) -> None:
        self.callCountGDNodeStats.reset()
        self.callStackGDNodeStats.reset()
    

    def push(self, index: int, name: int) -> None:
        self.callCountGDNodeStats.push(index, name)
        self.callStackGDNodeStats.push(index, name)
    

    def log(self, stringBuilder: StringMaker, anyType: object) -> None:
        from org.allbinary.logic.string.StringMaker import StringMaker
        self.callCountGDNodeStats.log(stringBuilder)
        self.callStackGDNodeStats.log(stringBuilder, anyType)
# from org.allbinary.logic.string.StringMaker import StringMaker
from org.allbinary.game.layout.CallCountGDNodeStats import CallCountGDNodeStats
from org.allbinary.game.layout.CallStackGDNodeStats import CallStackGDNodeStats


def _GDNodeStatsFactory_instance() -> object:
    from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
    return BaseGDNodeStats()

lazy_static(GDNodeStatsFactory, "instance", _GDNodeStatsFactory_instance)

