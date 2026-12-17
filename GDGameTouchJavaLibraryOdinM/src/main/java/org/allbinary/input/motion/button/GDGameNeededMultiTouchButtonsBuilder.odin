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
GDGameNeededMultiTouchButtonsBuilder__sinit: i64 = 0;
GDGameNeededMultiTouchButtonsBuilder__clinit :: proc() -> i64 {
    if GDGameNeededMultiTouchButtonsBuilder__sinit != 0 { return 0; }
    GDGameNeededMultiTouchButtonsBuilder__sinit = 1;
    BaseTouchInput__clinit();
    return 0;
}
GDGameNeededMultiTouchButtonsBuilder__initFields :: proc(this: i64) -> i64 {
    GDGameNeededMultiTouchButtonsBuilder__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGameNeededMultiTouchButtonsBuilder__init_0 :: proc(this: i64) -> i64 {
    BaseTouchInput__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameNeededMultiTouchButtonsBuilder__initFields(this);
}
GDGameNeededMultiTouchButtonsBuilder__new_0 :: proc() -> i64 {
    GDGameNeededMultiTouchButtonsBuilder__clinit();
    this := jnew(jcid_GDGameNeededMultiTouchButtonsBuilder, jsize_GDGameNeededMultiTouchButtonsBuilder);
    GDGameNeededMultiTouchButtonsBuilder__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameNeededMultiTouchButtonsBuilder__m_getList_0 :: proc(this: i64) -> i64 {
        for {
            jm_putF_3(GDGameNeededMultiTouchButtonsBuilder__uget_logUtil(this), jgetf_START(GDGameNeededMultiTouchButtonsBuilder__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDGameNeededMultiTouchButtonsBuilder__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_list: i64 = BasicArrayListD__new_0();
            if jexc != 0 { break; }
            l_touchButtonLocationHelper: i64 = TouchButtonLocationHelper__new_0();
            if jexc != 0 { break; }
            l_basicTouchButtonCellPositionFactory: i64 = BasicTouchButtonCellPositionFactory__new_0();
            if jexc != 0 { break; }
            l_animationInterface: i64 = jm_getInstance_1(NullAnimationFactory__s_getFactoryInstance_0(), 0);
            if jexc != 0 { break; }
            l_hintAnimationInterface: i64 = l_animationInterface;
            l_commonButtons: i64 = CommonButtons__s_getInstance_0();
            if jexc != 0 { break; }
            l_basicTouchInputFactory: i64 = BasicTouchInputFactory__s_getInstance_0();
            if jexc != 0 { break; }
            l_UP: i64 = TouchButton__new_7(jgetf_UP(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_SECOND_FROM_BOTTOM_LEFT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
            if jexc != 0 { break; }
            l_DOWN: i64 = TouchButton__new_7(jgetf_DOWN(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_BOTTOM_LEFT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
            if jexc != 0 { break; }
            l_LEFT: i64 = TouchButton__new_7(jgetf_LEFT(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_BOTTOM_SECOND_FROM_RIGHT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
            if jexc != 0 { break; }
            l_RIGHT: i64 = TouchButton__new_7(jgetf_RIGHT(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_BOTTOM_RIGHT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
            if jexc != 0 { break; }
            l_LEFT_STRAFE: i64 = TouchButton__new_7(jgetf_SPECIAL_BUTTON_FOUR(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
            if jexc != 0 { break; }
            l_RIGHT_STRAFE: i64 = TouchButton__new_7(jgetf_SPECIAL_BUTTON_THREE(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_SECOND_FROM_BOTTOM_RIGHT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
            if jexc != 0 { break; }
            jm_add_1(l_list, l_UP);
            if jexc != 0 { break; }
            jm_add_1(l_list, l_DOWN);
            if jexc != 0 { break; }
            jm_add_1(l_list, l_LEFT);
            if jexc != 0 { break; }
            jm_add_1(l_list, l_RIGHT);
            if jexc != 0 { break; }
            jm_add_1(l_list, l_LEFT_STRAFE);
            if jexc != 0 { break; }
            jm_add_1(l_list, l_RIGHT_STRAFE);
            if jexc != 0 { break; }
            if jt(jb(jgetf_THIRD_FROM_BOTTOM_RIGHT(l_basicTouchButtonCellPositionFactory) != jgetf_NONE(CellPositionFactory__s_getInstance_0()))) {
                l_WEAPON: i64 = TouchButton__s_createButton_6(jgetf_SPECIAL_BUTTON_TWO(l_basicTouchInputFactory), TouchButtonGenericActionResource__s_getInstance_0(), jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_THIRD_FROM_BOTTOM_RIGHT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
                if jexc != 0 { break; }
                jm_add_1(l_list, l_WEAPON);
                if jexc != 0 { break; }
            }
            l_ZOOM_IN: i64 = TouchButton__new_7(jgetf_SPECIAL_BUTTON_ONE(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_TOP_RIGHT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
            if jexc != 0 { break; }
            l_ZOOM_OUT: i64 = TouchButton__new_7(jgetf_SPECIAL_BUTTON_FIVE(l_basicTouchInputFactory), l_animationInterface, l_hintAnimationInterface, jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_TOP_LEFT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
            if jexc != 0 { break; }
            l_SPECIAL3: i64 = TouchButton__s_createButton_6(jgetf_SPECIAL_BUTTON_SIX(l_basicTouchInputFactory), TouchButtonGenericActionResource__s_getInstance_0(), jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_TOP_LEFT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
            if jexc != 0 { break; }
            l_SPECIAL4: i64 = TouchButton__s_createButton_6(jgetf_SPECIAL_BUTTON_SEVEN_TESTING_ONLY(l_basicTouchInputFactory), TouchButtonGenericActionResource__s_getInstance_0(), jgetf_NORMAL_BUTTON(l_commonButtons), jgetf_TOP_SECOND_FROM_LEFT(l_basicTouchButtonCellPositionFactory), jm_getColumnsRemainderHalf_0(l_touchButtonLocationHelper), jm_getRowsRemainderHalf_0(l_touchButtonLocationHelper));
            if jexc != 0 { break; }
            jm_add_1(l_list, l_ZOOM_IN);
            if jexc != 0 { break; }
            jm_add_1(l_list, l_ZOOM_OUT);
            if jexc != 0 { break; }
            jm_add_1(l_list, l_SPECIAL3);
            if jexc != 0 { break; }
            jm_add_1(l_list, l_SPECIAL4);
            if jexc != 0 { break; }
            { return l_list; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameNeededMultiTouchButtonsBuilder__uget_logUtil(this), jgetf_EXCEPTION(GDGameNeededMultiTouchButtonsBuilder__uget_commonStrings(this)), this, jgetf_GET_LIST(GDGameNeededMultiTouchButtonsBuilder__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
            { return jm_getImmutableInstance_0(BasicArrayListUtil__s_getInstance_0()); }
        }
        if jexc != 0 { return 0; }
    return 0;
}

