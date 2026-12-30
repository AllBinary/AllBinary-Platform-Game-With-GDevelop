-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDItemAnimationBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "gameKeyFactory" (<- JR.callStatic "GameKeyFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_select_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameKey : JV := (JR.arg jargs 0)
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 1))
    return (JR.asI (JV.int 0))


def m_onMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_keyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def m_isFocusable_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_setFocus_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_hasFocus : JV := (JR.arg jargs 0)
    JR.setField this "hasFocus" l_hasFocus
    pure JV.null


def m_hasFocus_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "hasFocus")


def m_traverse_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameKeyCode : JV := (JR.asI (JR.arg jargs 0))
    let mut l_top : JV := (JR.asI (JR.arg jargs 1))
    let mut l_bottom : JV := (JR.asI (JR.arg jargs 2))
    let mut l_action : JV := (JR.arg jargs 3)
    return (JR.asI (JV.int 0))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDAnimationBehaviorBase" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDItemAnimationBehavior",
    javaName := "org.allbinary.game.layer.form.GDItemAnimationBehavior",
    super := "GDAnimationBehaviorBase",
    interfaces := #[],
    isInterface := false,
    fields := #[("gameKeyFactory", JV.null), ("hasFocus", (JV.bool false))],
    statics := #[],
    methods := #[
        ("select_2", #["GameKey", "int"], false, m_select_2), 
        ("onMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onMotionGestureEvent_1), 
        ("keyPressed_1", #["int"], false, m_keyPressed_1), 
        ("isFocusable_0", #[], false, m_isFocusable_0), 
        ("setFocus_1", #["boolean"], false, m_setFocus_1), 
        ("hasFocus_0", #[], false, m_hasFocus_0), 
        ("traverse_4", #["int", "int", "int", "boolean"], false, m_traverse_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDItemAnimationBehavior


