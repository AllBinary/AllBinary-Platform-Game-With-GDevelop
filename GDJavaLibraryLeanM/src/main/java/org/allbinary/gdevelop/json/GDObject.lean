-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDObject

def jfields (this : JV) : JM JV := do
    JR.setField this "variableList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "effectsList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "behaviorContentList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "jsonObject" l_jsonObject
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "type" l_type
    JR.setField this "name" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "TAGS")]) then
        JR.setField this "tags" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "TAGS")])
        pure ()
    else
        JR.setField this "tags" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        pure ()
    let mut l_variableJSONArray : JV := (<- JR.cond (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "VARIABLES")]) (do pure (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "VARIABLES")])) (do pure (<- JR.new "JSONArray" #[])))
    let mut l_size : JV := (JR.asI (<- JR.call l_variableJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "variableList") "add_1" #[(<- JR.new "GDVariable" #[(<- JR.call l_variableJSONArray "getJSONObject_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "EFFECTS")]) then
        let mut l_effectsJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "EFFECTS")])
        l_size := (JR.asI (<- JR.call l_effectsJSONArray "length_0" #[]))
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                let _ := (<- JR.call (<- JR.getField this "effectsList") "add_1" #[(<- JR.new "GDEffect" #[(<- JR.call l_effectsJSONArray "getJSONObject_1" #[l_index])])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        pure ()
    let mut l_behaviorsJSONArray : JV := (<- JR.cond (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "BEHAVIORS")]) (do pure (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "BEHAVIORS")])) (do pure (<- JR.new "JSONArray" #[])))
    l_size := (JR.asI (<- JR.call l_behaviorsJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "behaviorContentList") "add_1" #[(<- JR.new "GDBehavior" #[(<- JR.call l_behaviorsJSONArray "getJSONObject_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDObject",
    javaName := "org.allbinary.gdevelop.json.GDObject",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("jsonObject", JV.null), ("type", JV.null), ("name", JV.null), ("tags", JV.null), ("variableList", JV.null), ("effectsList", JV.null), ("behaviorContentList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDObject


