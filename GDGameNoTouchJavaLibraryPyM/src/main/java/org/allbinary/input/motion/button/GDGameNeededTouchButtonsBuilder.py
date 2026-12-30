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
# package org.allbinary.input.motion.button

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static
from org.allbinary.input.motion.button.BaseTouchInput import BaseTouchInput


@java_inherited_overloads
class GDGameNeededTouchButtonsBuilder(BaseTouchInput):
    instance: GDGameNeededTouchButtonsBuilder = None
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()

    def __init__(self) -> None:
        __class__._java_defaults(self)
        super().__init__()
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance(sensorGameUpdateProcessor: SensorGameUpdateProcessor) -> BaseTouchInput:
        from org.allbinary.input.gyro.SensorGameUpdateProcessor import SensorGameUpdateProcessor
        return GDGameNeededTouchButtonsBuilder.instance
    

    def build(self) -> None:
        self.logUtil.putF(self.commonStrings.START, self, "build")
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.logic.communication.log.LogFactory import LogFactory
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.input.gyro.SensorGameUpdateProcessor import SensorGameUpdateProcessor


def _GDGameNeededTouchButtonsBuilder_instance() -> object:
    return GDGameNeededTouchButtonsBuilder()

lazy_static(GDGameNeededTouchButtonsBuilder, "instance", _GDGameNeededTouchButtonsBuilder_instance)

