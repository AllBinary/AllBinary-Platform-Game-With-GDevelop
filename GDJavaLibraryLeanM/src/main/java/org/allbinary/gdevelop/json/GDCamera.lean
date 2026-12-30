-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDCamera

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_jsonObject : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    let mut l_gdProjectStrings : JV := (<- JR.callStatic "GDProjectStrings" "getInstance_0" #[])
    JR.setField this "defaultSize" (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "DEFAULT_SIZE")])
    JR.setField this "defaultViewport" (<- JR.call l_jsonObject "getBoolean_1" #[(<- JR.getField l_gdProjectStrings "DEFAULT_VIEWPORT")])
    JR.setField this "width" (JR.asD (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "WIDTH")]))
    JR.setField this "height" (JR.asD (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "HEIGHT")]))
    JR.setField this "x1" (JR.asD (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "VIEWPORT_LEFT")]))
    JR.setField this "y1" (JR.asD (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "VIEWPORT_TOP")]))
    JR.setField this "x2" (JR.asD (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "VIEWPORT_RIGHT")]))
    JR.setField this "y2" (JR.asD (<- JR.call l_jsonObject "getDouble_1" #[(<- JR.getField l_gdProjectStrings "VIEWPORT_BOTTOM")]))
    pure this

initialize JR.registerClass {
    name := "GDCamera",
    javaName := "org.allbinary.gdevelop.json.GDCamera",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("defaultSize", (JV.bool false)), ("defaultViewport", (JV.bool false)), ("x1", (JV.double 0.0)), ("y1", (JV.double 0.0)), ("x2", (JV.double 0.0)), ("y2", (JV.double 0.0)), ("width", (JV.double 0.0)), ("height", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("jinit_1", #["JSONObject"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDCamera


