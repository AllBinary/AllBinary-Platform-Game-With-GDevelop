# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
class_name TempGameLayerUtil
extends JObject

const jinterfaces_TempGameLayerUtil = " "
const jclassname_TempGameLayerUtil = "org.allbinary.game.layer.special.TempGameLayerUtil"
var gameLayerArray = null
static var instance = null
static func jget_instance():
    jclinit_TempGameLayerUtil()
    return instance
static func jset_instance(value):
    jclinit_TempGameLayerUtil()
    instance = value
    return value

static var jclinitstate_TempGameLayerUtil = false
static func jclinit_TempGameLayerUtil():
    if jclinitstate_TempGameLayerUtil:
        return
    jclinitstate_TempGameLayerUtil = true
    instance = TempGameLayerUtil.new().jinit_TempGameLayerUtil_0()

func jfields_TempGameLayerUtil():
    self.gameLayerArray = J.jnewarray(5, null)
    return self

func jinit_TempGameLayerUtil_0():
    jclinit_TempGameLayerUtil()
    super.jinit_JObject_0()
    self.jfields_TempGameLayerUtil()
    return self

static func getInstance_0():
    jclinit_TempGameLayerUtil()
    return TempGameLayerUtil.instance

func clear_0():
    if true:
        var index = 0
        while (index < 5):
            self.gameLayerArray[index] = null
            index = J.jint(index + 1)

func clear2_0():
    clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

