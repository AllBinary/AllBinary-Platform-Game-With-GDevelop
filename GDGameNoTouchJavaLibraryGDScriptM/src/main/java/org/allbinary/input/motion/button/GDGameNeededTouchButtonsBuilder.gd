# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name GDGameNeededTouchButtonsBuilder
extends BaseTouchInput

const jinterfaces_GDGameNeededTouchButtonsBuilder = " "
const jclassname_GDGameNeededTouchButtonsBuilder = "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_GDGameNeededTouchButtonsBuilder()
    return instance
static func jset_instance(value):
    jclinit_GDGameNeededTouchButtonsBuilder()
    instance = value
    return value

static var jclinitstate_GDGameNeededTouchButtonsBuilder = false
static func jclinit_GDGameNeededTouchButtonsBuilder():
    if jclinitstate_GDGameNeededTouchButtonsBuilder:
        return
    jclinitstate_GDGameNeededTouchButtonsBuilder = true
    instance = GDGameNeededTouchButtonsBuilder.new().jinit_GDGameNeededTouchButtonsBuilder_0()

func jfields_GDGameNeededTouchButtonsBuilder():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GDGameNeededTouchButtonsBuilder_0():
    jclinit_GDGameNeededTouchButtonsBuilder()
    super.jinit_BaseTouchInput_0()
    self.jfields_GDGameNeededTouchButtonsBuilder()
    return self

static func getInstance_1(sensorGameUpdateProcessor):
    jclinit_GDGameNeededTouchButtonsBuilder()
    return GDGameNeededTouchButtonsBuilder.instance

func build_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "build")
    if JThrowable.any_pending and JThrowable.pending != null: return

