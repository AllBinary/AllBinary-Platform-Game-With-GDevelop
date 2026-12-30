-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDEffect

def jfields (this : JV) : JM JV := do
    JR.setField this "doubleParameterMap" (<- JR.new "ABHashMap" #[])
    JR.setField this "stringParameterMap" (<- JR.new "ABHashMap" #[])
    JR.setField this "booleanParameterMap" (<- JR.new "ABHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "name" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "NAME")])
    JR.setField this "effectType" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_gdProjectStrings "EFFECT_TYPE")])
    pure this

initialize JR.registerClass {
    name := "GDEffect",
    javaName := "org.allbinary.gdevelop.json.GDEffect",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("name", JV.null), ("effectType", JV.null), ("doubleParameterMap", JV.null), ("stringParameterMap", JV.null), ("booleanParameterMap", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDEffect


