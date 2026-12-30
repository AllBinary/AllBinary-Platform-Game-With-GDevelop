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


class GDNodes:

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.runnableList: BasicArrayList = BasicArrayListD()

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def process(self) -> None:
        gdNode: GDNode = None
        size2: int = self.runnableList.size()
        for index in range(0, size2):
            gdNode = self.runnableList.get(index)
            gdNode.currentRunnable.run()
    

    def clear(self) -> None:
        from org.allbinary.thread.NullRunnable import NullRunnable
        gdNode: GDNode = None
        size2: int = self.runnableList.size()
        for index in range(0, size2):
            gdNode = self.runnableList.get(index)
            gdNode.currentRunnable = NullRunnable.getInstance()
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.thread.NullRunnable import NullRunnable
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD


