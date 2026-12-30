-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSpecialAnimation

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_getGlobals_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "SpecialAnimation" this #[(<- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSpecialAnimation",
    javaName := "org.allbinary.game.canvas.GDSpecialAnimation",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("getGlobals_0", #[], false, m_getGlobals_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSpecialAnimation


