-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSingleAnimationBehaviorFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDSingleAnimationBehaviorFactory" "instance" (<- JR.new "GDSingleAnimationBehaviorFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDSingleAnimationBehaviorFactory" "instance")


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "GDSingleAnimationBehavior" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDAnimationBehaviorBaseFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSingleAnimationBehaviorFactory",
    javaName := "org.allbinary.game.layer.GDSingleAnimationBehaviorFactory",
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

end jclass_GDSingleAnimationBehaviorFactory


