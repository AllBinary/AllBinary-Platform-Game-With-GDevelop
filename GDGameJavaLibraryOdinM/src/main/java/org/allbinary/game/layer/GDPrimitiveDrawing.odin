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
// jpackage org.allbinary.game.layer
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.vector.ARectangleFilledAnimation
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.util.CircularIndexUtil

// jclass GDPrimitiveDrawing extends Animation
// jfield GDPrimitiveDrawing logUtil animationListArray circularIndexUtil colorAnimationInUseList colorAnimationCacheList aRetangleFilledAnimationInUseList aRetangleFilledAnimationCacheList animationList
GDPrimitiveDrawing__sinit: i64 = 0;
GDPrimitiveDrawing__clinit :: proc() -> i64 {
    if GDPrimitiveDrawing__sinit != 0 { return 0; }
    GDPrimitiveDrawing__sinit = 1;
    Animation__clinit();
    return 0;
}
GDPrimitiveDrawing__initFields :: proc(this: i64) -> i64 {
    GDPrimitiveDrawing__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_animationListArray(this, jr_arrayOf([]i64{BasicArrayListD__new_0(), BasicArrayListD__new_0(), BasicArrayListD__new_0(), BasicArrayListD__new_0(), BasicArrayListD__new_0(), BasicArrayListD__new_0(), BasicArrayListD__new_0(), BasicArrayListD__new_0(), BasicArrayListD__new_0()}));
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_circularIndexUtil(this, CircularIndexUtil__s_createInstance_1(jr_alen(GDPrimitiveDrawing__uget_animationListArray(this))));
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_colorAnimationInUseList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_colorAnimationCacheList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_aRetangleFilledAnimationInUseList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_aRetangleFilledAnimationCacheList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDPrimitiveDrawing__uset_animationList(this, jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), ji(jr_alen(GDPrimitiveDrawing__uget_animationListArray(this)) - 1)));
    if jexc != 0 { return 0; }
    return 0;
}
GDPrimitiveDrawing__init_0 :: proc(this: i64) -> i64 {
    Animation__init_0(this);
    if jexc != 0 { return 0; }
    return GDPrimitiveDrawing__initFields(this);
}
GDPrimitiveDrawing__new_0 :: proc() -> i64 {
    GDPrimitiveDrawing__clinit();
    this := jnew(jcid_GDPrimitiveDrawing, jsize_GDPrimitiveDrawing);
    GDPrimitiveDrawing__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPrimitiveDrawing__m_nextFrame_0 :: proc(this: i64) -> i64 {
        GDPrimitiveDrawing__uset_animationList(this, jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this))));
        if jexc != 0 { return 0; }
        jm_next_0(GDPrimitiveDrawing__uget_circularIndexUtil(this));
        if jexc != 0 { return 0; }
        jm_clear_0(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this))));
        if jexc != 0 { return 0; }
        jm_addAllList_1(GDPrimitiveDrawing__uget_colorAnimationCacheList(this), GDPrimitiveDrawing__uget_colorAnimationInUseList(this));
        if jexc != 0 { return 0; }
        jm_clear_0(GDPrimitiveDrawing__uget_colorAnimationInUseList(this));
        if jexc != 0 { return 0; }
        jm_addAllList_1(GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList(this), GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList(this));
        if jexc != 0 { return 0; }
        jm_clear_0(GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDPrimitiveDrawing__m_addFillColor_1 :: proc(this: i64, p_basicColor: i64) -> i64 {
    l_basicColor: i64 = p_basicColor;
        if jt(jb(jm_size_0(GDPrimitiveDrawing__uget_colorAnimationCacheList(this)) == 0)) {
            l_colorAnimation: i64 = Animation__new_0();
            if jexc != 0 { return 0; }
            jm_setBasicColorP_1(l_colorAnimation, l_basicColor);
            if jexc != 0 { return 0; }
            jm_add_1(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this))), l_colorAnimation);
            if jexc != 0 { return 0; }
            jm_add_1(GDPrimitiveDrawing__uget_colorAnimationInUseList(this), l_colorAnimation);
            if jexc != 0 { return 0; }
        } else {
            l_colorAnimation: i64 = jm_removeAt_1(GDPrimitiveDrawing__uget_colorAnimationCacheList(this), ji(jm_size_0(GDPrimitiveDrawing__uget_colorAnimationCacheList(this)) - 1));
            if jexc != 0 { return 0; }
            jm_setBasicColorP_1(l_colorAnimation, l_basicColor);
            if jexc != 0 { return 0; }
            jm_add_1(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this))), l_colorAnimation);
            if jexc != 0 { return 0; }
            jm_add_1(GDPrimitiveDrawing__uget_colorAnimationInUseList(this), l_colorAnimation);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDPrimitiveDrawing__m_addFillRectangle_4 :: proc(this: i64, p_x: i64, p_y: i64, p_x2: i64, p_y2: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
        if jt(jb(jm_size_0(GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList(this)) == 0)) {
            l_rectangleFilledAnimation: i64 = ARectangleFilledAnimation__new_0();
            if jexc != 0 { return 0; }
            jsetf_x(l_rectangleFilledAnimation, l_x);
            jsetf_y(l_rectangleFilledAnimation, l_y);
            jm_setWidth_1(l_rectangleFilledAnimation, ji(l_x2 - l_x));
            if jexc != 0 { return 0; }
            jm_setHeight_1(l_rectangleFilledAnimation, ji(l_y2 - l_y));
            if jexc != 0 { return 0; }
            jm_add_1(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this))), l_rectangleFilledAnimation);
            if jexc != 0 { return 0; }
            jm_add_1(GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList(this), l_rectangleFilledAnimation);
            if jexc != 0 { return 0; }
        } else {
            l_rectangleFilledAnimation: i64 = jm_removeAt_1(GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList(this), ji(jm_size_0(GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList(this)) - 1));
            if jexc != 0 { return 0; }
            jsetf_x(l_rectangleFilledAnimation, l_x);
            jsetf_y(l_rectangleFilledAnimation, l_y);
            jm_setWidth_1(l_rectangleFilledAnimation, ji(l_x2 - l_x));
            if jexc != 0 { return 0; }
            jm_setHeight_1(l_rectangleFilledAnimation, ji(l_y2 - l_y));
            if jexc != 0 { return 0; }
            jm_add_1(jr_aget(GDPrimitiveDrawing__uget_animationListArray(this), jm_getIndex_0(GDPrimitiveDrawing__uget_circularIndexUtil(this))), l_rectangleFilledAnimation);
            if jexc != 0 { return 0; }
            jm_add_1(GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList(this), l_rectangleFilledAnimation);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDPrimitiveDrawing__m_paintXY_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_animationList: i64 = GDPrimitiveDrawing__uget_animationList(this);
        l_size: i64 = jm_size_0(l_animationList);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N68033 := true;
            for {
                if !jfirst_N68033 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68033 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_paintXY_3((jm_get_1(l_animationList, l_index)), l_graphics, l_x, l_y);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDPrimitiveDrawing__m_paintThreedXYZ_4 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
        l_animationList: i64 = GDPrimitiveDrawing__uget_animationList(this);
        l_size: i64 = jm_size_0(l_animationList);
        if jexc != 0 { return 0; }
        l_animation: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N68418 := true;
            for {
                if !jfirst_N68418 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68418 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_animation = jm_get_1(l_animationList, l_index);
            if jexc != 0 { break; }
            jm_paintThreedXYZ_4(l_animation, l_graphics, l_x, l_y, l_z);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}

