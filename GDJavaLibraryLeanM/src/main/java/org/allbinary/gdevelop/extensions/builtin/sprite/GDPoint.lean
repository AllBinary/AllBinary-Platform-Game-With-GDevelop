-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPoint

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_projectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "name" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_projectStrings "NAME")])
    let mut l_automatic : JV := (JV.bool false)
    if JR.truth (<- JR.call l_jsonObject "has_1" #[(<- JR.getField l_projectStrings "AUTOMATIC")]) then
        l_automatic := (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_projectStrings "AUTOMATIC")])
        pure ()
    JR.setField this "automatic" l_automatic
    JR.setField this "x" (JR.asI (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_projectStrings "X")]))
    JR.setField this "y" (JR.asI (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_projectStrings "Y")]))
    pure this

initialize JR.registerClass {
    name := "GDPoint",
    javaName := "org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("name", JV.null), ("automatic", (JV.bool false)), ("x", (JV.int 0)), ("y", (JV.int 0))],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPoint


