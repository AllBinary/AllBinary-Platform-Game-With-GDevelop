-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ResetAnimationBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ResetAnimationBehavior" "instance" (<- JR.new "ResetAnimationBehavior" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ResetAnimationBehavior" "instance")


def m_resetAnimation_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_indexedAnimationInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_animationIndex : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.aget l_indexedAnimationInterfaceArray l_animationIndex) "setFrame_1" #[(JV.int 0)])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResetAnimationBehavior",
    javaName := "org.allbinary.game.layer.ResetAnimationBehavior",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("resetAnimation_2", #["IndexedAnimationArr", "int"], false, m_resetAnimation_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ResetAnimationBehavior


