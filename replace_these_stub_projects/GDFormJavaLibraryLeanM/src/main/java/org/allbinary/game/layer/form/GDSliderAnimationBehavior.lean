-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSliderAnimationBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_animationInterfaceFactoryInterfaceArray : JV := (JR.arg jargs 1)
    throw (<- JR.new "RuntimeException" #[])


def m_setAnimationArray_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_animationArray : JV := (JR.arg jargs 0)
    pure JV.null


def m_setValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_itemStateChanged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerAsItem : JV := (JR.arg jargs 0)
    pure JV.null


def m_Value_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDItemAnimationBehavior" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSliderAnimationBehavior",
    javaName := "org.allbinary.game.layer.form.GDSliderAnimationBehavior",
    super := "GDItemAnimationBehavior",
    interfaces := #["GDGameLayerItemStateListener"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("init_2", #["GDObject", "AnimationInterfaceFactoryInterfaceArr"], false, m_init_2), 
        ("setAnimationArray_1", #["IndexedAnimationArr"], false, m_setAnimationArray_1), 
        ("setValue_1", #["int"], false, m_setValue_1), 
        ("add_1", #["GDGameLayer"], false, m_add_1), 
        ("itemStateChanged_1", #["GDGameLayer"], false, m_itemStateChanged_1), 
        ("Value_0", #[], false, m_Value_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSliderAnimationBehavior


