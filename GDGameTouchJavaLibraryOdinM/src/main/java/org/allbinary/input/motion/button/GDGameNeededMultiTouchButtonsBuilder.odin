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
// jpackage org.allbinary.input.motion.button
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.util.BasicArrayListUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.NullAnimationFactory
// jimport org.allbinary.graphics.CellPositionFactory

// jclass GDGameNeededMultiTouchButtonsBuilder extends BaseTouchInput
// jfield GDGameNeededMultiTouchButtonsBuilder logUtil
// jref GDGameNeededMultiTouchButtonsBuilder logUtil
GDGameNeededMultiTouchButtonsBuilder__sinit: i64 = 0;
GDGameNeededMultiTouchButtonsBuilder__clinit :: proc() -> i64 {
    if GDGameNeededMultiTouchButtonsBuilder__sinit != 0 { return jr_classInitAgain(GDGameNeededMultiTouchButtonsBuilder__sinit, "org.allbinary.input.motion.button.GDGameNeededMultiTouchButtonsBuilder"); }
    GDGameNeededMultiTouchButtonsBuilder__sinit = 1;
    BaseTouchInput__clinit();
    if jexc != 0 { GDGameNeededMultiTouchButtonsBuilder__sinit = 2; }
    return 0;
}
GDGameNeededMultiTouchButtonsBuilder__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGameNeededMultiTouchButtonsBuilder__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameNeededMultiTouchButtonsBuilder__init_0 :: proc(this: i64) -> i64 {
    BaseTouchInput__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameNeededMultiTouchButtonsBuilder__initFields(this);
}
GDGameNeededMultiTouchButtonsBuilder__new_0 :: proc() -> i64 {
    if GDGameNeededMultiTouchButtonsBuilder__sinit != 1 { GDGameNeededMultiTouchButtonsBuilder__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameNeededMultiTouchButtonsBuilder, jsize_GDGameNeededMultiTouchButtonsBuilder);
    GDGameNeededMultiTouchButtonsBuilder__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameNeededMultiTouchButtonsBuilder__m_getList_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jtry_1: {
            jm_putF_3(GDGameNeededMultiTouchButtonsBuilder__uget_logUtil(this), jgetf_START(GDGameNeededMultiTouchButtonsBuilder__uget_commonStrings(this)), this, (jx(jgetf_CONSTRUCTOR(GDGameNeededMultiTouchButtonsBuilder__uget_commonStrings(this))) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_list: i64 = jr_own(BasicArrayListD__new_0()); defer jr_ldrop(&l_list);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_touchButtonLocationHelper: i64 = jr_own(TouchButtonLocationHelper__new_0()); defer jr_ldrop(&l_touchButtonLocationHelper);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_basicTouchButtonCellPositionFactory: i64 = jr_own(BasicTouchButtonCellPositionFactory__new_0()); defer jr_ldrop(&l_basicTouchButtonCellPositionFactory);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_animationInterface: i64 = jr_own(jm_getInstance_1((jx(NullAnimationFactory__s_getFactoryInstance_0()) or_break jtry_1), 0)); defer jr_ldrop(&l_animationInterface);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_hintAnimationInterface: i64 = jr_own(l_animationInterface); defer jr_ldrop(&l_hintAnimationInterface);
            jr_tpop(jfm);
            l_commonButtons: i64 = jr_own(CommonButtons__s_getInstance_0()); defer jr_ldrop(&l_commonButtons);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_basicTouchInputFactory: i64 = jr_own(BasicTouchInputFactory__s_getInstance_0()); defer jr_ldrop(&l_basicTouchInputFactory);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_UP: i64 = jr_own(TouchButton__new_7(jgetf_UP(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_SECOND_FROM_BOTTOM_LEFT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_UP);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_DOWN: i64 = jr_own(TouchButton__new_7(jgetf_DOWN(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_BOTTOM_LEFT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_DOWN);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_LEFT: i64 = jr_own(TouchButton__new_7(jgetf_LEFT(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_BOTTOM_SECOND_FROM_RIGHT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_LEFT);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_RIGHT: i64 = jr_own(TouchButton__new_7(jgetf_RIGHT(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_BOTTOM_RIGHT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_RIGHT);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_LEFT_STRAFE: i64 = jr_own(TouchButton__new_7(jgetf_SPECIAL_BUTTON_FOUR(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_LEFT_STRAFE);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_RIGHT_STRAFE: i64 = jr_own(TouchButton__new_7(jgetf_SPECIAL_BUTTON_THREE(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_SECOND_FROM_BOTTOM_RIGHT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_RIGHT_STRAFE);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_add_1(l_list, l_UP);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_add_1(l_list, l_DOWN);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_add_1(l_list, l_LEFT);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_add_1(l_list, l_RIGHT);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_add_1(l_list, l_LEFT_STRAFE);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_add_1(l_list, l_RIGHT_STRAFE);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            if jr_tv(jt(jb((jx(jgetf_THIRD_FROM_BOTTOM_RIGHT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1) != (jx(jgetf_NONE(CellPositionFactory__s_getInstance_0())) or_break jtry_1))), jfm) {
                l_WEAPON: i64 = jr_own(TouchButton__s_createButton_6((jx(jgetf_SPECIAL_BUTTON_TWO(l_basicTouchInputFactory)) or_break jtry_1), TouchButtonGenericActionResource__s_getInstance_0(), jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_THIRD_FROM_BOTTOM_RIGHT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_WEAPON);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
                jm_add_1(l_list, l_WEAPON);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_1; }
            }
            l_ZOOM_IN: i64 = jr_own(TouchButton__new_7(jgetf_SPECIAL_BUTTON_ONE(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_TOP_RIGHT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_ZOOM_IN);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_ZOOM_OUT: i64 = jr_own(TouchButton__new_7(jgetf_SPECIAL_BUTTON_FIVE(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_TOP_LEFT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_ZOOM_OUT);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_SPECIAL3: i64 = jr_own(TouchButton__s_createButton_6((jx(jgetf_SPECIAL_BUTTON_SIX(l_basicTouchInputFactory)) or_break jtry_1), TouchButtonGenericActionResource__s_getInstance_0(), jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_TOP_LEFT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_SPECIAL3);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_SPECIAL4: i64 = jr_own(TouchButton__s_createButton_6((jx(jgetf_SPECIAL_BUTTON_SEVEN_TESTING_ONLY(l_basicTouchInputFactory)) or_break jtry_1), TouchButtonGenericActionResource__s_getInstance_0(), jgetf_NORMAL_BUTTON(l_commonButtons), (jx(jgetf_TOP_SECOND_FROM_LEFT(l_basicTouchButtonCellPositionFactory)) or_break jtry_1), (jx(jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1), (jx(jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper)) or_break jtry_1))); defer jr_ldrop(&l_SPECIAL4);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_add_1(l_list, l_ZOOM_IN);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_add_1(l_list, l_ZOOM_OUT);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_add_1(l_list, l_SPECIAL3);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_add_1(l_list, l_SPECIAL4);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            { return jr_ret(l_list, jfm); }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameNeededMultiTouchButtonsBuilder__uget_logUtil(this), jgetf_EXCEPTION(GDGameNeededMultiTouchButtonsBuilder__uget_commonStrings(this)), this, (jx(jgetf_GET_LIST(GDGameNeededMultiTouchButtonsBuilder__uget_commonStrings(this))) or_break jbody), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_ret(jm_getImmutableInstance_0((jx(BasicArrayListUtil__s_getInstance_0()) or_break jbody)), jfm); }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}

