-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDIdeLayout

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "editorSettings" (<- JR.new "GDEditorSettings" #[(<- JR.call l_jsonObject "getJSONObject_1" #[(<- JR.getField l_gdProjectStrings "EDITOR_SETTINGS")])])
    JR.setField this "objectsGroups" (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_gdProjectStrings "OBJECT_GROUPS")])
    pure this

initialize JR.registerClass {
    name := "GDIdeLayout",
    javaName := "org.allbinary.gdevelop.json.GDIdeLayout",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("editorSettings", JV.null), ("objectsGroups", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDIdeLayout


