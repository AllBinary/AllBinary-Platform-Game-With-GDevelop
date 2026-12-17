# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDNodeUtil
extends JObject

const jinterfaces_GDNodeUtil = " "
const jclassname_GDNodeUtil = "org.allbinary.game.layout.GDNodeUtil"
var NULL_GDNODE = null
var gdNodesList = null
static var instance = null
static func jget_instance():
    jclinit_GDNodeUtil()
    return instance
static func jset_instance(value):
    jclinit_GDNodeUtil()
    instance = value
    return value

static var jclinitstate_GDNodeUtil = false
static func jclinit_GDNodeUtil():
    if jclinitstate_GDNodeUtil:
        return
    jclinitstate_GDNodeUtil = true
    instance = GDNodeUtil.new().jinit_GDNodeUtil_0()

func jfields_GDNodeUtil():
    self.NULL_GDNODE = GDNode.new().jinit_GDNode_1(Integer.MIN_VALUE)
    self.gdNodesList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_GDNodeUtil_0():
    jclinit_GDNodeUtil()
    super.jinit_JObject_0()
    self.jfields_GDNodeUtil()
    return self

static func getInstance_0():
    jclinit_GDNodeUtil()
    return GDNodeUtil.instance

func getOrCreateInstance_1(index):
    while (index > (((int(self.gdNodesList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        self.gdNodesList.add_1(GDNodes.new().jinit_GDNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.gdNodesList.get_1(index)

