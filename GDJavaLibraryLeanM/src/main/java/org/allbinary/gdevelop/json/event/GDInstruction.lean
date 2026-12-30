-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDInstruction

def jfields (this : JV) : JM JV := do
    JR.setField this "parametersExpressionList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_typeJSONObject : JV := (<- JR.call l_jsonObject "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "TYPE")])
    JR.setField this "typeValue" (<- JR.call l_typeJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "VALUE")])
    let mut l_expressionJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "PARAMETERS")])
    let mut l_size : JV := (JR.asI (<- JR.call l_expressionJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "parametersExpressionList") "add_1" #[(<- JR.new "GDExpression" #[(<- JR.call l_expressionJSONArray "getString_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDInstruction",
    javaName := "org.allbinary.gdevelop.json.event.GDInstruction",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("typeValue", JV.null), ("parametersExpressionList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstruction


