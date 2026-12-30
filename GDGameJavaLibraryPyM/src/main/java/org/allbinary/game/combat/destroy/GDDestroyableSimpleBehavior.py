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
# package org.allbinary.game.combat.destroy

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from org.allbinary.game.combat.destroy.DestroyableSimpleBehavior import DestroyableSimpleBehavior


@java_inherited_overloads
class GDDestroyableSimpleBehavior(DestroyableSimpleBehavior):
    def _java_defaults(self):
        vars(self).setdefault("logUtil", None)

    def _init_fields(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
    

    def __init__(self, ownerLayer: CollidableCompositeLayer) -> None:
        __class__._java_defaults(self)
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        super().__init__(ownerLayer)
        __class__._init_fields(self)
    

    def setDestroyed(self, destroyed: bool) -> None:
        java_super_call(super(), "setDestroyed", destroyed)
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.logic.communication.log.LogUtil import LogUtil


