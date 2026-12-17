# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name OffsetBehavior
extends BaseOffsetBehavior

const jinterfaces_OffsetBehavior = " "
const jclassname_OffsetBehavior = "org.allbinary.game.layout.OffsetBehavior"
static var instance_OffsetBehavior = null
static func jget_instance():
    jclinit_OffsetBehavior()
    return instance_OffsetBehavior
static func jset_instance(value):
    jclinit_OffsetBehavior()
    instance_OffsetBehavior = value
    return value

static var jclinitstate_OffsetBehavior = false
static func jclinit_OffsetBehavior():
    if jclinitstate_OffsetBehavior:
        return
    jclinitstate_OffsetBehavior = true
    instance_OffsetBehavior = OffsetBehavior.new().jinit_OffsetBehavior_0()

func jfields_OffsetBehavior():
    return self

func jinit_OffsetBehavior_0():
    jclinit_OffsetBehavior()
    super.jinit_BaseOffsetBehavior_0()
    self.jfields_OffsetBehavior()
    return self

static func getInstance_0():
    jclinit_OffsetBehavior()
    return OffsetBehavior.instance_OffsetBehavior

func PointX_1(value):
    return value

func PointY_1(value):
    return value

