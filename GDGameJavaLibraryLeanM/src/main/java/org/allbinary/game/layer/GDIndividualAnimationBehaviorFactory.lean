-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDIndividualAnimationBehaviorFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDIndividualAnimationBehaviorFactory" "instance" (<- JR.new "GDIndividualAnimationBehaviorFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDIndividualAnimationBehaviorFactory" "instance")


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.new "GDIndividualAnimationBehavior" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDAnimationBehaviorBaseFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDIndividualAnimationBehaviorFactory",
    javaName := "org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory",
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

end jclass_GDIndividualAnimationBehaviorFactory


