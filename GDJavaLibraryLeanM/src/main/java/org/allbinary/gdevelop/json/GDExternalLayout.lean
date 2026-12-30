-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDExternalLayout

def jfields (this : JV) : JM JV := do
    JR.setField this "initialInstanceList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "name" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
    let mut l_initialInstancesJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "INSTANCES")])
    let mut l_size : JV := (JR.asI (<- JR.call l_initialInstancesJSONArray "length_0" #[]))
    let mut l_nextJSONObject : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_initialInstancesJSONArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "initialInstanceList") "add_1" #[(<- JR.new "GDInitialInstance" #[l_nextJSONObject])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField this "associatedLayout" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "ASSOCIATED_LAYOUT")])
    pure this

initialize JR.registerClass {
    name := "GDExternalLayout",
    javaName := "org.allbinary.gdevelop.json.GDExternalLayout",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("initialInstanceList", JV.null), ("associatedLayout", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDExternalLayout


