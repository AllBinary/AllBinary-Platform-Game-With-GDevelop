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
# package org.allbinary.game.layer.special

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


class TempMovementBehaviorFactory:
    instance: TempMovementBehaviorFactory = None

    def _init_fields(self) -> None:
        self.movementBehavior: TempMovementBehavior = TempMovementBehavior.NULL_TEMP_MOVEMENT_BEHAVIOR

    def __init__(self) -> None:
        __class__._init_fields(self)
    

    @staticmethod
    def getInstance() -> TempMovementBehaviorFactory:
        return TempMovementBehaviorFactory.instance
from org.allbinary.game.layer.special.TempMovementBehavior import TempMovementBehavior


def _TempMovementBehaviorFactory_instance() -> object:
    return TempMovementBehaviorFactory()

lazy_static(TempMovementBehaviorFactory, "instance", _TempMovementBehaviorFactory_instance)

