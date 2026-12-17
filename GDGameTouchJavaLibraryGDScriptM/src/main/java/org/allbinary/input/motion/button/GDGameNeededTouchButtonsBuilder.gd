# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name GDGameNeededTouchButtonsBuilder
extends JObject

const jinterfaces_GDGameNeededTouchButtonsBuilder = " "
const jclassname_GDGameNeededTouchButtonsBuilder = "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder"

func jfields_GDGameNeededTouchButtonsBuilder():
    return self

func jinit_GDGameNeededTouchButtonsBuilder_0():
    super.jinit_JObject_0()
    self.jfields_GDGameNeededTouchButtonsBuilder()
    return self

static func getInstance_1(sensorGameUpdateProcessor):
    if sensorGameUpdateProcessor.isAnySensor_0():
        return GDGameNeededWithSensorTouchButtonsBuilder.new().jinit_GDGameNeededWithSensorTouchButtonsBuilder_0()
    elif TouchScreenFactory.getInstance_0().isMultiTouch_0():
        return GDGameNeededMultiTouchButtonsBuilder.new().jinit_GDGameNeededMultiTouchButtonsBuilder_0()
    else:
        return GDGameNeededMultiTouchButtonsBuilder.new().jinit_GDGameNeededMultiTouchButtonsBuilder_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

