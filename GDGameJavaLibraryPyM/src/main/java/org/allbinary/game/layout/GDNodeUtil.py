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

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class GDNodeUtil:
    instance: GDNodeUtil = None

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.NULL_GDNODE: GDNode = GDNode(-2147483648)
        self.gdNodesList: BasicArrayList = BasicArrayListD()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> GDNodeUtil:
        return GDNodeUtil.instance
    

    def getOrCreateInstance(self, index: int) -> GDNodes:
        from org.allbinary.game.layout.GDNodes import GDNodes
        while index > (_jw if (_jw := self.gdNodesList.size() - 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            self.gdNodesList.add(GDNodes())
        return self.gdNodesList.get(index)
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
from org.allbinary.game.layout.GDNode import GDNode


def _GDNodeUtil_instance() -> object:
    return GDNodeUtil()

lazy_static(GDNodeUtil, "instance", _GDNodeUtil_instance)

