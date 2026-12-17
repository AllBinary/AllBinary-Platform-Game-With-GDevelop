# Generated Code Do Not Modify
# package org.allbinary.gdevelop.project
class_name GDProjectBehaviorsSharedData
extends JObject

const jinterfaces_GDProjectBehaviorsSharedData = " "
const jclassname_GDProjectBehaviorsSharedData = "org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData"
var type = null
static var NULL_GDBEHAVIORSHAREDDATA = null
static func jget_NULL_GDBEHAVIORSHAREDDATA():
    jclinit_GDProjectBehaviorsSharedData()
    return NULL_GDBEHAVIORSHAREDDATA
static func jset_NULL_GDBEHAVIORSHAREDDATA(value):
    jclinit_GDProjectBehaviorsSharedData()
    NULL_GDBEHAVIORSHAREDDATA = value
    return value

static var jclinitstate_GDProjectBehaviorsSharedData = false
static func jclinit_GDProjectBehaviorsSharedData():
    if jclinitstate_GDProjectBehaviorsSharedData:
        return
    jclinitstate_GDProjectBehaviorsSharedData = true
    NULL_GDBEHAVIORSHAREDDATA = GDProjectBehaviorsSharedData.new().jinit_GDProjectBehaviorsSharedData_1(StringUtil.getInstance_0().NULL_STRING)

func jfields_GDProjectBehaviorsSharedData():
    return self

func jinit_GDProjectBehaviorsSharedData_1(type):
    jclinit_GDProjectBehaviorsSharedData()
    super.jinit_JObject_0()
    self.jfields_GDProjectBehaviorsSharedData()
    self.type = type
    return self

