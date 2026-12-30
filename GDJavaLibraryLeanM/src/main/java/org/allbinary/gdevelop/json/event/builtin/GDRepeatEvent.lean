-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRepeatEvent

def jfields (this : JV) : JM JV := do
    JR.setField this "repeatNumberExpressionSelected" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GDStandardEvent" this #[l_type, l_jsonObject]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "repeatNumberExpression" (<- JR.new "GDExpression" #[(<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "REPEAT_EXPRESSION")])])
    pure this

initialize JR.registerClass {
    name := "GDRepeatEvent",
    javaName := "org.allbinary.gdevelop.json.event.builtin.GDRepeatEvent",
    super := "GDStandardEvent",
    interfaces := #[],
    isInterface := false,
    fields := #[("repeatNumberExpression", JV.null), ("repeatNumberExpressionSelected", (JV.bool false))],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRepeatEvent


