# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDGameLayerStrings
extends JObject

const jinterfaces_GDGameLayerStrings = " "
const jclassname_GDGameLayerStrings = "org.allbinary.game.layer.GDGameLayerStrings"
var ADD_FORCE_AL = "AddForceUsingPolarCoordinates"
var LENGTH = "length: "
var MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: "
static var instance = null
static func jget_instance():
    jclinit_GDGameLayerStrings()
    return instance
static func jset_instance(value):
    jclinit_GDGameLayerStrings()
    instance = value
    return value

static var jclinitstate_GDGameLayerStrings = false
static func jclinit_GDGameLayerStrings():
    if jclinitstate_GDGameLayerStrings:
        return
    jclinitstate_GDGameLayerStrings = true
    instance = GDGameLayerStrings.new().jinit_GDGameLayerStrings_0()

func jfields_GDGameLayerStrings():
    return self

func jinit_GDGameLayerStrings_0():
    jclinit_GDGameLayerStrings()
    super.jinit_JObject_0()
    self.jfields_GDGameLayerStrings()
    return self

static func getInstance_0():
    jclinit_GDGameLayerStrings()
    return GDGameLayerStrings.instance

