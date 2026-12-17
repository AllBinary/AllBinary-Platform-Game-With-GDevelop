# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDNode
extends JObject

const jinterfaces_GDNode = " "
const jclassname_GDNode = "org.allbinary.game.layout.GDNode"
var logUtil = null
var commonStrings = null
var nodeStatsFactory_pGDNode = null
var currentRunnable = null
var name_pGDNode = 0

func jfields_GDNode():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.nodeStatsFactory_pGDNode = GDNodeStatsFactory.getInstance_0()
    self.currentRunnable = NullRunnable.getInstance_0()
    return self

func jinit_GDNode_1(name):
    super.jinit_JObject_0()
    self.jfields_GDNode()
    self.name_pGDNode = name
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    pass

func reset_0():
    self.currentRunnable = NullRunnable.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_0():
    return true

func processExtensionParams_4(objecArray, intArray, longArray, floatArray):
    return true

func processStats_0():
    self.nodeStatsFactory_pGDNode.push_2(2, self.name_pGDNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processStatsE_0():
    self.nodeStatsFactory_pGDNode.push_2(3, self.name_pGDNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processReleased_0():
    processReleasedStats_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func processReleasedStats_0():
    self.nodeStatsFactory_pGDNode.push_2(4, self.name_pGDNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processGameKey_1(gameKeyEvent):
    return false

func processReleased_1_GameKeyEvent(gameKeyEvent):
    return false

func processKeyAsInteger_1(keyAsInteger):
    return false

func processReleased_1_Integer(keyAsInteger):
    return false

func processMotion_2(motionGestureEvent, lastMotionGestureInput):
    return false

func processScrolling_2(motionGestureEvent, lastMotionGestureInput):
    return false

func processMotionStats_1(motionGestureEvent):
    self.nodeStatsFactory_pGDNode.push_2(5, self.name_pGDNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processIndex_1(index):
    return false

func processIndexStats_1(index):
    self.nodeStatsFactory_pGDNode.push_2(6, self.name_pGDNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processEnd_0():
    pass

func processIndexEnd_2(index, createIndex):
    pass

func processEndStats_0():
    self.nodeStatsFactory_pGDNode.push_2(7, self.name_pGDNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processCreate_0():
    if true:
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func processCreateWithGDObject_1(gdObject):
    if true:
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func processCreateByName_3(gdObject, createString, createIndex):
    if true:
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func processCreateGD_1(gameLayerArray):
    if true:
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func processCreateStats_1(gdObject):
    self.nodeStatsFactory_pGDNode.push_2(10, self.name_pGDNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processReleasedStats_1(gdObject):
    self.nodeStatsFactory_pGDNode.push_2(11, self.name_pGDNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processGD_1(gameLayerArray):
    processGDStats_1(gameLayerArray)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func processGDStats_1(gameLayerArray):
    self.nodeStatsFactory_pGDNode.push_2(14, self.name_pGDNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processGDGameLayer_3(gameLayer, x, y):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func processGDObject_3(gdObject, x, y):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func processSub_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func processMotionSub_2(motionGestureEvent, lastMotionGestureInput):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func processArraySub_1(gameLayerArray):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func processC_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func getReturnValue_0():
    return NullUtil.getInstance_0().NULL_OBJECT

func getName_0():
    return self.name_pGDNode

