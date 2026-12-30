-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDAnimationBehaviorBaseFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDAnimationBehaviorBaseFactory" "instance" (<- JR.new "GDAnimationBehaviorBaseFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDAnimationBehaviorBaseFactory" "instance")


def m_create_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.callStatic "GDAnimationBehaviorBase" "getInstance_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDAnimationBehaviorBaseFactory",
    javaName := "org.allbinary.game.layer.GDAnimationBehaviorBaseFactory",
    super := "Object",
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

end jclass_GDAnimationBehaviorBaseFactory


