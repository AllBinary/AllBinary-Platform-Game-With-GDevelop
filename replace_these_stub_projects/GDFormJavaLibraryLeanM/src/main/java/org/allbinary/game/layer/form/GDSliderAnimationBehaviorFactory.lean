-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSliderAnimationBehaviorFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDSliderAnimationBehaviorFactory" "instance" (<- JR.new "GDSliderAnimationBehaviorFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDSliderAnimationBehaviorFactory" "instance")


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "GDSliderAnimationBehavior" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDAnimationBehaviorBaseFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSliderAnimationBehaviorFactory",
    javaName := "org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory",
    super := "GDAnimationBehaviorBaseFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("create_0", #[], false, m_create_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSliderAnimationBehaviorFactory


