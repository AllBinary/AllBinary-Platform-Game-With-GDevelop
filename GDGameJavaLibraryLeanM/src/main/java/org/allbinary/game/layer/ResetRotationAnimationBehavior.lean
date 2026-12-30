-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_ResetRotationAnimationBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "frameUtil" (<- JR.callStatic "FrameUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "ResetRotationAnimationBehavior" "instance" (<- JR.new "ResetRotationAnimationBehavior" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "ResetRotationAnimationBehavior" "instance")


def m_resetAnimation_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_indexedAnimationInterfaceArray : JV := (JR.arg jargs 0)
    let mut l_animationIndex : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.aget l_indexedAnimationInterfaceArray l_animationIndex) "setFrame_1" #[(<- JR.call (<- JR.getField this "frameUtil") "getFrameForAngle_2" #[(JR.toS (JV.int 0)), (JV.int 1)])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ResetAnimationBehavior" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "ResetRotationAnimationBehavior",
    javaName := "org.allbinary.game.layer.ResetRotationAnimationBehavior",
    super := "ResetAnimationBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("frameUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("resetAnimation_2", #["IndexedAnimationArr", "int"], false, m_resetAnimation_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_ResetRotationAnimationBehavior


