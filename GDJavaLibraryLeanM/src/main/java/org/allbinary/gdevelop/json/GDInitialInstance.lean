-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDInitialInstance

def jfields (this : JV) : JM JV := do
    JR.setField this "numberPropertiesMap" (<- JR.new "ABHashMap" #[])
    JR.setField this "stringPropertiesMap" (<- JR.new "ABHashMap" #[])
    JR.setField this "initialVariableList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "name" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
    JR.setField this "x" (JR.asD (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "X")]))
    JR.setField this "y" (JR.asD (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "Y")]))
    JR.setField this "angle" (JR.asD (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "ANGLE")]))
    JR.setField this "zOrder" (JR.asI (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_gdProjectStrings "Z_ORDER")]))
    JR.setField this "personalizedSize" (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "CUSTOM_SIZE")])
    JR.setField this "layer" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "LAYER")])
    JR.setField this "width" (JR.asD (<- JR.cond (<- JR.cor (<- JR.getField this "personalizedSize") (do pure (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "WIDTH")]))) (do pure (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "WIDTH")])) (do pure (JV.int 0))))
    JR.setField this "height" (JR.asD (<- JR.cond (<- JR.cor (<- JR.getField this "personalizedSize") (do pure (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "HEIGHT")]))) (do pure (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "HEIGHT")])) (do pure (JV.int 0))))
    JR.setField this "persistentUuid" (<- JR.cond (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "PERSISTED_UUID")]) (do pure (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "PERSISTED_UUID")])) (do pure (JV.str "")))
    let mut l_numberPropertiesJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "NUMBER_PROPERTIES")])
    let mut l_size : JV := (JR.asI (<- JR.call l_numberPropertiesJSONArray "length_0" #[]))
    let mut l_nextJSONObject : JV := JV.null
    let mut l_name : JV := JV.null
    let mut l_valueAsDouble : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_numberPropertiesJSONArray "getJSONObject_1" #[l_index])
            l_name := (<- JR.call l_nextJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
            l_valueAsDouble := (<- JR.call l_nextJSONObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "VALUE")])
            let _ := (<- JR.call (<- JR.getField this "numberPropertiesMap") "put_2" #[l_name, l_valueAsDouble])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_stringPropertiesJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "STRING_PROPERTIES")])
    l_size := (JR.asI (<- JR.call l_stringPropertiesJSONArray "length_0" #[]))
    let mut l_value : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_stringPropertiesJSONArray "getJSONObject_1" #[l_index])
            l_name := (<- JR.call l_nextJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
            l_value := (<- JR.call l_nextJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "VALUE")])
            let _ := (<- JR.call (<- JR.getField this "stringPropertiesMap") "put_2" #[l_name, l_value])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_variableJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "INITIAL_VARIABLE")])
    l_size := (JR.asI (<- JR.call l_variableJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "initialVariableList") "add_1" #[(<- JR.new "GDVariable" #[(<- JR.call l_variableJSONArray "getJSONObject_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDInitialInstance",
    javaName := "org.allbinary.gdevelop.json.GDInitialInstance",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("numberPropertiesMap", JV.null), ("stringPropertiesMap", JV.null), ("name", JV.null), ("x", (JV.double 0.0)), ("y", (JV.double 0.0)), ("angle", (JV.double 0.0)), ("zOrder", (JV.int 0)), ("layer", JV.null), ("personalizedSize", (JV.bool false)), ("width", (JV.double 0.0)), ("height", (JV.double 0.0)), ("initialVariableList", JV.null), ("persistentUuid", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInitialInstance


