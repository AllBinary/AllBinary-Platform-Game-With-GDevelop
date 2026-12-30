-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDCommentEvent

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GDEvent" this #[l_type, l_jsonObject]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_colorJSONObject : JV := (<- JR.call l_jsonObject "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "COLOR")])
    JR.setField this "r" (JR.asI (<- JR.call l_colorJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "R")]))
    JR.setField this "g" (JR.asI (<- JR.call l_colorJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "G")]))
    JR.setField this "b" (JR.asI (<- JR.call l_colorJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "B")]))
    JR.setField this "textR" (JR.asI (<- JR.call l_colorJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "TEXT_R")]))
    JR.setField this "textG" (JR.asI (<- JR.call l_colorJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "TEXT_G")]))
    JR.setField this "textB" (JR.asI (<- JR.call l_colorJSONObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "TEXT_B")]))
    JR.setField this "comment1" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "COMMENT")])
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "COMMENT2")]) then
        JR.setField this "comment2" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "COMMENT2")])
        pure ()
    else
        JR.setField this "comment2" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDCommentEvent",
    javaName := "org.allbinary.gdevelop.json.event.builtin.GDCommentEvent",
    super := "GDEvent",
    interfaces := #[],
    isInterface := false,
    fields := #[("r", (JV.int 0)), ("g", (JV.int 0)), ("b", (JV.int 0)), ("textR", (JV.int 0)), ("textG", (JV.int 0)), ("textB", (JV.int 0)), ("comment1", JV.null), ("comment2", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCommentEvent


