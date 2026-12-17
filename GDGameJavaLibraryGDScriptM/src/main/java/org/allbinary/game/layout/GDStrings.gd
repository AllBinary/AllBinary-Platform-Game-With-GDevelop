# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDStrings
extends JObject

const jinterfaces_GDStrings = " "
const jclassname_GDStrings = "org.allbinary.game.layout.GDStrings"
var CANVAS_NEW = "Canvas is to new to process this action: "
var SCENE_NEW = "Scene is to new to process this action: "
var LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: "
static var instance = null
static func jget_instance():
    jclinit_GDStrings()
    return instance
static func jset_instance(value):
    jclinit_GDStrings()
    instance = value
    return value

static var jclinitstate_GDStrings = false
static func jclinit_GDStrings():
    if jclinitstate_GDStrings:
        return
    jclinitstate_GDStrings = true
    instance = GDStrings.new().jinit_GDStrings_0()

func jfields_GDStrings():
    return self

func jinit_GDStrings_0():
    jclinit_GDStrings()
    super.jinit_JObject_0()
    self.jfields_GDStrings()
    return self

static func getInstance_0():
    jclinit_GDStrings()
    return GDStrings.instance

