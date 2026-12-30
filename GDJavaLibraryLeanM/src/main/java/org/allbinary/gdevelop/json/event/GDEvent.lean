-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDEvent" "NULL_GDEVENT" (<- JR.new "GDEvent" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING"), (<- JR.getStatic "JSONObject" "NULL_JSONOBJECT")])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "type" l_type
    pure this

initialize JR.registerClass {
    name := "GDEvent",
    javaName := "org.allbinary.gdevelop.json.event.GDEvent",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("type", JV.null)],
    statics := #[("NULL_GDEVENT", JV.null)],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDEvent


