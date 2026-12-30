-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.button
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameNeededTouchButtonsBuilder

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sensorGameUpdateProcessor : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.call l_sensorGameUpdateProcessor "isAnySensor_0" #[]) then
        return (<- JR.new "GDGameNeededWithSensorTouchButtonsBuilder" #[])
    else
        if JR.truth (<- JR.call (<- JR.callStatic "TouchScreenFactory" "getInstance_0" #[]) "isMultiTouch_0" #[]) then
            return (<- JR.new "GDGameNeededMultiTouchButtonsBuilder" #[])
        else
            return (<- JR.new "GDGameNeededMultiTouchButtonsBuilder" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameNeededTouchButtonsBuilder",
    javaName := "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getInstance_1", #["SensorGameUpdateProcessor"], true, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameNeededTouchButtonsBuilder


