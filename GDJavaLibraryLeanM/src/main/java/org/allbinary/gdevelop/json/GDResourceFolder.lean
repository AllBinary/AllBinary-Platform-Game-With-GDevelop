-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDResourceFolder

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "resourceList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "name" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
    let mut l_jsonArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "RESOURCES")])
    let mut l_size : JV := (JR.asI (<- JR.call l_jsonArray "length_0" #[]))
    let mut l_nextJSONObject : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_nextJSONObject := (<- JR.call l_jsonArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "resourceList") "add_1" #[(<- JR.call l_nextJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getStatic "GDResourceFolder" "RESOURCES") (<- JR.call (<- JR.getField this "resourceList") "size_0" #[])), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GDResourceFolder",
    javaName := "org.allbinary.gdevelop.json.GDResourceFolder",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("name", JV.null), ("resourceList", JV.null)],
    statics := #[("RESOURCES", (JV.str "Resources: "))],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDResourceFolder


