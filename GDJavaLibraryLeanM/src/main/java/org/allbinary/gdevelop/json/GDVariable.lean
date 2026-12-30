-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDVariable

def jfields (this : JV) : JM JV := do
    JR.setField this "childVariableMap" (<- JR.new "ABHashMap" #[])
    JR.setField this "childVariableList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_typeFactory : JV := (<- JR.callStatic "GDTypeFactory" "getInstance_0" #[])
    JR.setField this "type" (<- JR.call l_typeFactory "get_1" #[(<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "TYPE")])])
    let mut l_string : JV := JV.null
    let mut l_value : JV := (JR.asD (JV.double 0.0))
    let mut l_boolValue : JV := (JV.bool false)
    if JR.truth (<- JR.call l_typeFactory "isPrimitive_1" #[(<- JR.getField this "type")]) then
        if JR.truth (<- JR.eq (<- JR.getField this "type") (<- JR.getField l_typeFactory "STRING")) then
            l_string := (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "VALUE")])
            l_value := (JR.asD (JV.double 0.0))
            l_boolValue := (JV.bool false)
            pure ()
        else
            if JR.truth (<- JR.eq (<- JR.getField this "type") (<- JR.getField l_typeFactory "NUMBER")) then
                l_string := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
                l_value := (JR.asD (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "VALUE")]))
                l_boolValue := (JV.bool false)
                pure ()
            else
                if JR.truth (<- JR.eq (<- JR.getField this "type") (<- JR.getField l_typeFactory "BOOLEAN")) then
                    l_string := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
                    l_value := (JR.asD (JV.double 0.0))
                    l_boolValue := (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "VALUE")])
                    pure ()
                else
                    l_string := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
                    l_value := (JR.asD (JV.double 0.0))
                    l_boolValue := (JV.bool false)
                    pure ()
        pure ()
    else
        l_string := (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
        l_value := (JR.asD (JV.double 0.0))
        l_boolValue := (JV.bool false)
        if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "CHILDREN")]) then
            let mut l_variableJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "CHILDREN")])
            let mut l_size : JV := (JR.asI (<- JR.call l_variableJSONArray "length_0" #[]))
            let mut l_childJSONObject : JV := JV.null
            if true then
                let mut l_index : JV := (JR.asI (JV.int 0))
                repeat
                    if !(JR.truth (<- JR.lt l_index l_size)) then break
                    l_childJSONObject := (<- JR.call l_variableJSONArray "getJSONObject_1" #[l_index])
                    if JR.truth (<- JR.eq (<- JR.getField this "type") (<- JR.getField l_typeFactory "STRUCTURE")) then
                        let _ := (<- JR.call (<- JR.getField this "childVariableMap") "put_2" #[(<- JR.call l_childJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")]), (<- JR.new "GDVariable" #[l_childJSONObject])])
                        pure ()
                    else
                        if JR.truth (<- JR.eq (<- JR.getField this "type") (<- JR.getField l_typeFactory "ARRAY")) then
                            let _ := (<- JR.call (<- JR.getField this "childVariableList") "add_1" #[(<- JR.new "GDVariable" #[l_childJSONObject])])
                            pure ()
                    l_index := (JR.inc l_index)
                    pure ()
                pure ()
            pure ()
        pure ()
    JR.setField this "string" l_string
    JR.setField this "value" (JR.asD l_value)
    JR.setField this "boolValue" l_boolValue
    pure this

initialize JR.registerClass {
    name := "GDVariable",
    javaName := "org.allbinary.gdevelop.json.GDVariable",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("type", JV.null), ("string", JV.null), ("value", (JV.double 0.0)), ("boolValue", (JV.bool false)), ("childVariableMap", JV.null), ("childVariableList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDVariable


