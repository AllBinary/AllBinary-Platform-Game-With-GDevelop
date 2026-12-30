-- Generated Code Do Not Modify
-- package org.allbinary.input.motion.button
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TouchButtonAllStopResource

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TouchButtonAllStopResource",
    javaName := "org.allbinary.input.motion.button.TouchButtonAllStopResource",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("RESOURCE", (JV.str "/touch_button_all_stop_64_by_64.png"))],
    methods := #[
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TouchButtonAllStopResource


