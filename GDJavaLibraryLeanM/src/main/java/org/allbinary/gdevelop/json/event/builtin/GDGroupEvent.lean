-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGroupEvent

def jfields (this : JV) : JM JV := do
    JR.setField this "parametersExpressionList" (<- JR.new "BasicArrayListD" #[])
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
    JR.setField this "name" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
    JR.setField this "source" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "SOURCE")])
    JR.setField this "creationTime" (JR.asI (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "CREATION_TIME")]))
    JR.setField this "colorR" (JR.asI (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "COLOR_R")]))
    JR.setField this "colorG" (JR.asI (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "COLOR_G")]))
    JR.setField this "colorB" (JR.asI (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "COLOR_B")]))
    let mut l_expressionJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "PARAMETERS")])
    let mut l_size : JV := (JR.asI (<- JR.call l_expressionJSONArray "length_0" #[]))
    let mut l_nextJSONObject : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "parametersExpressionList") "add_1" #[(<- JR.new "GDExpression" #[(<- JR.call l_expressionJSONArray "getString_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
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
    pure this

initialize JR.registerClass {
    name := "GDGroupEvent",
    javaName := "org.allbinary.gdevelop.json.event.builtin.GDGroupEvent",
    super := "GDEvent",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("source", JV.null), ("creationTime", (JV.int 0)), ("colorR", (JV.int 0)), ("colorG", (JV.int 0)), ("colorB", (JV.int 0)), ("parametersExpressionList", JV.null), ("eventList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGroupEvent


