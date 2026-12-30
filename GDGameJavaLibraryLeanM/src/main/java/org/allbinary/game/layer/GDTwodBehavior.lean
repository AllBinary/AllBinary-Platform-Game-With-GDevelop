-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTwodBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_rotationAnimation : JV := (JR.arg jargs 1)
    pure JV.null


def m_reset_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_gdObject : JV := (JR.arg jargs 1)
    JR.setField this "rotationRemainder" (JR.asF (JV.float 0.0))
    let _ := (<- JR.call (<- JR.getField this "animationBehavior") "set_2" #[l_gameLayer, l_gdObject])
    pure JV.null


def m_updateRotation_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 1))
    let mut l_gdObject : JV := (<- JR.getField l_gameLayer "gdObject")
    let mut l_newPortion : JV := (JR.asF ((<- JR.div (<- JR.mul (<- JR.getField l_gdObject "rotationP") (JR.toF l_timeDelta)) (JV.float 1000.0))))
    JR.setField this "rotationRemainder" (JR.asF (<- JR.add (<- JR.getField this "rotationRemainder") l_newPortion))
    let mut l_angleAdjustment : JV := (JR.asS (JR.toS (<- JR.getField this "rotationRemainder")))
    if JR.truth (<- JR.ne (JR.toI l_angleAdjustment) (JV.int 0)) then
        let mut l_adjustedAngle2 : JV := (JR.asI (<- JR.add (<- JR.getField l_gdObject "angleP") l_angleAdjustment))
        repeat
            if !(JR.truth (<- JR.gt l_adjustedAngle2 (JV.int 359))) then break
            l_adjustedAngle2 := (JR.castLike l_adjustedAngle2 (<- JR.sub l_adjustedAngle2 (JV.int 360)))
            pure ()
        repeat
            if !(JR.truth (<- JR.lt l_adjustedAngle2 (JV.int 0))) then break
            l_adjustedAngle2 := (JR.castLike l_adjustedAngle2 (<- JR.add l_adjustedAngle2 (JV.int 360)))
            pure ()
        let _ := (<- JR.call l_gdObject "setAngle_1" #[(JR.toS l_adjustedAngle2)])
        JR.setField l_gdObject "angleP" (JR.asS (JR.toS l_adjustedAngle2))
        let _ := (<- JR.call (<- JR.call this "getAnimationBehavior_0" #[]) "setRotation_2" #[l_gameLayer, l_angleAdjustment])
        JR.setField this "rotationRemainder" (JR.castLike (<- JR.getField this "rotationRemainder") (<- JR.sub (<- JR.getField this "rotationRemainder") (JR.toF l_angleAdjustment)))
        pure ()
    else
        pure ()
    pure JV.null


def m_getAnimationBehavior_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "animationBehavior")


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationBehavior : JV := (JR.arg jargs 0)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "animationBehavior" l_animationBehavior
    pure this

initialize JR.registerClass {
    name := "GDTwodBehavior",
    javaName := "org.allbinary.game.layer.GDTwodBehavior",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("animationBehavior", JV.null), ("rotationRemainder", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("process_2", #["GDObject", "RotationAnimation"], false, m_process_2), 
        ("reset_2", #["GDGameLayer", "GDObject"], false, m_reset_2), 
        ("updateRotation_2", #["GDGameLayer", "long"], false, m_updateRotation_2), 
        ("getAnimationBehavior_0", #[], false, m_getAnimationBehavior_0), 
        ("jinit_1", #["GDAnimationBehaviorBase"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTwodBehavior


