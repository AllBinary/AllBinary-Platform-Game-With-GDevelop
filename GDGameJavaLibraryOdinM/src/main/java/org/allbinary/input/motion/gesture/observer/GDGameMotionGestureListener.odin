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
// jref GDGameMotionGestureListener logUtil commonStrings rectangleCollisionUtil gameLayerDraggedList
GDGameMotionGestureListener__sinit: i64 = 0;
GDGameMotionGestureListener__clinit :: proc() -> i64 {
    if GDGameMotionGestureListener__sinit != 0 { return jr_classInitAgain(GDGameMotionGestureListener__sinit, "org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener"); }
    GDGameMotionGestureListener__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGameMotionGestureListener__sinit = 2; }
    return 0;
}
GDGameMotionGestureListener__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGameMotionGestureListener__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameMotionGestureListener__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameMotionGestureListener__uset_rectangleCollisionUtil(this, RectangleCollisionUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDGameMotionGestureListener__uset_gameLayerDraggedList(this, BasicArrayListD__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGameMotionGestureListener__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        jm_putF_3(GDGameMotionGestureListener__uget_logUtil(this), jgetf_START(GDGameMotionGestureListener__uget_commonStrings(this)), this, (jx(jgetf_CONSTRUCTOR(GDGameMotionGestureListener__uget_commonStrings(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameMotionGestureListener__new_0 :: proc() -> i64 {
    if GDGameMotionGestureListener__sinit != 1 { GDGameMotionGestureListener__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameMotionGestureListener, jsize_GDGameMotionGestureListener);
    GDGameMotionGestureListener__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameMotionGestureListener__m_onEvent_1 :: proc(this: i64, p_eventObject: i64) -> i64 {
    l_eventObject: i64 = p_eventObject;
    jfm := jr_enter();
    jbody: {
        ForcedLogUtil__s_log_2((jx(jgetf_NOT_IMPLEMENTED(GDGameMotionGestureListener__uget_commonStrings(this))) or_break jbody), this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameMotionGestureListener__m_onUpMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
        jm_onMotionGestureEvent_1(this, l_ev);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onDownMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
        jm_onMotionGestureEvent_1(this, l_ev);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onLeftMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
        jm_onMotionGestureEvent_1(this, l_ev);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onRightMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
        jm_onMotionGestureEvent_1(this, l_ev);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onDiagonalDownRightMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
        jm_onMotionGestureEvent_1(this, l_ev);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onDiagonalDownLeftMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
        jm_onMotionGestureEvent_1(this, l_ev);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onDiagonalUpRightMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
        jm_onMotionGestureEvent_1(this, l_ev);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onDiagonalUpLeftMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
        jm_onMotionGestureEvent_1(this, l_ev);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameMotionGestureListener__m_onScrolledMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    return 0;
}
GDGameMotionGestureListener__m_onPressedMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
    jbody: {
        l_abToGBUtil: i64 = jr_own(ABToGBUtil__s_getInstance_0()); defer jr_ldrop(&l_abToGBUtil);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_allBinaryGameLayerManager: i64 = jr_own(jgetf_allBinaryGameLayerManager(l_abToGBUtil)); defer jr_ldrop(&l_allBinaryGameLayerManager);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_point: i64 = jr_own(jm_getCurrentPoint_0(l_ev)); defer jr_ldrop(&l_point);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_getSize_0(l_allBinaryGameLayerManager);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_draggableGameLayer: i64 = 0; defer jr_ldrop(&l_draggableGameLayer);
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            if jr_tv(jt(jnot((jb(jisa(jclass((jx(jm_getLayerAt_1(l_allBinaryGameLayerManager, l_index)) or_break jbody)), jcid_CollidableDestroyableDamageableLayer))))), jfm) {
                { continue; }
            }
            jr_lset(&l_draggableGameLayer, jm_getLayerAt_1(l_allBinaryGameLayerManager, l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jx(jm_size_0(GDGameMotionGestureListener__uget_gameLayerDraggedList(this))) or_break jbody) == 0)), jfm) {
                if jr_tv(jt((jx(jgetf_isDraggable(l_draggableGameLayer)) or_break jbody)), jfm) {
                    if jr_tv(jt((jx(jm_isInside_6(GDGameMotionGestureListener__uget_rectangleCollisionUtil(this), (jx(jm_getXP_0(l_draggableGameLayer)) or_break jbody), (jx(jm_getYP_0(l_draggableGameLayer)) or_break jbody), (jx(jm_getX2_0(l_draggableGameLayer)) or_break jbody), (jx(jm_getY2_0(l_draggableGameLayer)) or_break jbody), (jx(jm_getX_0(l_point)) or_break jbody), (jx(jm_getY_0(l_point)) or_break jbody))) or_break jbody)), jfm) {
                        jsetf_isDropped(l_draggableGameLayer, 0);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_isDragged(l_draggableGameLayer, 1);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_add_1(GDGameMotionGestureListener__uget_gameLayerDraggedList(this), l_draggableGameLayer);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
            }
            }
        }
    }
    return 0;
}
GDGameMotionGestureListener__m_released_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
    jbody: {
        jtry_2: {
            l_size: i64 = jm_size_0(GDGameMotionGestureListener__uget_gameLayerDraggedList(this));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
            l_draggableGameLayer: i64 = 0; defer jr_ldrop(&l_draggableGameLayer);
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_4 := true;
                for {
                    if !jfirst_4 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_4 = false;
                    if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
                jr_lset(&l_draggableGameLayer, jm_get_1(GDGameMotionGestureListener__uget_gameLayerDraggedList(this), l_index));
                jr_tpop(jfm);
                if jexc != 0 { break jtry_2; }
                jsetf_isDragged(l_draggableGameLayer, 0);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_2; }
                jsetf_isDropped(l_draggableGameLayer, 1);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_2; }
                }
            }
            jm_clear_0(GDGameMotionGestureListener__uget_gameLayerDraggedList(this));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            l_stringBuffer: i64 = jr_own(StringMaker__new_0()); defer jr_ldrop(&l_stringBuffer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, (jx(jgetf_EXCEPTION_LABEL(GDGameMotionGestureListener__uget_commonStrings(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, (jx(jm_toString_1((jx(StringUtil__s_getInstance_0()) or_break jbody), (jx(jm_getMotionGesture_0(l_ev)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_4(GDGameMotionGestureListener__uget_logUtil(this), (jx(jm_toString_0(l_stringBuffer)) or_break jbody), this, jr_str("release"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameMotionGestureListener__m_onMotionGestureEvent_1 :: proc(this: i64, p_ev: i64) -> i64 {
    l_ev: i64 = p_ev;
    jfm := jr_enter();
    jbody: {
        jtry_5: {
            l_motionGestureInput: i64 = jr_own(jm_getMotionGesture_0(l_ev)); defer jr_ldrop(&l_motionGestureInput);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
            if jr_tv(jt(jb(l_motionGestureInput == (jx(jgetf_PRESSED(TouchMotionGestureFactory__s_getInstance_0())) or_break jtry_5))), jfm) {
                jm_onPressedMotionGestureEvent_1(this, l_ev);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_5; }
            } else if jr_tv(jt(jb(l_motionGestureInput == (jx(jgetf_RELEASED(TouchMotionGestureFactory__s_getInstance_0())) or_break jtry_5))), jfm) {
                jm_released_1(this, l_ev);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_5; }
            }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            l_stringBuffer: i64 = jr_own(StringMaker__new_0()); defer jr_ldrop(&l_stringBuffer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, (jx(jgetf_EXCEPTION_LABEL(GDGameMotionGestureListener__uget_commonStrings(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_append_1(l_stringBuffer, (jx(jm_toString_1((jx(StringUtil__s_getInstance_0()) or_break jbody), (jx(jm_getMotionGesture_0(l_ev)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_4(GDGameMotionGestureListener__uget_logUtil(this), (jx(jm_toString_0(l_stringBuffer)) or_break jbody), this, jr_str("onMotionGestureEvent"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}

