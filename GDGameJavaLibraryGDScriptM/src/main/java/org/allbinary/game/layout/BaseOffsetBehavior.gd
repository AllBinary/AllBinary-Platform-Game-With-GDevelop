# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name BaseOffsetBehavior
extends JObject

const jinterfaces_BaseOffsetBehavior = " "
const jclassname_BaseOffsetBehavior = "org.allbinary.game.layout.BaseOffsetBehavior"
static var instance = null
static func jget_instance():
    jclinit_BaseOffsetBehavior()
    return instance
static func jset_instance(value):
    jclinit_BaseOffsetBehavior()
    instance = value
    return value

static var jclinitstate_BaseOffsetBehavior = false
static func jclinit_BaseOffsetBehavior():
    if jclinitstate_BaseOffsetBehavior:
        return
    jclinitstate_BaseOffsetBehavior = true
    instance = BaseOffsetBehavior.new().jinit_BaseOffsetBehavior_0()

func jfields_BaseOffsetBehavior():
    return self

func jinit_BaseOffsetBehavior_0():
    jclinit_BaseOffsetBehavior()
    super.jinit_JObject_0()
    self.jfields_BaseOffsetBehavior()
    return self

static func getInstance_0():
    jclinit_BaseOffsetBehavior()
    return BaseOffsetBehavior.instance

func PointX_1(value):
    return 0

func PointY_1(value):
    return 0

