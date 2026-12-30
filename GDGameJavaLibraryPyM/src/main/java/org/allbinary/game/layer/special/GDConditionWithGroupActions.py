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
# package org.allbinary.game.layer.special

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import lazy_static


class GDConditionWithGroupActions:
    NULL_GD_CONDITION_WITH_GROUP_ACTIONS: GDConditionWithGroupActions = None

    def _init_fields(self) -> None:
        from org.allbinary.util.BasicArrayListD import BasicArrayListD
        self.groupWithActionsList: BasicArrayList = BasicArrayListD()
        self.actionForGroupsList: BasicArrayList = BasicArrayListD()
    

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def append(self, stringBuilder: StringMaker) -> None:
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.string.CommonSeps import CommonSeps
        stringBuilder.append("GDConditionWithGroupActions: ")
        size: int = self.groupWithActionsList.size()
        stringBuilder.appendint(size)
        stringBuilder.append(CommonSeps.getInstance().SPACE)
        for index in range(0, size):
            stringBuilder.append(str(self.groupWithActionsList.get(index)))
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD


def _GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS() -> object:
    return GDConditionWithGroupActions()

lazy_static(GDConditionWithGroupActions, "NULL_GD_CONDITION_WITH_GROUP_ACTIONS", _GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)

