-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDStandardEvent

def jfields (this : JV) : JM JV := do
    JR.setField this "conditionList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "actionList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "eventList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GDEvent" this #[l_type, l_jsonObject]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_eventFactory : JV := (<- JR.callStatic "GDEventFactory" "getInstance_0" #[])
    let mut l_conditionJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "CONDITIIONS")])
    let mut l_size : JV := (JR.asI (<- JR.call l_conditionJSONArray "length_0" #[]))
    let mut l_nextJSONObject : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_conditionJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "conditionList") "add_1" #[(<- JR.new "GDInstruction" #[l_nextJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_actionJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "ACTIONS")])
    l_size := (JR.asI (<- JR.call l_actionJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_actionJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "actionList") "add_1" #[(<- JR.new "GDInstruction" #[l_nextJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "EVENTS")]) then
        let mut l_eventJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "EVENTS")])
        l_size := (JR.asI (<- JR.call l_eventJSONArray "length_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_nextJSONObject := (<- JR.call l_eventJSONArray "getJSONObject_1" #[l_index])
                let _ := (<- JR.call (<- JR.getField this "eventList") "add_1" #[(<- JR.call l_eventFactory "create_1" #[l_nextJSONObject])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDStandardEvent",
    javaName := "org.allbinary.gdevelop.json.event.builtin.GDStandardEvent",
    super := "GDEvent",
    interfaces := #[],
    isInterface := false,
    fields := #[("conditionList", JV.null), ("actionList", JV.null), ("eventList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDStandardEvent


