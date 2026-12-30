-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.button
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameNeededTouchButtonsBuilder

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameNeededTouchButtonsBuilder" "instance" (<- JR.new "GDGameNeededTouchButtonsBuilder" #[])
    pure JV.null


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sensorGameUpdateProcessor : JV := (JR.arg jargs 0)
    return (<- JR.getStatic "GDGameNeededTouchButtonsBuilder" "instance")


def m_build_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.getField (<- JR.getInherited this "GDGameNeededTouchButtonsBuilder" "commonStrings") "START"), this, (JV.str "build")])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseTouchInput" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameNeededTouchButtonsBuilder",
    javaName := "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder",
    super := "BaseTouchInput",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_1", #["SensorGameUpdateProcessor"], true, m_getInstance_1), 
        ("build_0", #[], false, m_build_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameNeededTouchButtonsBuilder


