-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDIndividualAnimationBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDIndividualAnimationBehavior" "instance" (<- JR.new "GDIndividualAnimationBehavior" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDIndividualAnimationBehavior" "instance")


def m_hasAnimationEnded_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_current : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.cor (JR.not (<- JR.call l_current "isLastFrame_0" #[])) (do pure (JR.not ((<- JR.instanceOf (<- JR.call l_current "getAnimationBehavior_0" #[]) "IndexedAnimationBehavior"))))) then
        return (JV.bool false)
    let mut l_behavior : JV := (<- JR.call l_current "getAnimationBehavior_0" #[])
    return (<- JR.cand (<- JR.ge (<- JR.getField l_behavior "loopTotal") (JV.int 0)) (do pure (<- JR.ge (<- JR.getField l_behavior "elapsedTime") (<- JR.getField l_behavior "frameDelayTime"))))


def m_animate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_initIndexedAnimationInterfaceArray : JV := (JR.arg jargs 1)
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 2))
    try
        if JR.truth (<- JR.cor (<- JR.le l_timeDelta (JV.long 0)) (do pure (<- JR.eq (<- JR.getField l_gdObject "timeScale") (JV.float 0.0)))) then
            return JV.null
        let mut l_indexedAnimation : JV := (<- JR.aget l_initIndexedAnimationInterfaceArray (<- JR.getField l_gdObject "animation"))
        let mut l_expected : JV := (JR.asI (<- JR.call l_gdObject "animationFrameCount_0" #[]))
        if JR.truth (<- JR.cand (<- JR.gt l_expected (JV.int 0)) (do pure (<- JR.ne l_expected (<- JR.call l_indexedAnimation "getSize_0" #[])))) then
            return JV.null
        let mut l_timing : JV := (<- JR.call l_indexedAnimation "getAnimationBehavior_0" #[])
        let mut l_forward : JV := (<- JR.gt (<- JR.getField l_gdObject "timeScale") (JV.float 0.0))
        let mut l_looping : JV := (<- JR.lt (<- JR.getField l_timing "loopTotal") (JV.int 0))
        let mut l_delay : JV := (JR.asJ (<- JR.getField l_timing "frameDelayTime"))
        let mut l_scaledDelta : JV := (JR.asJ (<- JR.callStatic "Math" "round_1" #[(<- JR.mul l_timeDelta (<- JR.callStatic "Math" "abs_1" #[(JR.toD (<- JR.getField l_gdObject "timeScale"))]))]))
        let mut l_elapsed : JV := (JR.asJ (<- JR.add (<- JR.callStatic "Math" "min_2" #[(<- JR.getField l_timing "elapsedTime"), (<- JR.sub (<- JR.getStatic "Long" "MAX_VALUE") l_scaledDelta)]) l_scaledDelta))
        let mut l_steps : JV := (JR.asJ (<- JR.cond (<- JR.gt l_delay (JV.long 0)) (do pure (<- JR.div l_elapsed l_delay)) (do pure (JV.int 1))))
        JR.setField l_timing "elapsedTime" (<- JR.cond (<- JR.gt l_delay (JV.long 0)) (do pure (<- JR.rem l_elapsed l_delay)) (do pure (JV.int 0)))
        let mut l_size : JV := (JR.asI (<- JR.call l_indexedAnimation "getSize_0" #[]))
        if JR.truth (<- JR.cand l_looping (do pure (<- JR.gt l_size (JV.int 0)))) then
            l_steps := (JR.castLike l_steps (<- JR.rem l_steps (JR.toJ l_size)))
            pure ()
        else
            l_steps := (JR.asJ (<- JR.callStatic "Math" "min_2" #[l_steps, (<- JR.callStatic "Math" "max_2" #[(JV.int 1), l_size])]))
            pure ()
        repeat
            if !(JR.truth (<- JR.gt l_steps (JV.long 0))) then break
            if JR.truth (<- JR.cand (<- JR.cand (JR.not l_looping) (do pure l_forward)) (do pure (<- JR.call l_indexedAnimation "isLastFrame_0" #[]))) then
                JR.setField l_timing "elapsedTime" l_delay
                break
            if JR.truth l_forward then
                let _ := (<- JR.call l_indexedAnimation "nextFrame_0" #[])
                pure ()
            else
                let _ := (<- JR.call l_indexedAnimation "previousFrame_0" #[])
                pure ()
            l_steps := (JR.dec l_steps)
            pure ()
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
            let _ := (<- JR.call (<- JR.getInherited this "GDIndividualAnimationBehavior" "logUtil") "put_4" #[(<- JR.getField l_commonStrings "EXCEPTION"), this, (JV.str "animate"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDAnimationBehaviorBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDIndividualAnimationBehavior",
    javaName := "org.allbinary.game.layer.GDIndividualAnimationBehavior",
    super := "GDAnimationBehaviorBase",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("hasAnimationEnded_1", #["IndexedAnimation"], true, m_hasAnimationEnded_1), 
        ("animate_3", #["GDObject", "IndexedAnimationArr", "long"], false, m_animate_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDIndividualAnimationBehavior


