-- Generated Code Do Not Modify
-- package org.allbinary.game.combat.destroy
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDDestroyableSimpleBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setDestroyed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_destroyed : JV := (JR.arg jargs 0)
    let _ := (<- JR.callSuper "DestroyableSimpleBehavior" this "setDestroyed_1" #[l_destroyed])
    pure JV.null


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_ownerLayer : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "DestroyableSimpleBehavior" this #[l_ownerLayer]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDDestroyableSimpleBehavior",
    javaName := "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior",
    super := "DestroyableSimpleBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[],
    methods := #[
        ("setDestroyed_1", #["boolean"], false, m_setDestroyed_1), 
        ("jinit_1", #["CollidableCompositeLayer"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDDestroyableSimpleBehavior


