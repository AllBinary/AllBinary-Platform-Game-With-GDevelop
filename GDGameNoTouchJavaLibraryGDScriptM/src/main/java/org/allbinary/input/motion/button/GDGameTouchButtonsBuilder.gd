# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name GDGameTouchButtonsBuilder
extends BaseTouchInput

const jinterfaces_GDGameTouchButtonsBuilder = " "
const jclassname_GDGameTouchButtonsBuilder = "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_GDGameTouchButtonsBuilder()
    return instance
static func jset_instance(value):
    jclinit_GDGameTouchButtonsBuilder()
    instance = value
    return value

static var jclinitstate_GDGameTouchButtonsBuilder = false
static func jclinit_GDGameTouchButtonsBuilder():
    if jclinitstate_GDGameTouchButtonsBuilder:
        return
    jclinitstate_GDGameTouchButtonsBuilder = true
    instance = GDGameTouchButtonsBuilder.new().jinit_GDGameTouchButtonsBuilder_0()

func jfields_GDGameTouchButtonsBuilder():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GDGameTouchButtonsBuilder_0():
    jclinit_GDGameTouchButtonsBuilder()
    super.jinit_BaseTouchInput_0()
    self.jfields_GDGameTouchButtonsBuilder()
    return self

static func getInstance_1(sensorGameUpdateProcessor):
    jclinit_GDGameTouchButtonsBuilder()
    return GDGameTouchButtonsBuilder.instance

func build_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "build")
    if JThrowable.any_pending and JThrowable.pending != null: return

