-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDPolygon2d

def jfields (this : JV) : JM JV := do
    JR.setField this "pointList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonArray : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_pointFactory : JV := (<- JR.callStatic "PointFactory" "getInstance_0" #[])
    let mut l_projectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    let mut l_size : JV := (JR.asI (<- JR.call l_jsonArray "length_0" #[]))
    let mut l_jsonObject : JV := JV.null
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            l_jsonObject := (<- JR.call l_jsonArray "getJSONObject_1" #[l_index])
            let _ := (<- JR.call (<- JR.getField this "pointList") "add_1" #[(<- JR.call l_pointFactory "createXY_2" #[(<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_projectStrings "X")]), (<- JR.call l_jsonObject "getInt_1" #[(<- JR.getField l_projectStrings "Y")])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDPolygon2d",
    javaName := "org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("pointList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONArray"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDPolygon2d


