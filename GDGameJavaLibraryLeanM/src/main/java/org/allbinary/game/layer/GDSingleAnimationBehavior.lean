-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSingleAnimationBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "elapsedTime" (JR.asJ (JV.long 0))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDSingleAnimationBehavior" "instance" (<- JR.new "GDSingleAnimationBehavior" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDSingleAnimationBehavior" "instance")


def m_animate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_initIndexedAnimationInterfaceArray : JV := (JR.arg jargs 1)
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 2))
    try
        JR.setField this "elapsedTime" (JR.castLike (<- JR.getField this "elapsedTime") (<- JR.add (<- JR.getField this "elapsedTime") l_timeDelta))
        if JR.truth (<- JR.gt (<- JR.getField this "elapsedTime") (JV.long 200)) then
            JR.setField this "elapsedTime" (JR.asJ (<- JR.sub (<- JR.getField this "elapsedTime") (JV.long 200)))
            let _ := (<- JR.call (<- JR.aget l_initIndexedAnimationInterfaceArray (<- JR.getField l_gdObject "animation")) "nextFrame_0" #[])
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getInherited this "GDSingleAnimationBehavior" "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "animate"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDAnimationBehaviorBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSingleAnimationBehavior",
    javaName := "org.allbinary.game.layer.GDSingleAnimationBehavior",
    super := "GDAnimationBehaviorBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("elapsedTime", (JV.long 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("animate_3", #["GDObject", "IndexedAnimationArr", "long"], false, m_animate_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSingleAnimationBehavior


