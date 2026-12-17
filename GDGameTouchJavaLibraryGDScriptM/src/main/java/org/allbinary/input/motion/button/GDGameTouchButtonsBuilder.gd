# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name GDGameTouchButtonsBuilder
extends JObject

const jinterfaces_GDGameTouchButtonsBuilder = " "
const jclassname_GDGameTouchButtonsBuilder = "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder"

func jfields_GDGameTouchButtonsBuilder():
    return self

func jinit_GDGameTouchButtonsBuilder_0():
    super.jinit_JObject_0()
    self.jfields_GDGameTouchButtonsBuilder()
    return self

static func getInstance_1(sensorGameUpdateProcessor):
    if sensorGameUpdateProcessor.isAnySensor_0():
        return GDGameWithSensorTouchButtonsBuilder.new().jinit_GDGameWithSensorTouchButtonsBuilder_0()
    elif TouchScreenFactory.getInstance_0().isMultiTouch_0():
        return GDGameMultiTouchButtonsBuilder.new().jinit_GDGameMultiTouchButtonsBuilder_0()
    else:
        return GDGameMultiTouchButtonsBuilder.new().jinit_GDGameMultiTouchButtonsBuilder_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

