-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.form
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDForm

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_onEventRaw_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    let mut l_deviceId : JV := (JR.asI (JR.arg jargs 1))
    let mut l_repeated : JV := (JR.arg jargs 2)
    pure JV.null


def m_submit_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_open_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_close_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_onMotionGestureEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_onPressGameKeyEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameKeyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_onDownGameKeyEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameKeyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_onDownKeyEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyInteger : JV := (JR.arg jargs 0)
    pure JV.null


def m_onDownKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyInteger : JV := (JR.arg jargs 0)
    pure JV.null


def m_onUpGameKeyEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameKeyEvent : JV := (JR.arg jargs 0)
    pure JV.null


def m_onEvent_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_eventObject : JV := (JR.arg jargs 0)
    pure JV.null


def m_append_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerAsItem : JV := (JR.arg jargs 0)
    return (JR.asI (JV.int (-1)))


def m_delete_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemNum : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def m_deleteAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemNum : JV := (JR.asI (JR.arg jargs 0))
    throw (<- JR.new "RuntimeException" #[])


def m_getHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int (-1)))


def m_getWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int (-1)))


def m_insert_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemNum : JV := (JR.asI (JR.arg jargs 0))
    let mut l_gameLayerAsItem : JV := (JR.arg jargs 1)
    pure JV.null


def m_set_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemNum : JV := (JR.asI (JR.arg jargs 0))
    let mut l_gameLayerAsItem : JV := (JR.arg jargs 1)
    pure JV.null


def m_setItemStateListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_iListener : JV := (JR.arg jargs 0)
    pure JV.null


def m_size_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (JV.int 0))


def m_fireItemStateListener_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerAsItem : JV := (JR.arg jargs 0)
    pure JV.null


def m_fireItemStateListener_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_hideNotify_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_keyPressed_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def m_keyReleased_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def m_keyRepeated_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    pure JV.null


def m_keyPressedByDevice_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    let mut l_deviceId : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_keyReleasedByDevice_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    let mut l_deviceId : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_showNotify_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_traverse_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyCode : JV := (JR.asI (JR.arg jargs 0))
    let mut l_top : JV := (JR.asI (JR.arg jargs 1))
    let mut l_bottom : JV := (JR.asI (JR.arg jargs 2))
    return (JR.asI (JV.int (-1)))


def m_getTopVisibleIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_top : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (JV.int (-1)))


def m_getBottomVisibleIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_bottom : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (JV.int (-1)))


def m_getHeightToItem_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_itemIndex : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI (JV.int (-1)))


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDForm",
    javaName := "org.allbinary.game.layer.form.GDForm",
    super := "Object",
    interfaces := #["RawKeyEventListener", "DownKeyEventListenerInterface"],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("onEventRaw_3", #["int", "int", "boolean"], false, m_onEventRaw_3), 
        ("submit_0", #[], false, m_submit_0), 
        ("open_0", #[], false, m_open_0), 
        ("close_0", #[], false, m_close_0), 
        ("onMotionGestureEvent_1", #["MotionGestureEvent"], false, m_onMotionGestureEvent_1), 
        ("onPressGameKeyEvent_1", #["GameKeyEvent"], false, m_onPressGameKeyEvent_1), 
        ("onDownGameKeyEvent_1", #["GameKeyEvent"], false, m_onDownGameKeyEvent_1), 
        ("onDownKeyEvent_1", #["GameKeyEvent"], false, m_onDownKeyEvent_1), 
        ("onDownKey_1", #["Integer"], false, m_onDownKey_1), 
        ("onUpGameKeyEvent_1", #["GameKeyEvent"], false, m_onUpGameKeyEvent_1), 
        ("onEvent_1", #["AllBinaryEventObject"], false, m_onEvent_1), 
        ("append_1", #["GDGameLayer"], false, m_append_1), 
        ("delete_1", #["int"], false, m_delete_1), 
        ("deleteAll_0", #[], false, m_deleteAll_0), 
        ("get_1", #["int"], false, m_get_1), 
        ("getHeight_0", #[], false, m_getHeight_0), 
        ("getWidth_0", #[], false, m_getWidth_0), 
        ("insert_2", #["int", "GDGameLayer"], false, m_insert_2), 
        ("set_2", #["int", "GDGameLayer"], false, m_set_2), 
        ("setItemStateListener_1", #["GDGameLayerItemStateListener"], false, m_setItemStateListener_1), 
        ("size_0", #[], false, m_size_0), 
        ("fireItemStateListener_1", #["GDGameLayer"], false, m_fireItemStateListener_1), 
        ("fireItemStateListener_0", #[], false, m_fireItemStateListener_0), 
        ("hideNotify_0", #[], false, m_hideNotify_0), 
        ("keyPressed_1", #["int"], false, m_keyPressed_1), 
        ("keyReleased_1", #["int"], false, m_keyReleased_1), 
        ("keyRepeated_1", #["int"], false, m_keyRepeated_1), 
        ("keyPressedByDevice_2", #["int", "int"], false, m_keyPressedByDevice_2), 
        ("keyReleasedByDevice_2", #["int", "int"], false, m_keyReleasedByDevice_2), 
        ("showNotify_0", #[], false, m_showNotify_0), 
        ("traverse_3", #["int", "int", "int"], false, m_traverse_3), 
        ("getTopVisibleIndex_1", #["int"], false, m_getTopVisibleIndex_1), 
        ("getBottomVisibleIndex_1", #["int"], false, m_getBottomVisibleIndex_1), 
        ("getHeightToItem_1", #["int"], false, m_getHeightToItem_1), 
        ("reset_0", #[], false, m_reset_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDForm


