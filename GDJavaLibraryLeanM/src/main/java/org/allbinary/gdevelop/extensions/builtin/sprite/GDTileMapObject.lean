-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTileMapObject

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GDObject" this #[l_type, l_jsonObject]
    let _ <- jfields this
    let mut l_projectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_contentJSONObject : JV := (<- JR.call l_jsonObject "getJSONObject_1" #[(<- JR.getField l_projectStrings "CONTENT")])
    JR.setField this "content" (<- JR.new "GDContent" #[l_contentJSONObject])
    pure this

initialize JR.registerClass {
    name := "GDTileMapObject",
    javaName := "org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("content", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTileMapObject


