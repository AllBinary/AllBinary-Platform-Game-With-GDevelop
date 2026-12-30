-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDDirection

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "spriteList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_projectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "looping" (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_projectStrings "LOOPING")])
    JR.setField this "timeBetweenFrames" (JR.asI (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_projectStrings "TIME_BETWEEN_FRAMES")]))
    let mut l_jsonArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_projectStrings "SPRITES")])
    let mut l_size : JV := (JR.asI (<- JR.call l_jsonArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "spriteList") "add_1" #[(<- JR.new "GDSprite" #[(<- JR.call l_jsonArray "getJSONObject_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDDirection",
    javaName := "org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("looping", (JV.bool false)), ("timeBetweenFrames", (JV.int 0)), ("spriteList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDDirection


