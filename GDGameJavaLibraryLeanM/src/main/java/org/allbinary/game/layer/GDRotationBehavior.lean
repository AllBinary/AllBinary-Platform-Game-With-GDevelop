-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDRotationBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "frameUtil" (<- JR.callStatic "FrameUtil" "getInstance_0" #[])
    JR.setField this "rotationAnimationInterfaceArrayP" (<- JR.getField (<- JR.callStatic "NullRotationAnimationFactory" "getFactoryInstance_0" #[]) "NULL_ROTATION_ANIMATION_ARRAY")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_animationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 1)
    let mut l_size : JV := (JR.asI (<- JR.alen l_animationInterfaceFactoryInterfaceArray))
    let mut l_initIndexedAnimationInterfaceArray : JV := (<- JR.newArray "L" 1 #[l_size])
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            try
                JR.aset l_initIndexedAnimationInterfaceArray l_index (<- JR.call (<- JR.aget l_animationInterfaceFactoryInterfaceArray l_index) "getInstance_1" #[(JV.int 0)])
                pure ()
            catch jex0 =>
                if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
                    let mut l_e : JV := jex0
                    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                    let _ := (<- JR.call (<- JR.getInherited this "GDRotationBehavior" "logUtil") "put_4" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call (<- JR.aget l_animationInterfaceFactoryInterfaceArray l_index) "toString_0" #[])]) "append_1" #[(JV.str " index: ")]) "appendint_1" #[l_index]) "toString_0" #[]), this, (<- JR.getField l_commonStrings "CONSTRUCTOR"), l_e])
                    let _ := (<- JR.call (<- JR.getInherited this "GDRotationBehavior" "logUtil") "put_4" #[(<- JR.call l_gdObject "toString_0" #[]), this, (<- JR.getField l_commonStrings "CONSTRUCTOR"), l_e])
                    pure ()
                else
                    throw jex0
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    JR.setField this "rotationAnimationInterfaceArrayP" l_initIndexedAnimationInterfaceArray
    return l_initIndexedAnimationInterfaceArray


def m_setAnimationArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rotationAnimationInterfaceArray : JV := (JR.arg jargs 0)
    JR.setField this "rotationAnimationInterfaceArrayP" l_rotationAnimationInterfaceArray
    pure JV.null


def m_getRotationAnimationInterfaceArray_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "rotationAnimationInterfaceArrayP")


def m_set_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_gdObject : JV := (JR.arg jargs 1)
    let mut l_size : JV := (JR.asI (<- JR.alen (<- JR.getField this "rotationAnimationInterfaceArrayP")))
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index l_size)) then break
            let _ := (<- JR.call (<- JR.aget (<- JR.getField this "rotationAnimationInterfaceArrayP") l_index) "setFrame_1" #[(<- JR.call (<- JR.getField this "frameUtil") "getFrameForAngle_2" #[(JR.toS (JV.int 0)), (JV.int 1)])])
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_setRotation_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_angleAdjustment : JV := (JR.asS (JR.arg jargs 1))
    let mut l_gdObject : JV := (<- JR.getField l_gameLayer "gdObject")
    let mut l_rotationAnimation : JV := JV.null
    l_rotationAnimation := (<- JR.aget (<- JR.getField this "rotationAnimationInterfaceArrayP") (<- JR.getField l_gdObject "animation"))
    if JR.truth (<- JR.gt (JR.toI l_angleAdjustment) (JV.int 0)) then
        let mut l_value : JV := (JR.asS l_angleAdjustment)
        repeat
            if !(JR.truth (<- JR.gt (JR.toI l_value) (JV.int 0))) then break
            let _ := (<- JR.call l_rotationAnimation "nextRotation_0" #[])
            l_value := (JR.dec l_value)
            pure ()
        pure ()
    else
        let mut l_value : JV := (JR.asS l_angleAdjustment)
        repeat
            if !(JR.truth (<- JR.lt (JR.toI l_value) (JV.int 0))) then break
            let _ := (<- JR.call l_rotationAnimation "previousRotation_0" #[])
            l_value := (JR.inc l_value)
            pure ()
        pure ()
    pure JV.null


def m_toString_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (JR.arg jargs 1)
    let mut l_rotationAnimation : JV := (<- JR.aget (<- JR.getField this "rotationAnimationInterfaceArrayP") (<- JR.getField l_gdObject "animation"))
    let _ := (<- JR.call (<- JR.call l_stringBuffer "append_1" #[(<- JR.getField (<- JR.callStatic "GraphicsStrings" "getInstance_0" #[]) "ANGLE")]) "appendint_1" #[(JR.toI (<- JR.call (<- JR.call l_rotationAnimation "getAngleInfoP_0" #[]) "getAngle_0" #[]))])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDAnimationBehaviorBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDRotationBehavior",
    javaName := "org.allbinary.game.layer.GDRotationBehavior",
    super := "GDAnimationBehaviorBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("frameUtil", JV.null), ("rotationAnimationInterfaceArrayP", JV.null)],
    statics := #[],
    methods := #[
        ("init_2", #["GDObject", "AnimationInterfaceFactoryInterfaceArr"], false, m_init_2), 
        ("setAnimationArray_1", #["IndexedAnimationArr"], false, m_setAnimationArray_1), 
        ("getRotationAnimationInterfaceArray_0", #[], false, m_getRotationAnimationInterfaceArray_0), 
        ("set_2", #["GDGameLayer", "GDObject"], false, m_set_2), 
        ("setRotation_2", #["GDGameLayer", "short"], false, m_setRotation_2), 
        ("toString_2", #["GDObject", "StringMaker"], false, m_toString_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDRotationBehavior


