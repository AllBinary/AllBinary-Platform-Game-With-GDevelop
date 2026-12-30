-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDThreedBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_reset_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_gdObject : JV := (JR.arg jargs 1)
    let _ := (<- JR.callSuper "GDTwodBehavior" this "reset_2" #[l_gameLayer, l_gdObject])
    JR.setField this "rotationRemainderZ" (JR.asF (JV.float 0.0))
    pure JV.null


def m_updateRotation_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 1))
    let _ := (<- JR.callSuper "GDTwodBehavior" this "updateRotation_2" #[l_gameLayer, l_timeDelta])
    let mut l_gdObject : JV := (<- JR.getField l_gameLayer "gdObject")
    let mut l_newPortion : JV := (JR.asF ((<- JR.div (<- JR.mul (<- JR.getField l_gdObject "rotationZP") (JR.toF l_timeDelta)) (JV.float 1000.0))))
    JR.setField this "rotationRemainderZ" (JR.asF (<- JR.add (<- JR.getField this "rotationRemainderZ") l_newPortion))
    let mut l_angleAdjustment : JV := (JR.asS (JR.toS (<- JR.getField this "rotationRemainderZ")))
    if JR.truth (<- JR.ne (JR.toI l_angleAdjustment) (JV.int 0)) then
        JR.setField l_gdObject "angleP" (JR.asS (JR.toS ((<- JR.add (<- JR.getField l_gdObject "angleP") l_angleAdjustment))))
        let _ := (<- JR.call this "setRotationZ_2" #[l_gdObject, l_angleAdjustment])
        JR.setField this "rotationRemainderZ" (JR.castLike (<- JR.getField this "rotationRemainderZ") (<- JR.sub (<- JR.getField this "rotationRemainderZ") (JR.toF l_angleAdjustment)))
        pure ()
    else
        pure ()
    pure JV.null


def m_setRotationZ_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_angleAdjustment : JV := (JR.asS (JR.arg jargs 1))
    let mut l_rotationAnimation : JV := (<- JR.aget (<- JR.getField this "rotationAnimationInterfaceArray") (<- JR.getField l_gdObject "animation"))
    if JR.truth (<- JR.gt (JR.toI l_angleAdjustment) (JV.int 0)) then
        let mut l_value : JV := (JR.asS l_angleAdjustment)
        repeat
            if !(JR.truth (<- JR.gt (JR.toI l_value) (JV.int 0))) then break
            let _ := (<- JR.call l_rotationAnimation "nextRotationZ_0" #[])
            l_value := (JR.dec l_value)
            pure ()
        pure ()
    else
        let mut l_value : JV := (JR.asS l_angleAdjustment)
        repeat
            if !(JR.truth (<- JR.lt (JR.toI l_value) (JV.int 0))) then break
            let _ := (<- JR.call l_rotationAnimation "previousRotationZ_0" #[])
            l_value := (JR.inc l_value)
            pure ()
        pure ()
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationBehavior : JV := (JR.arg jargs 0)
    let mut l_rotationAnimationInterfaceArray : JV := (JR.arg jargs 1)
    let _ <- JR.superInit "GDTwodBehavior" this #[l_animationBehavior]
    let _ <- jfields this
    JR.setField this "rotationAnimationInterfaceArray" l_rotationAnimationInterfaceArray
    pure this

initialize JR.registerClass {
    name := "GDThreedBehavior",
    javaName := "org.allbinary.game.layer.GDThreedBehavior",
    super := "GDTwodBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("rotationAnimationInterfaceArray", JV.null), ("rotationRemainderZ", (JV.float 0.0))],
    statics := #[],
    methods := #[
        ("reset_2", #["GDGameLayer", "GDObject"], false, m_reset_2), 
        ("updateRotation_2", #["GDGameLayer", "long"], false, m_updateRotation_2), 
        ("setRotationZ_2", #["GDObject", "short"], false, m_setRotationZ_2), 
        ("jinit_2", #["GDAnimationBehaviorBase", "RotationAnimationArr"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDThreedBehavior


