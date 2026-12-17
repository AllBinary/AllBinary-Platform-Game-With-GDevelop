# Generated Code Do Not Modify
# package org.allbinary.gdevelop.project
class_name GDProjectBehavior
extends JObject

const jinterfaces_GDProjectBehavior = " "
const jclassname_GDProjectBehavior = "org.allbinary.gdevelop.project.GDProjectBehavior"
var type = null
static var NULL_GDBEHAVIOR = null
static func jget_NULL_GDBEHAVIOR():
    jclinit_GDProjectBehavior()
    return NULL_GDBEHAVIOR
static func jset_NULL_GDBEHAVIOR(value):
    jclinit_GDProjectBehavior()
    NULL_GDBEHAVIOR = value
    return value

static var jclinitstate_GDProjectBehavior = false
static func jclinit_GDProjectBehavior():
    if jclinitstate_GDProjectBehavior:
        return
    jclinitstate_GDProjectBehavior = true
    NULL_GDBEHAVIOR = GDProjectBehavior.new().jinit_GDProjectBehavior_1(StringUtil.getInstance_0().NULL_STRING)

func jfields_GDProjectBehavior():
    return self

func jinit_GDProjectBehavior_1(type):
    jclinit_GDProjectBehavior()
    super.jinit_JObject_0()
    self.jfields_GDProjectBehavior()
    self.type = type
    return self

