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


class CallStackGDNodeStats:

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.SIZE: int = 16
        self.callStack: list[list[int]] = [[0] * (6000) for _ in range(self.SIZE)]
        self.total: int = 0

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    def reset(self) -> None:
        for index2 in range(0, self.SIZE):
            for index in range(0, self.total):
                self.callStack[index2][index] = 0
        self.total = 0
    

    def push(self, index: int, name: int) -> None:
        self.callStack[index][(setattr(self, "total", _jo1 + 1 if (_jo1 := self.total) < 1073741823 else (_jo1 + 1 if _jo1 != 2147483647 else -2147483648)) or _jo1)] = name
    

    def log(self, stringBuilder: StringMaker, anyType: object) -> None:
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.string.CommonSeps import CommonSeps
        commonStrings: CommonStrings = CommonStrings.getInstance()
        commonSeps: CommonSeps = CommonSeps.getInstance()
        stringBuilder.delete(0, stringBuilder.length())
        for index2 in range(0, self.total):
            for index in range(0, self.SIZE):
                if self.callStack[index][index2] != 0:
                    stringBuilder.appendint(index2)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(index)
                    stringBuilder.append(commonSeps.COLON)
                    stringBuilder.appendint(self.callStack[index][index2])
                    stringBuilder.append(commonSeps.SEMICOLON)
                    if stringBuilder.length() > 256:
                        self.logUtil.putF(str(stringBuilder), anyType, commonStrings.PROCESS)
                        stringBuilder.delete(0, stringBuilder.length())
        if stringBuilder.length() > 0:
            self.logUtil.putF(str(stringBuilder), anyType, commonStrings.PROCESS)
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.string.CommonSeps import CommonSeps


