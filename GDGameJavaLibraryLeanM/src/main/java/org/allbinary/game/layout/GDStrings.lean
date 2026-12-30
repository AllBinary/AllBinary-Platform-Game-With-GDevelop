-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "CANVAS_NEW" (JV.str "Canvas is to new to process this action: ")
    JR.setField this "SCENE_NEW" (JV.str "Scene is to new to process this action: ")
    JR.setField this "LONG_RUNNING_WHILE_LOOP" (JV.str " Long Running While Loop: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDStrings" "instance" (<- JR.new "GDStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDStrings",
    javaName := "org.allbinary.game.layout.GDStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("CANVAS_NEW", JV.null), ("SCENE_NEW", JV.null), ("LONG_RUNNING_WHILE_LOOP", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDStrings


