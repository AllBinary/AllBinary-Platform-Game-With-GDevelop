// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer.form
// jimport org.allbinary.game.input.event.DownKeyEventListenerInterface
// jimport org.allbinary.game.input.event.GameKeyEvent
// jimport org.allbinary.game.input.event.RawKeyEventListener
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.util.event.AllBinaryEventObject

// jclass GDForm extends Object implements RawKeyEventListener DownKeyEventListenerInterface
GDForm__sinit: i64 = 0;
GDForm__clinit :: proc() -> i64 {
    if GDForm__sinit != 0 { return 0; }
    GDForm__sinit = 1;
    Object__clinit();
    return 0;
}
GDForm__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDForm__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDForm__initFields(this);
    return 0;
}
GDForm__new_0 :: proc() -> i64 {
    GDForm__clinit();
    this := jnew(jcid_GDForm, jsize_GDForm);
    GDForm__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDForm__m_onEventRaw_3 :: proc(this: i64, p_keyCode: i64, p_deviceId: i64, p_repeated: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    l_deviceId: i64 = p_deviceId;
    l_repeated: i64 = p_repeated;
    return 0;
}
GDForm__m_submit_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDForm__m_open_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDForm__m_close_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDForm__m_onMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    return 0;
}
GDForm__m_onPressGameKeyEvent_1 :: proc(this: i64, p_gameKeyEvent: i64) -> i64 {
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GDForm__m_onDownGameKeyEvent_1 :: proc(this: i64, p_gameKeyEvent: i64) -> i64 {
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GDForm__m_onDownKeyEvent_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
    return 0;
}
GDForm__m_onDownKey_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
    return 0;
}
GDForm__m_onUpGameKeyEvent_1 :: proc(this: i64, p_gameKeyEvent: i64) -> i64 {
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GDForm__m_onEvent_1 :: proc(this: i64, p_eventObject: i64) -> i64 {
    l_eventObject: i64 = p_eventObject;
    return 0;
}
GDForm__m_append_1 :: proc(this: i64, p_gameLayerAsItem: i64) -> i64 {
    l_gameLayerAsItem: i64 = p_gameLayerAsItem;
        { return (-1); }
    return 0;
}
GDForm__m_delete_1 :: proc(this: i64, p_itemNum: i64) -> i64 {
    l_itemNum: i64 = p_itemNum;
    return 0;
}
GDForm__m_deleteAll_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDForm__m_get_1 :: proc(this: i64, p_itemNum: i64) -> i64 {
    l_itemNum: i64 = p_itemNum;
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDForm__m_getHeight_0 :: proc(this: i64) -> i64 {
        { return (-1); }
    return 0;
}
GDForm__m_getWidth_0 :: proc(this: i64) -> i64 {
        { return (-1); }
    return 0;
}
GDForm__m_insert_2 :: proc(this: i64, p_itemNum: i64, p_gameLayerAsItem: i64) -> i64 {
    l_itemNum: i64 = p_itemNum;
    l_gameLayerAsItem: i64 = p_gameLayerAsItem;
    return 0;
}
GDForm__m_set_2 :: proc(this: i64, p_itemNum: i64, p_gameLayerAsItem: i64) -> i64 {
    l_itemNum: i64 = p_itemNum;
    l_gameLayerAsItem: i64 = p_gameLayerAsItem;
    return 0;
}
GDForm__m_setItemStateListener_1 :: proc(this: i64, p_iListener: i64) -> i64 {
    l_iListener: i64 = p_iListener;
    return 0;
}
GDForm__m_size_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDForm__m_fireItemStateListener_1 :: proc(this: i64, p_gameLayerAsItem: i64) -> i64 {
    l_gameLayerAsItem: i64 = p_gameLayerAsItem;
    return 0;
}
GDForm__m_fireItemStateListener_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDForm__m_hideNotify_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDForm__m_keyPressed_1 :: proc(this: i64, p_keyCode: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    return 0;
}
GDForm__m_keyReleased_1 :: proc(this: i64, p_keyCode: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    return 0;
}
GDForm__m_keyRepeated_1 :: proc(this: i64, p_keyCode: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    return 0;
}
GDForm__m_keyPressedByDevice_2 :: proc(this: i64, p_keyCode: i64, p_deviceId: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    l_deviceId: i64 = p_deviceId;
    return 0;
}
GDForm__m_keyReleasedByDevice_2 :: proc(this: i64, p_keyCode: i64, p_deviceId: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    l_deviceId: i64 = p_deviceId;
    return 0;
}
GDForm__m_showNotify_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDForm__m_traverse_3 :: proc(this: i64, p_keyCode: i64, p_top: i64, p_bottom: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    l_top: i64 = p_top;
    l_bottom: i64 = p_bottom;
        { return (-1); }
    return 0;
}
GDForm__m_getTopVisibleIndex_1 :: proc(this: i64, p_top: i64) -> i64 {
    l_top: i64 = p_top;
        { return (-1); }
    return 0;
}
GDForm__m_getBottomVisibleIndex_1 :: proc(this: i64, p_bottom: i64) -> i64 {
    l_bottom: i64 = p_bottom;
        { return (-1); }
    return 0;
}
GDForm__m_getHeightToItem_1 :: proc(this: i64, p_itemIndex: i64) -> i64 {
    l_itemIndex: i64 = p_itemIndex;
        { return (-1); }
    return 0;
}
GDForm__m_reset_0 :: proc(this: i64) -> i64 {
    return 0;
}

