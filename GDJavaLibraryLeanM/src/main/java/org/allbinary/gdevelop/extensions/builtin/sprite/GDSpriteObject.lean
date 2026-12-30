-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSpriteObject

def jfields (this : JV) : JM JV := do
    JR.setField this "animationList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_jsonObject : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GDObject" this #[l_type, l_jsonObject]
    let _ <- jfields this
    let mut l_projectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_jsonArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_projectStrings "ANIMATIONS")])
    let mut l_size : JV := (JR.asI (<- JR.call l_jsonArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "animationList") "add_1" #[(<- JR.new "GDAnimation" #[(<- JR.call l_jsonArray "getJSONObject_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDSpriteObject",
    javaName := "org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject",
    super := "GDObject",
    interfaces := #[],
    isInterface := false,
    fields := #[("animationList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_2", #["String", "JSONObject"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSpriteObject


