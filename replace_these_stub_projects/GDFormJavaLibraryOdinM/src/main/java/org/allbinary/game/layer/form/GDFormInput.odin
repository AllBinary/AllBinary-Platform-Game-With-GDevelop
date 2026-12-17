/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
 * 
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 * 
 * Created By: Travis Berthelot 
 *  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer.form
// jimport org.allbinary.game.input.KeyInterface
// jimport org.allbinary.game.input.event.DownGameKeyEventListenerInterface
// jimport org.allbinary.game.input.event.DownKeyEventListenerInterface
// jimport org.allbinary.game.input.event.GameKeyEvent
// jimport org.allbinary.game.input.event.GameKeyEventListenerInterface
// jimport org.allbinary.game.input.event.RawKeyEventListener
// jimport org.allbinary.game.input.event.UpGameKeyEventListenerInterface
// jimport org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.util.event.AllBinaryEventObject

// jclass GDFormInput extends Object implements KeyInterface DownGameKeyEventListenerInterface BaseMotionGestureEventListener RawKeyEventListener DownKeyEventListenerInterface
GDFormInput__sinit: i64 = 0;
GDFormInput__clinit :: proc() -> i64 {
    if GDFormInput__sinit != 0 { return 0; }
    GDFormInput__sinit = 1;
    Object__clinit();
    return 0;
}
GDFormInput__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDFormInput__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDFormInput__initFields(this);
}
GDFormInput__new_0 :: proc() -> i64 {
    GDFormInput__clinit();
    this := jnew(jcid_GDFormInput, jsize_GDFormInput);
    GDFormInput__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDFormInput__m_onEventRaw_3 :: proc(this: i64, p_keyCode: i64, p_deviceId: i64, p_repeated: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    l_deviceId: i64 = p_deviceId;
    l_repeated: i64 = p_repeated;
    return 0;
}
GDFormInput__m_onEvent_1 :: proc(this: i64, p_eventObject: i64) -> i64 {
    l_eventObject: i64 = p_eventObject;
    return 0;
}
GDFormInput__m_onPressGameKeyEvent_1 :: proc(this: i64, p_gameKeyEvent: i64) -> i64 {
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GDFormInput__m_onDownGameKeyEvent_1 :: proc(this: i64, p_gameKeyEvent: i64) -> i64 {
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GDFormInput__m_onDownKeyEvent_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
    return 0;
}
GDFormInput__m_onDownKey_1 :: proc(this: i64, p_keyInteger: i64) -> i64 {
    l_keyInteger: i64 = p_keyInteger;
    return 0;
}
GDFormInput__m_onUpGameKeyEvent_1 :: proc(this: i64, p_gameKeyEvent: i64) -> i64 {
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}
GDFormInput__m_onMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    return 0;
}
GDFormInput__m_onScrolledMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    return 0;
}
GDFormInput__m_keyPressed_1 :: proc(this: i64, p_keyCode: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    return 0;
}
GDFormInput__m_keyReleased_1 :: proc(this: i64, p_keyCode: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    return 0;
}
GDFormInput__m_keyPressedByDevice_2 :: proc(this: i64, p_keyCode: i64, p_deviceId: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    l_deviceId: i64 = p_deviceId;
    return 0;
}
GDFormInput__m_keyReleasedByDevice_2 :: proc(this: i64, p_keyCode: i64, p_deviceId: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    l_deviceId: i64 = p_deviceId;
    return 0;
}
GDFormInput__m_reset_0 :: proc(this: i64) -> i64 {
    return 0;
}

