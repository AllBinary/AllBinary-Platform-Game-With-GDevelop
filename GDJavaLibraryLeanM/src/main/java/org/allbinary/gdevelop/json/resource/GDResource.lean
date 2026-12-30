-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.resource
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDResource

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_kind : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "kind" l_kind
    JR.setField this "name" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
    JR.setField this "metadata" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "METADATA")])
    JR.setField this "userAdded" (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "USER_ADDED")])
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_gdProjectStrings "ORIGIN")]) then
        let mut l_originJSONObject : JV := (<- JR.call l_jsonObject "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "ORIGIN")])
        JR.setField this "originName" (<- JR.call l_originJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
        JR.setField this "originIdentifier" (<- JR.call l_originJSONObject "getString_1" #[(<- JR.getField l_gdProjectStrings "IDENTIFIER")])
        pure ()
    else
        JR.setField this "originName" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
        JR.setField this "originIdentifier" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
        pure ()
    JR.setField this "fileAsString" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "FILE")])
    pure this

initialize JR.registerClass {
    name := "GDResource",
    javaName := "org.allbinary.gdevelop.json.resource.GDResource",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("kind", JV.null), ("name", JV.null), ("metadata", JV.null), ("originName", JV.null), ("originIdentifier", JV.null), ("userAdded", (JV.bool false)), ("fileAsString", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDResource


