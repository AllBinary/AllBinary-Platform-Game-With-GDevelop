# Generated Code Do Not Modify
# package org.allbinary.game.layer.behavior
class_name GDBehaviorUtil
extends JObject

const jinterfaces_GDBehaviorUtil = " "
const jclassname_GDBehaviorUtil = "org.allbinary.game.layer.behavior.GDBehaviorUtil"
var PATHFINDING_BEHAVIOR_INDEX = 0
var DRAGGABLE_BEHAVIOR_INDEX = 1
var PHYSICS2_BEHAVIOR_INDEX = 2
var TOPDOWNMOVEMENT_BEHAVIOR_INDEX = 0
var SPRITEPROJECTION_BEHAVIOR_INDEX = 0
var MAX = 0
static var instance = null
static func jget_instance():
    jclinit_GDBehaviorUtil()
    return instance
static func jset_instance(value):
    jclinit_GDBehaviorUtil()
    instance = value
    return value

static var jclinitstate_GDBehaviorUtil = false
static func jclinit_GDBehaviorUtil():
    if jclinitstate_GDBehaviorUtil:
        return
    jclinitstate_GDBehaviorUtil = true
    instance = GDBehaviorUtil.new().jinit_GDBehaviorUtil_0()

func jfields_GDBehaviorUtil():
    self.TOPDOWNMOVEMENT_BEHAVIOR_INDEX = (((int(self.PHYSICS2_BEHAVIOR_INDEX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.SPRITEPROJECTION_BEHAVIOR_INDEX = (((int(self.TOPDOWNMOVEMENT_BEHAVIOR_INDEX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.MAX = (((int(self.SPRITEPROJECTION_BEHAVIOR_INDEX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    return self

func jinit_GDBehaviorUtil_0():
    jclinit_GDBehaviorUtil()
    super.jinit_JObject_0()
    self.jfields_GDBehaviorUtil()
    return self

static func getInstance_0():
    jclinit_GDBehaviorUtil()
    return GDBehaviorUtil.instance

func getInstance_1(index):
    if (index == self.PATHFINDING_BEHAVIOR_INDEX):
        return PathFindingBehavior.getInstance_0()
    elif (index == self.DRAGGABLE_BEHAVIOR_INDEX):
        return DraggableBehavior.getInstance_0()
    else:
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()

