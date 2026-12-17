# Generated Code Do Not Modify
# package org.allbinary.game.layout
class_name GDObjectStrings
extends JObject

const jinterfaces_GDObjectStrings = " "
const jclassname_GDObjectStrings = "org.allbinary.game.layout.GDObjectStrings"
var GDOBJECT = "GDObject"
var NAME = "name"
var GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null"
var CALLING_GDNODE = " calling GDNode: "
static var instance = null
static func jget_instance():
    jclinit_GDObjectStrings()
    return instance
static func jset_instance(value):
    jclinit_GDObjectStrings()
    instance = value
    return value

static var jclinitstate_GDObjectStrings = false
static func jclinit_GDObjectStrings():
    if jclinitstate_GDObjectStrings:
        return
    jclinitstate_GDObjectStrings = true
    instance = GDObjectStrings.new().jinit_GDObjectStrings_0()

func jfields_GDObjectStrings():
    return self

func jinit_GDObjectStrings_0():
    jclinit_GDObjectStrings()
    super.jinit_JObject_0()
    self.jfields_GDObjectStrings()
    return self

static func getInstance_0():
    jclinit_GDObjectStrings()
    return GDObjectStrings.instance

