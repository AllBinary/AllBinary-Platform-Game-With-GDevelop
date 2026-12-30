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
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string


class CallCountGDNodeStats:

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.TOTAL_CALLS: str = "total calls: "
        self.SIZE: int = 16
        self.totalCalls: list[list[int]] = [[0] * (15000) for _ in range(self.SIZE)]

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def reset(self) -> None:
        for index2 in range(0, self.SIZE):
            for index in range(0, 15000):
                self.totalCalls[index2][index] = 0
    

    def push(self, index: int, name: int) -> None:
        self.totalCalls[index][name] = self.totalCalls[index][name] + 1 if self.totalCalls[index][name] != 9223372036854775807 else -9223372036854775808
    

    def log(self, stringBuilder: StringMaker) -> None:
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.string.CommonSeps import CommonSeps
        commonStrings: CommonStrings = CommonStrings.getInstance()
        commonSeps: CommonSeps = CommonSeps.getInstance()
        stringBuilder.delete(0, stringBuilder.length())
        stringBuilder.append(self.TOTAL_CALLS)
        for index in range(0, self.SIZE):
            for index2 in range(0, 15000):
                if self.totalCalls[index][index2] > 20:
                    stringBuilder.appendint(index)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(index2)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendlong(self.totalCalls[index][index2])
        stringBuilder.append(commonSeps.NEW_LINE)
        if stringBuilder.length() > (_jw if (_jw := len(self.TOTAL_CALLS) + 1) <= 1073741823 and _jw >= -1073741823 else ((_jw + 0x80000000) & 0xFFFFFFFF) - 0x80000000):
            self.logUtil.putF(str(stringBuilder), self, commonStrings.PROCESS)
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.string.CommonSeps import CommonSeps


