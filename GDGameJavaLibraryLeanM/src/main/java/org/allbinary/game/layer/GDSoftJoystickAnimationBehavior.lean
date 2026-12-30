-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSoftJoystickAnimationBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "touchMotionGestureFactory" (<- JR.callStatic "TouchMotionGestureFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_animationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 1)
    let mut l_indexedAnimationArray : JV := (<- JR.callSuper "GDAnimationBehaviorBase" this "init_2" #[l_gdObject, l_animationInterfaceFactoryInterfaceArray])
    let mut l_simultaneousCompoundIndexedAnimation : JV := (<- JR.aget l_indexedAnimationArray (JV.int 0))
    let mut l_animation : JV := (<- JR.aget (<- JR.call l_simultaneousCompoundIndexedAnimation "getAnimationInterfaceArray_0" #[]) (JV.int 1))
    if JR.truth (<- JR.call (<- JR.callStatic "GDConfig" "getInstance_0" #[]) "isFingerControls_0" #[]) then
        let _ := (<- JR.call l_animation "setDx_1" #[(<- JR.shr (<- JR.getField l_gdObject "width") (JV.int 2))])
        let _ := (<- JR.call l_animation "setDy_1" #[(<- JR.shr (<- JR.getField l_gdObject "height") (JV.int 2))])
        pure ()
    JR.setField this "initialX" (JR.asI (<- JR.call l_animation "getDx_0" #[]))
    JR.setField this "initialY" (JR.asI (<- JR.call l_animation "getDy_0" #[]))
    return l_indexedAnimationArray


def m_set_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_gdObject : JV := (JR.arg jargs 1)
    let mut l_simultaneousCompoundIndexedAnimation : JV := (<- JR.aget (<- JR.call l_gameLayer "getIndexedAnimationInterfaceArray_0" #[]) (JV.int 0))
    let mut l_animation : JV := (<- JR.aget (<- JR.call l_simultaneousCompoundIndexedAnimation "getAnimationInterfaceArray_0" #[]) (JV.int 1))
    let mut l_softJoystickInterface : JV := l_gdObject
    let mut l_point : JV := (<- JR.call l_softJoystickInterface "getPoint_0" #[])
    if JR.truth (<- JR.eq l_point (<- JR.getField (<- JR.callStatic "PointFactory" "getInstance_0" #[]) "ZERO_ZERO")) then
        let _ := (<- JR.call l_animation "setDx_1" #[(<- JR.getField this "initialX")])
        let _ := (<- JR.call l_animation "setDy_1" #[(<- JR.getField this "initialY")])
        pure ()
    else
        let _ := (<- JR.call l_animation "setDx_1" #[(<- JR.sub (<- JR.sub (<- JR.call l_point "getX_0" #[]) (<- JR.call l_gameLayer "getXP_0" #[])) ((<- JR.shr (<- JR.call l_gameLayer "getWidth_0" #[]) (JV.int 2))))])
        let _ := (<- JR.call l_animation "setDy_1" #[(<- JR.sub (<- JR.sub (<- JR.call l_point "getY_0" #[]) (<- JR.call l_gameLayer "getYP_0" #[])) ((<- JR.shr (<- JR.call l_gameLayer "getHeight_0" #[]) (JV.int 2))))])
        pure ()
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDAnimationBehaviorBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSoftJoystickAnimationBehavior",
    javaName := "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior",
    super := "GDAnimationBehaviorBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("touchMotionGestureFactory", JV.null), ("initialX", (JV.int 0)), ("initialY", (JV.int 0))],
    statics := #[],
    methods := #[
        ("init_2", #["GDObject", "AnimationInterfaceFactoryInterfaceArr"], false, m_init_2), 
        ("set_2", #["GDGameLayer", "GDObject"], false, m_set_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSoftJoystickAnimationBehavior


