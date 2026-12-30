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

from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round


class GDGameNeededTouchButtonsBuilder:
    

    @staticmethod
    def getInstance(sensorGameUpdateProcessor: SensorGameUpdateProcessor) -> BaseTouchInput:
        from org.allbinary.input.motion.button.TouchScreenFactory import TouchScreenFactory
        from org.allbinary.input.motion.button.GDGameNeededMultiTouchButtonsBuilder import GDGameNeededMultiTouchButtonsBuilder
        from org.allbinary.input.motion.button.GDGameNeededMultiTouchButtonsBuilder import GDGameNeededMultiTouchButtonsBuilder
        from org.allbinary.input.motion.button.GDGameNeededWithSensorTouchButtonsBuilder import GDGameNeededWithSensorTouchButtonsBuilder
        from org.allbinary.input.gyro.SensorGameUpdateProcessor import SensorGameUpdateProcessor
        if java_predicate(sensorGameUpdateProcessor, "isAnySensor"):
            return GDGameNeededWithSensorTouchButtonsBuilder()
        elif java_predicate(TouchScreenFactory.getInstance(), "isMultiTouch"):
            return GDGameNeededMultiTouchButtonsBuilder()
        else:
            return GDGameNeededMultiTouchButtonsBuilder()
# from org.allbinary.input.gyro.SensorGameUpdateProcessor import SensorGameUpdateProcessor


