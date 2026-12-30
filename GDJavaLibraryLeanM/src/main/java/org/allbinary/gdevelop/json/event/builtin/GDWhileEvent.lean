-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDWhileEvent

def jfields (this : JV) : JM JV := do
    JR.setField this "whileConditionInstructionList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GDStandardEvent" this #[l_type, l_jsonObject]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "justCreatedByTheUser" (JV.bool false)
    JR.setField this "infiniteLoopWarning" (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "INFINITE_LOOP_WARNING")])
    let mut l_whileConditionJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "WHILE_CONDITIONS")])
    let mut l_size : JV := (JR.asI (<- JR.call l_whileConditionJSONArray "length_0" #[]))
    let mut l_nextJSONObject : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_whileConditionJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "whileConditionInstructionList") "add_1" #[(<- JR.new "GDInstruction" #[l_nextJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDWhileEvent",
    javaName := "org.allbinary.gdevelop.json.event.builtin.GDWhileEvent",
    super := "GDStandardEvent",
    interfaces := #[],
    isInterface := false,
    fields := #[("whileConditionInstructionList", JV.null), ("infiniteLoopWarning", (JV.bool false)), ("justCreatedByTheUser", (JV.bool false))],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDWhileEvent


