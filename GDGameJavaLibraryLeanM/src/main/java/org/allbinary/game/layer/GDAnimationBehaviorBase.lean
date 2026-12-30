-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDAnimationBehaviorBase

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDAnimationBehaviorBase" "instance" (<- JR.new "GDAnimationBehaviorBase" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDAnimationBehaviorBase" "instance")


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
                JR.aset l_initIndexedAnimationInterfaceArray l_index (<- JR.call (<- JR.aget l_animationInterfaceFactoryInterfaceArray l_index) "getInstance_1" #[(<- JR.call l_gdObject "hashCode_0" #[])])
                pure ()
            catch jex0 =>
                if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
                    let mut l_e : JV := jex0
                    let mut l_commonStrings : JV := (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringMaker" #[]) "append_1" #[(<- JR.call (<- JR.aget l_animationInterfaceFactoryInterfaceArray l_index) "toString_0" #[])]) "append_1" #[(JV.str " index: ")]) "appendint_1" #[l_index]) "toString_0" #[]), this, (<- JR.getField l_commonStrings "CONSTRUCTOR"), l_e])
                    let _ := (<- JR.call (<- JR.getField this "logUtil") "put_4" #[(<- JR.call l_gdObject "toString_0" #[]), this, (<- JR.getField l_commonStrings "CONSTRUCTOR"), l_e])
                    pure ()
                else
                    throw jex0
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    return l_initIndexedAnimationInterfaceArray


def m_setAnimationArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_rotationAnimationInterfaceArray : JV := (JR.arg jargs 0)
    pure JV.null


def m_hasFocus_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool false)


def m_setFocus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_focused : JV := (JR.arg jargs 0)
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_set_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_gdObject : JV := (JR.arg jargs 1)
    pure JV.null


def m_setRotation_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_angleAdjustment : JV := (JR.asS (JR.arg jargs 1))
    pure JV.null


def m_animate_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_initIndexedAnimationInterfaceArray : JV := (JR.arg jargs 1)
    let mut l_timeDelta : JV := (JR.asJ (JR.arg jargs 2))
    pure JV.null


def m_toString_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_stringBuffer : JV := (JR.arg jargs 1)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDAnimationBehaviorBase",
    javaName := "org.allbinary.game.layer.GDAnimationBehaviorBase",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("init_2", #["GDObject", "AnimationInterfaceFactoryInterfaceArr"], false, m_init_2), 
        ("setAnimationArray_1", #["IndexedAnimationArr"], false, m_setAnimationArray_1), 
        ("hasFocus_0", #[], false, m_hasFocus_0), 
        ("setFocus_1", #["boolean"], false, m_setFocus_1), 
        ("add_1", #["GDGameLayer"], false, m_add_1), 
        ("set_2", #["GDGameLayer", "GDObject"], false, m_set_2), 
        ("setRotation_2", #["GDGameLayer", "short"], false, m_setRotation_2), 
        ("animate_3", #["GDObject", "IndexedAnimationArr", "long"], false, m_animate_3), 
        ("toString_2", #["GDObject", "StringMaker"], false, m_toString_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDAnimationBehaviorBase


