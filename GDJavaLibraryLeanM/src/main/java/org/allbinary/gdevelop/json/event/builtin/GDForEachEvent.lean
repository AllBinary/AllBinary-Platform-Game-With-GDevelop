-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDForEachEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GDStandardEvent" this #[l_type, l_jsonObject]
    let _ <- jfields this
    JR.setField this "objectsToPickExpression" (<- JR.new "GDExpression" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")])
    JR.setField this "objectsToPickSelected" (JV.bool false)
    pure this

initialize JR.registerClass {
    name := "GDForEachEvent",
    javaName := "org.allbinary.gdevelop.json.event.builtin.GDForEachEvent",
    super := "GDStandardEvent",
    interfaces := #[],
    isInterface := false,
    fields := #[("objectsToPickExpression", JV.null), ("objectsToPickSelected", (JV.bool false))],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDForEachEvent


