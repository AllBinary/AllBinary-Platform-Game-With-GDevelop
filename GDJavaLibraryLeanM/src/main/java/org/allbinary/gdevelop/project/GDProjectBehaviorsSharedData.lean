-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.project
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDProjectBehaviorsSharedData

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDProjectBehaviorsSharedData" "NULL_GDBEHAVIORSHAREDDATA" (<- JR.new "GDProjectBehaviorsSharedData" #[(<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "type" l_type
    pure this

initialize JR.registerClass {
    name := "GDProjectBehaviorsSharedData",
    javaName := "org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("type", JV.null)],
    statics := #[("NULL_GDBEHAVIORSHAREDDATA", JV.null)],
    methods := #[
        ("jinit_1", #["String"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDProjectBehaviorsSharedData


