-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDObjectStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "GDOBJECT" (JV.str "GDObject")
    JR.setField this "NAME" (JV.str "name")
    JR.setField this "GD_GAME_LAYER_WAS_NULL" (JV.str "GDGameLayer was null")
    JR.setField this "CALLING_GDNODE" (JV.str " calling GDNode: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDObjectStrings" "instance" (<- JR.new "GDObjectStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDObjectStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDObjectStrings",
    javaName := "org.allbinary.game.layout.GDObjectStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("GDOBJECT", JV.null), ("NAME", JV.null), ("GD_GAME_LAYER_WAS_NULL", JV.null), ("CALLING_GDNODE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDObjectStrings


