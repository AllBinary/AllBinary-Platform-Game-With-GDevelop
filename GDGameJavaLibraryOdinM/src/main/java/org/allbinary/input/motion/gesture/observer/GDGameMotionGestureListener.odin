/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// jpackage org.allbinary.input.motion.gesture.observer
// jimport org.allbinary.game.canvas.ABToGBUtil
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// jimport org.allbinary.logic.communication.log.ForcedLogUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.util.event.AllBinaryEventObject
// jimport org.allbinary.math.RectangleCollisionUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDGameMotionGestureListener extends Object implements MotionGestureEventListener
// jfield GDGameMotionGestureListener logUtil commonStrings rectangleCollisionUtil gameLayerDraggedList
GDGameMotionGestureListener__sinit: i64 = 0;
GDGameMotionGestureListener__clinit :: proc() -> i64 {
    if GDGameMotionGestureListener__sinit != 0 { return 0; }
    GDGameMotionGestureListener__sinit = 1;
    Object__clinit();
    return 0;
}
GDGameMotionGestureListener__initFields :: proc(this: i64) -> i64 {
    GDGameMotionGestureListener__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameMotionGestureListener__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameMotionGestureListener__uset_rectangleCollisionUtil(this, RectangleCollisionUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameMotionGestureListener__uset_gameLayerDraggedList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGameMotionGestureListener__initFields(this);
        jm_putF_3(GDGameMotionGestureListener__uget_logUtil(this), jgetf_START(GDGameMotionGestureListener__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDGameMotionGestureListener__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__new_0 :: proc() -> i64 {
    GDGameMotionGestureListener__clinit();
    this := jnew(jcid_GDGameMotionGestureListener, jsize_GDGameMotionGestureListener);
    GDGameMotionGestureListener__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameMotionGestureListener__m_onEvent_1 :: proc(this: i64, p_eventObject: i64) -> i64 {
    l_eventObject: i64 = p_eventObject;
        ForcedLogUtil__s_log_2(jgetf_NOT_IMPLEMENTED(GDGameMotionGestureListener__uget_commonStrings(this)), this);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onUpMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        jm_onMotionGestureEvent_1(this, l_ev);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onDownMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        jm_onMotionGestureEvent_1(this, l_ev);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onLeftMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        jm_onMotionGestureEvent_1(this, l_ev);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onRightMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        jm_onMotionGestureEvent_1(this, l_ev);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onDiagonalDownRightMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        jm_onMotionGestureEvent_1(this, l_ev);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onDiagonalDownLeftMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        jm_onMotionGestureEvent_1(this, l_ev);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onDiagonalUpRightMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        jm_onMotionGestureEvent_1(this, l_ev);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onDiagonalUpLeftMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        jm_onMotionGestureEvent_1(this, l_ev);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onScrolledMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    return 0;
}
GDGameMotionGestureListener__m_onPressedMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        l_abToGBUtil: i64 = ABToGBUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_allBinaryGameLayerManager: i64 = jgetf_allBinaryGameLayerManager(l_abToGBUtil);
        l_point: i64 = jm_getCurrentPoint_0(l_ev);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_getSize_0(l_allBinaryGameLayerManager);
        if jexc != 0 { return 0; }
        l_draggableGameLayer: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N67384 := true;
            for {
                if !jfirst_N67384 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67384 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_draggableGameLayer = jm_getLayerAt_1(l_allBinaryGameLayerManager, l_index);
            if jexc != 0 { break; }
            if jt(jb(jm_size_0(GDGameMotionGestureListener__uget_gameLayerDraggedList(this)) == 0)) {
                if jt(jgetf_isDraggable(l_draggableGameLayer)) {
                    if jt(jm_isInside_6(GDGameMotionGestureListener__uget_rectangleCollisionUtil(this), jm_getXP_0(l_draggableGameLayer), jm_getYP_0(l_draggableGameLayer), jm_getX2_0(l_draggableGameLayer), jm_getY2_0(l_draggableGameLayer), jm_getX_0(l_point), jm_getY_0(l_point))) {
                        jsetf_isDropped(l_draggableGameLayer, 0);
                        jsetf_isDragged(l_draggableGameLayer, 1);
                        jm_add_1(GDGameMotionGestureListener__uget_gameLayerDraggedList(this), l_draggableGameLayer);
                        if jexc != 0 { break; }
                    }
                }
            }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_released_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        for {
            l_size: i64 = jm_size_0(GDGameMotionGestureListener__uget_gameLayerDraggedList(this));
            if jexc != 0 { break; }
            l_draggableGameLayer: i64 = 0;
            if true {
                l_index: i64 = 0;
                jfirst_N67953 := true;
                for {
                    if !jfirst_N67953 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N67953 = false;
                    if !jt(jb(l_index < l_size)) { break; }
                l_draggableGameLayer = jm_get_1(GDGameMotionGestureListener__uget_gameLayerDraggedList(this), l_index);
                if jexc != 0 { break; }
                jsetf_isDragged(l_draggableGameLayer, 0);
                jsetf_isDropped(l_draggableGameLayer, 1);
                }
            }
            if jexc != 0 { break; }
            jm_clear_0(GDGameMotionGestureListener__uget_gameLayerDraggedList(this));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            l_stringBuffer: i64 = StringMaker__new_0();
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jgetf_EXCEPTION_LABEL(GDGameMotionGestureListener__uget_commonStrings(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jm_toString_1(StringUtil__s_getInstance_0(), jm_getMotionGesture_0(l_ev)));
            if jexc != 0 { return 0; }
            jm_put_4(GDGameMotionGestureListener__uget_logUtil(this), jm_toString_0(l_stringBuffer), this, jr_str("release"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
        for {
            l_motionGestureInput: i64 = jm_getMotionGesture_0(l_ev);
            if jexc != 0 { break; }
            if jt(jb(l_motionGestureInput == jgetf_PRESSED(TouchMotionGestureFactory__s_getInstance_0()))) {
                jm_onPressedMotionGestureEvent_1(this, l_ev);
                if jexc != 0 { break; }
            } else if jt(jb(l_motionGestureInput == jgetf_RELEASED(TouchMotionGestureFactory__s_getInstance_0()))) {
                jm_released_1(this, l_ev);
                if jexc != 0 { break; }
            }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            l_stringBuffer: i64 = StringMaker__new_0();
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jgetf_EXCEPTION_LABEL(GDGameMotionGestureListener__uget_commonStrings(this)));
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, jm_toString_1(StringUtil__s_getInstance_0(), jm_getMotionGesture_0(l_ev)));
            if jexc != 0 { return 0; }
            jm_put_4(GDGameMotionGestureListener__uget_logUtil(this), jm_toString_0(l_stringBuffer), this, jr_str("onMotionGestureEvent"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

