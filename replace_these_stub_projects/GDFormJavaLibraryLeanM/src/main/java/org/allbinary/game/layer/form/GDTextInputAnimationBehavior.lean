-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTextInputAnimationBehavior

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


def m_add_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    pure JV.null


def m_itemStateChanged_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerAsItem : JV := (JR.arg jargs 0)
    pure JV.null


def m_onMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_keyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def m_setFocus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hasFocus : JV := (JR.arg jargs 0)
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDItemAnimationBehavior" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDTextInputAnimationBehavior",
    javaName := "org.allbinary.game.layer.form.GDTextInputAnimationBehavior",
    super := "GDItemAnimationBehavior",
    interfaces := #["GDGameLayerItemStateListener"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("init_2", #["GDObject", "AnimationInterfaceFactoryInterfaceArr"], false, m_init_2), 
        ("setAnimationArray_1", #["IndexedAnimationArr"], false, m_setAnimationArray_1), 
        ("add_1", #["GDGameLayer"], false, m_add_1), 
        ("itemStateChanged_1", #["GDGameLayer"], false, m_itemStateChanged_1), 
        ("onMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onMotionGestureEvent_1), 
        ("keyPressed_1", #["int"], false, m_keyPressed_1), 
        ("setFocus_1", #["boolean"], false, m_setFocus_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTextInputAnimationBehavior


