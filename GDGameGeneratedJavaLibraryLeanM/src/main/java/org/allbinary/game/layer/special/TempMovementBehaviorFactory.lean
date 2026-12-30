-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.special
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TempMovementBehaviorFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "movementBehavior" (<- JR.getStatic "TempMovementBehavior" "NULL_TEMP_MOVEMENT_BEHAVIOR")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TempMovementBehaviorFactory" "instance" (<- JR.new "TempMovementBehaviorFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TempMovementBehaviorFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TempMovementBehaviorFactory",
    javaName := "org.allbinary.game.layer.special.TempMovementBehaviorFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("movementBehavior", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TempMovementBehaviorFactory


