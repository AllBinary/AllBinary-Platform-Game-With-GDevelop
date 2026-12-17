# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
class_name GDConditionWithGroupActions
extends JObject

const jinterfaces_GDConditionWithGroupActions = " "
const jclassname_GDConditionWithGroupActions = "org.allbinary.game.layer.special.GDConditionWithGroupActions"
var groupWithActionsList = null
var actionForGroupsList = null
static var NULL_GD_CONDITION_WITH_GROUP_ACTIONS = null
static func jget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS():
    jclinit_GDConditionWithGroupActions()
    return NULL_GD_CONDITION_WITH_GROUP_ACTIONS
static func jset_NULL_GD_CONDITION_WITH_GROUP_ACTIONS(value):
    jclinit_GDConditionWithGroupActions()
    NULL_GD_CONDITION_WITH_GROUP_ACTIONS = value
    return value

static var jclinitstate_GDConditionWithGroupActions = false
static func jclinit_GDConditionWithGroupActions():
    if jclinitstate_GDConditionWithGroupActions:
        return
    jclinitstate_GDConditionWithGroupActions = true
    NULL_GD_CONDITION_WITH_GROUP_ACTIONS = GDConditionWithGroupActions.new().jinit_GDConditionWithGroupActions_0()

func jfields_GDConditionWithGroupActions():
    self.groupWithActionsList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.actionForGroupsList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDConditionWithGroupActions_0():
    jclinit_GDConditionWithGroupActions()
    super.jinit_JObject_0()
    self.jfields_GDConditionWithGroupActions()
    pass
    return self

func append_1(stringBuilder):
    stringBuilder.append_1("GDConditionWithGroupActions: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = self.groupWithActionsList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuilder.appendint_1(size)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuilder.append_1(CommonSeps.getInstance_0().SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            stringBuilder.append_1(J.d_toString_0(self.groupWithActionsList.get_1(index)))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

