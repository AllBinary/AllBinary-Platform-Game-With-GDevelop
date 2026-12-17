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
// jpackage org.allbinary.game.layout
// jimport org.allbinary.game.input.event.GameKeyEvent
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.thread.NullRunnable

// jclass GDNode extends Object
// jfield GDNode logUtil commonStrings nodeStatsFactory currentRunnable name
GDNode__sinit: i64 = 0;
GDNode__clinit :: proc() -> i64 {
    if GDNode__sinit != 0 { return 0; }
    GDNode__sinit = 1;
    Object__clinit();
    return 0;
}
GDNode__initFields :: proc(this: i64) -> i64 {
    GDNode__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDNode__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDNode__uset_nodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDNode__uset_currentRunnable(this, NullRunnable__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDNode__init_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDNode__initFields(this);
        GDNode__uset_name(this, l_name);
        jm_init_0(this);
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__new_1 :: proc(p_name: i64) -> i64 {
    GDNode__clinit();
    this := jnew(jcid_GDNode, jsize_GDNode);
    GDNode__init_1(this, p_name);
    if jexc != 0 { return 0; }
    return this;
}
GDNode__m_init_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDNode__m_reset_0 :: proc(this: i64) -> i64 {
        GDNode__uset_currentRunnable(this, NullRunnable__s_getInstance_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_process_0 :: proc(this: i64) -> i64 {
        { return 1; }
    return 0;
}
GDNode__m_processExtensionParams_4 :: proc(this: i64, p_objecArray: i64, p_intArray: i64, p_longArray: i64, p_floatArray: i64) -> i64 {
    l_objecArray: i64 = p_objecArray;
    l_intArray: i64 = p_intArray;
    l_longArray: i64 = p_longArray;
    l_floatArray: i64 = p_floatArray;
        { return 1; }
    return 0;
}
GDNode__m_processStats_0 :: proc(this: i64) -> i64 {
        jm_push_2(GDNode__uget_nodeStatsFactory(this), 2, GDNode__uget_name(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processStatsE_0 :: proc(this: i64) -> i64 {
        jm_push_2(GDNode__uget_nodeStatsFactory(this), 3, GDNode__uget_name(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processReleased_0 :: proc(this: i64) -> i64 {
        jm_processReleasedStats_0(this);
        if jexc != 0 { return 0; }
        { return 1; }
    return 0;
}
GDNode__m_processReleasedStats_0 :: proc(this: i64) -> i64 {
        jm_push_2(GDNode__uget_nodeStatsFactory(this), 4, GDNode__uget_name(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processGameKey_1 :: proc(this: i64, p_gameKeyEvent: i64) -> i64 {
    l_gameKeyEvent: i64 = p_gameKeyEvent;
        { return 0; }
    return 0;
}
GDNode__m_processReleased_1 :: proc(this: i64, p_gameKeyEvent: i64) -> i64 {
    l_gameKeyEvent: i64 = p_gameKeyEvent;
        { return 0; }
    return 0;
}
GDNode__m_processKeyAsInteger_1 :: proc(this: i64, p_keyAsInteger: i64) -> i64 {
    l_keyAsInteger: i64 = p_keyAsInteger;
        { return 0; }
    return 0;
}
GDNode__m_processReleased_b_1 :: proc(this: i64, p_keyAsInteger: i64) -> i64 {
    l_keyAsInteger: i64 = p_keyAsInteger;
        { return 0; }
    return 0;
}
GDNode__m_processMotion_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
        { return 0; }
    return 0;
}
GDNode__m_processScrolling_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
        { return 0; }
    return 0;
}
GDNode__m_processMotionStats_1 :: proc(this: i64, p_motionGestureEvent: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
        jm_push_2(GDNode__uget_nodeStatsFactory(this), 5, GDNode__uget_name(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processIndex_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
        { return 0; }
    return 0;
}
GDNode__m_processIndexStats_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
        jm_push_2(GDNode__uget_nodeStatsFactory(this), 6, GDNode__uget_name(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processEnd_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDNode__m_processIndexEnd_2 :: proc(this: i64, p_index: i64, p_createIndex: i64) -> i64 {
    l_index: i64 = p_index;
    l_createIndex: i64 = p_createIndex;
    return 0;
}
GDNode__m_processEndStats_0 :: proc(this: i64) -> i64 {
        jm_push_2(GDNode__uget_nodeStatsFactory(this), 7, GDNode__uget_name(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processCreate_0 :: proc(this: i64) -> i64 {
        if jt(1) {
            jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
        }
        { return 1; }
    return 0;
}
GDNode__m_processCreateWithGDObject_1 :: proc(this: i64, p_gdObject: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
        if jt(1) {
            jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
        }
        { return 1; }
    return 0;
}
GDNode__m_processCreateByName_3 :: proc(this: i64, p_gdObject: i64, p_createString: i64, p_createIndex: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_createString: i64 = p_createString;
    l_createIndex: i64 = p_createIndex;
        if jt(1) {
            jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
        }
        { return 1; }
    return 0;
}
GDNode__m_processCreateGD_1 :: proc(this: i64, p_gameLayerArray: i64) -> i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
        if jt(1) {
            jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
        }
        { return 1; }
    return 0;
}
GDNode__m_processCreateStats_1 :: proc(this: i64, p_gdObject: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
        jm_push_2(GDNode__uget_nodeStatsFactory(this), 10, GDNode__uget_name(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processReleasedStats_1 :: proc(this: i64, p_gdObject: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
        jm_push_2(GDNode__uget_nodeStatsFactory(this), 11, GDNode__uget_name(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processGD_1 :: proc(this: i64, p_gameLayerArray: i64) -> i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
        jm_processGDStats_1(this, l_gameLayerArray);
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GDNode__m_processGDStats_1 :: proc(this: i64, p_gameLayerArray: i64) -> i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
        jm_push_2(GDNode__uget_nodeStatsFactory(this), 14, GDNode__uget_name(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processGDGameLayer_3 :: proc(this: i64, p_gameLayer: i64, p_x: i64, p_y: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processGDObject_3 :: proc(this: i64, p_gdObject: i64, p_x: i64, p_y: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processSub_0 :: proc(this: i64) -> i64 {
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processMotionSub_2 :: proc(this: i64, p_motionGestureEvent: i64, p_lastMotionGestureInput: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    l_lastMotionGestureInput: i64 = p_lastMotionGestureInput;
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processArraySub_1 :: proc(this: i64, p_gameLayerArray: i64) -> i64 {
    l_gameLayerArray: i64 = p_gameLayerArray;
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_processC_0 :: proc(this: i64) -> i64 {
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDNode__m_getReturnValue_0 :: proc(this: i64) -> i64 {
        { return jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()); }
    return 0;
}
GDNode__m_getName_0 :: proc(this: i64) -> i64 {
        { return GDNode__uget_name(this); }
    return 0;
}

