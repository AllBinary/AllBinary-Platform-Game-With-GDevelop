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

from java.lang.JavaRuntimeStatic import java_super_call
from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from java.lang.JavaRuntimeStatic import java_index_of, java_trim, java_new_string, java_string_call, java_parse_int
from org.allbinary.game.collision.CollidableBaseBehavior import CollidableBaseBehavior


@java_inherited_overloads
class GDWithAllBinaryCollidableBehavior(CollidableBaseBehavior):
    def _java_defaults(self):
        vars(self).setdefault("conditionWIthGroupActions", None)
        vars(self).setdefault("IS_COLLISION", None)

    def _init_fields(self) -> None:
        if "conditionWIthGroupActions" not in vars(self): self.conditionWIthGroupActions: GDConditionWithGroupActions = None
        self.IS_COLLISION: str = "isCollision"
    

    def __init__(self, collidableBehavior: GDConditionWithGroupActions, collidable: bool) -> None:
        __class__._java_defaults(self)
        super().__init__(collidable)
        __class__._init_fields(self)
        self.conditionWIthGroupActions = collidableBehavior
    

    def isCollision(self, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) -> bool:
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        gdWithAllBinaryCollidableBehavior: GDWithAllBinaryCollidableBehavior = (collisionLayer.getCollidableInferface())
        if gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0:
            if ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0]:
                if ownerLayer is not collisionLayer:
                    return java_super_call(super(), "isCollision", ownerLayer, collisionLayer)
        else:
            pass
        return False
    

    # throws Exception
    def collide(self, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) -> None:
        from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
        from org.allbinary.game.identification.Group import Group
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        from org.allbinary.game.layout.GDNode import GDNode
        if java_predicate((collisionLayer), "isDestroyed"):
            return
        if java_predicate((ownerLayer), "isDestroyed"):
            return
        if self.conditionWIthGroupActions.groupWithActionsList.size() > 0:
            groupInterfaceArray: list[Group] = collisionLayer.getGroupInterface()
            size: int = len(groupInterfaceArray)
            indexOfGroup: int = 0
            node: GDNode = None
            for index in range(0, size):
                indexOfGroup = self.conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index])
                if indexOfGroup >= 0:
                    node = (self.conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup))
                    tempGameLayerUtil: TempGameLayerUtil = TempGameLayerUtil.getInstance()
                    tempGameLayerUtil.clear()
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer
                    tempGameLayerUtil.clear2()
        else:
            pass
    

    def isCollisionInterface(self, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface) -> bool:
        from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
        ForcedLogUtil.log("No Longer Used", self)
        return False
    

    # throws Exception
    def collideInterface(self, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableInterfaceCompositeInterface) -> None:
        from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
        ForcedLogUtil.log("No Longer Used", self)
    

    def toString(self, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer, stringBuilder: StringMaker) -> str:
        from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
        from org.allbinary.logic.string.StringMaker import StringMaker
        from org.allbinary.logic.string.StringUtil import StringUtil
        stringUtil: StringUtil = StringUtil.getInstance()
        size: int = len(ownerLayer.getGroupInterface())
        for index in range(0, size):
            stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface()[index]))
        stringBuilder.append(" != ")
        size = len(collisionLayer.getGroupInterface())
        for index in range(0, size):
            stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface()[index]))
        return str(stringBuilder)
# from org.allbinary.game.collision.CollidableInterfaceCompositeInterface import CollidableInterfaceCompositeInterface
# from org.allbinary.game.identification.Group import Group
# from org.allbinary.game.identification.GroupInterface import GroupInterface
# from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.logic.string.StringUtil import StringUtil


