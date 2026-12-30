-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTwodBehavior2

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationBehavior : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "GDTwodBehavior" this #[l_animationBehavior]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDTwodBehavior2",
    javaName := "org.allbinary.game.layer.GDTwodBehavior2",
    super := "GDTwodBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("rotationRemainder_GDTwodBehavior2", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("jinit_1", #["GDAnimationBehaviorBase"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTwodBehavior2


