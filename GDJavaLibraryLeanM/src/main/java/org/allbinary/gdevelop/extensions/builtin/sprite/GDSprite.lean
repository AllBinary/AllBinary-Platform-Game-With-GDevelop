-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.sprite
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSprite

def jfields (this : JV) : JM JV := do
    JR.setField this "pointList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "polygon2dList" (<- JR.new "BasicArrayListD" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_projectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "hasCustomCollisionMask" (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_projectStrings "HAS_CUSTOM_COLLISION_MASK")])
    JR.setField this "imageAsString" (<- JR.call l_jsonObject "getString_1" #[(<- JR.getField l_projectStrings "IMAGE")])
    let mut l_jsonArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_projectStrings "POINTS")])
    let mut l_size : JV := (JR.asI (<- JR.call l_jsonArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.getField this "pointList") "add_1" #[(<- JR.new "GDPoint" #[(<- JR.call l_jsonArray "getJSONObject_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField this "originPoint" (<- JR.new "GDPoint" #[(<- JR.call l_jsonObject "getJSONObject_1" #[(<- JR.getField l_projectStrings "ORIGIN_POINTS")])])
    JR.setField this "centerPoint" (<- JR.new "GDPoint" #[(<- JR.call l_jsonObject "getJSONObject_1" #[(<- JR.getField l_projectStrings "CENTER_POINTS")])])
    let mut l_polygon2dJSONArray : JV := (<- JR.call l_jsonObject "getJSONArray_1" #[(<- JR.getField l_projectStrings "CUSTOM_COLLISION_MASK")])
    let mut l_size2 : JV := (JR.asI (<- JR.call l_polygon2dJSONArray "length_0" #[]))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size2)) then break
            let _ := (<- JR.call (<- JR.getField this "polygon2dList") "add_1" #[(<- JR.new "GDPolygon2d" #[(<- JR.call l_polygon2dJSONArray "getJSONArray_1" #[l_index])])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure this

initialize JR.registerClass {
    name := "GDSprite",
    javaName := "org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("hasCustomCollisionMask", (JV.bool false)), ("imageAsString", JV.null), ("pointList", JV.null), ("originPoint", JV.null), ("centerPoint", JV.null), ("polygon2dList", JV.null)],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSprite


