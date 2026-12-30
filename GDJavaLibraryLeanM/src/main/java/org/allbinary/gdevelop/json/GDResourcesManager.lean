-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDResourcesManager

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "RESOURCES" (JV.str "GDResources: ")
    JR.setField this "resourceList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDResourcesManager" "NULL_GDRESOURCEMANAGER" (<- JR.new "GDResourcesManager" #[(<- JR.getStatic "JSONObject" "NULL_JSONOBJECT")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    if JR.truth (<- JR.eq l_jsonObject (<- JR.getStatic "JSONObject" "NULL_JSONOBJECT")) then
        pure ()
    else
        let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
        let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
        let mut l_resourceFactory : JV := (<- JR.callStatic "GDResourceFactory" "getInstance_0" #[])
        let mut l_conditionJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "RESOURCES")])
        let mut l_size : JV := (JR.asI (<- JR.call l_conditionJSONArray "length_0" #[]))
        let mut l_nextJSONObject : JV := JV.null
        if true then
            let mut l_index : JV := (JR.asI (JV.int 0))
            repeat
                if !(JR.truth (<- JR.lt l_index l_size)) then break
                l_nextJSONObject := (<- JR.call l_conditionJSONArray "getJSONObject_1" #[l_index])
                let _ := (<- JR.call (<- JR.getField this "resourceList") "add_1" #[(<- JR.call l_resourceFactory "create_1" #[l_nextJSONObject])])
                l_index := (JR.inc l_index)
                pure ()
            pure ()
        let _ := (<- JR.call (<- JR.getField this "logUtil") "putF_3" #[(<- JR.concat (<- JR.getField this "RESOURCES") (<- JR.call (<- JR.getField this "resourceList") "size_0" #[])), this, (<- JR.getField l_commonStrings "CONSTRUCTOR")])
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDResourcesManager",
    javaName := "org.allbinary.gdevelop.json.GDResourcesManager",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("RESOURCES", JV.null), ("resourceList", JV.null)],
    statics := #[("NULL_GDRESOURCEMANAGER", JV.null)],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDResourcesManager


