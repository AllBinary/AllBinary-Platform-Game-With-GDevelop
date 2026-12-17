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
// jpackage org.allbinary.animation.compound
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.logic.math.PrimitiveIntUtil

// jclass ScrollBarAnimation extends IndexedAnimation
// jfield ScrollBarAnimation animationInterfaceArray width height dy value hasFocus
ScrollBarAnimation__sinit: i64 = 0;
ScrollBarAnimation__clinit :: proc() -> i64 {
    if ScrollBarAnimation__sinit != 0 { return 0; }
    ScrollBarAnimation__sinit = 1;
    IndexedAnimation__clinit();
    return 0;
}
ScrollBarAnimation__initFields :: proc(this: i64) -> i64 {
    return 0;
}
ScrollBarAnimation__init_4 :: proc(this: i64, p_animationInterfaceArray: i64, p_width: i64, p_height: i64, p_animationBehavior: i64) -> i64 {
    l_animationInterfaceArray: i64 = p_animationInterfaceArray;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_animationBehavior: i64 = p_animationBehavior;
        IndexedAnimation__init_1(this, l_animationBehavior);
        if jexc != 0 { return 0; }
        ScrollBarAnimation__initFields(this);
        ScrollBarAnimation__uset_animationInterfaceArray(this, l_animationInterfaceArray);
        ScrollBarAnimation__uset_dy(this, jm_getDy_0(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), 3)));
        if jexc != 0 { return 0; }
        ScrollBarAnimation__uset_width(this, l_width);
        ScrollBarAnimation__uset_height(this, l_height);
    return 0;
}
ScrollBarAnimation__new_4 :: proc(p_animationInterfaceArray: i64, p_width: i64, p_height: i64, p_animationBehavior: i64) -> i64 {
    ScrollBarAnimation__clinit();
    this := jnew(jcid_ScrollBarAnimation, jsize_ScrollBarAnimation);
    ScrollBarAnimation__init_4(this, p_animationInterfaceArray, p_width, p_height, p_animationBehavior);
    if jexc != 0 { return 0; }
    return this;
}
ScrollBarAnimation__m_dxhack_0 :: proc(this: i64) -> i64 {
        if jt(J2MEUtil__s_isHTML_0()) {
            { return jidiv(ji(ScrollBarAnimation__uget_height(this) * 2), 3); }
        } else {
            { return ScrollBarAnimation__uget_height(this); }
        }
    return 0;
}
ScrollBarAnimation__m_setFrame_1 :: proc(this: i64, p_frameIndex: i64) -> i64 {
    l_frameIndex: i64 = p_frameIndex;
        if true {
            l_index: i64 = jr_alen(ScrollBarAnimation__uget_animationInterfaceArray(this));
            jfirst_N66285 := true;
            for {
                jfirst_N66285 = false;
                if !jt(jb(jr_predec(&l_index) >= 0)) { break; }
            jm_setFrame_1(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), l_index), l_frameIndex);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
ScrollBarAnimation__m_getFrame_0 :: proc(this: i64) -> i64 {
        { return jm_getFrame_0(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), 0)); }
    return 0;
}
ScrollBarAnimation__m_getSize_0 :: proc(this: i64) -> i64 {
        { return jm_getSize_0(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), 0)); }
    return 0;
}
ScrollBarAnimation__m_previousFrame_0 :: proc(this: i64) -> i64 {
        if true {
            l_index: i64 = jr_alen(ScrollBarAnimation__uget_animationInterfaceArray(this));
            jfirst_N66600 := true;
            for {
                jfirst_N66600 = false;
                if !jt(jb(jr_predec(&l_index) >= 0)) { break; }
            jm_previousFrame_0(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), l_index));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
ScrollBarAnimation__m_setSequence_1 :: proc(this: i64, p_sequence: i64) -> i64 {
    l_sequence: i64 = p_sequence;
    return 0;
}
ScrollBarAnimation__m_getSequence_0 :: proc(this: i64) -> i64 {
        { return PrimitiveIntUtil__s_getArrayInstance_0(); }
    return 0;
}
ScrollBarAnimation__m_nextFrame_0 :: proc(this: i64) -> i64 {
        if true {
            l_index: i64 = jr_alen(ScrollBarAnimation__uget_animationInterfaceArray(this));
            jfirst_N66867 := true;
            for {
                jfirst_N66867 = false;
                if !jt(jb(jr_predec(&l_index) >= 0)) { break; }
            jm_nextFrame_0(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), l_index));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
ScrollBarAnimation__m_paintXY_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_size: i64 = jr_alen(ScrollBarAnimation__uget_animationInterfaceArray(this));
        if true {
            l_index: i64 = 0;
            jfirst_N67065 := true;
            for {
                if !jfirst_N67065 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67065 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_paintXY_3(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), l_index), l_graphics, l_x, l_y);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
ScrollBarAnimation__m_paintThreedXYZ_4 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
        l_size: i64 = jr_alen(ScrollBarAnimation__uget_animationInterfaceArray(this));
        if true {
            l_index: i64 = 0;
            jfirst_N67346 := true;
            for {
                if !jfirst_N67346 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67346 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_paintThreedXYZ_4(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), l_index), l_graphics, l_x, l_y, l_z);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
ScrollBarAnimation__m_getAnimationInterfaceArray_0 :: proc(this: i64) -> i64 {
        { return ScrollBarAnimation__uget_animationInterfaceArray(this); }
    return 0;
}
ScrollBarAnimation__m_setAnimationInterfaceArray_1 :: proc(this: i64, p_animationInterfaceArray: i64) -> i64 {
    l_animationInterfaceArray: i64 = p_animationInterfaceArray;
        ScrollBarAnimation__uset_animationInterfaceArray(this, l_animationInterfaceArray);
    return 0;
}
ScrollBarAnimation__m_setValue_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        if jt(jb(jt(jb(l_value >= 0)) && jt(jb(l_value < 101)))) {
            ScrollBarAnimation__uset_value(this, l_value);
            l_newDy: i64 = ji(ScrollBarAnimation__uget_dy(this) + (jidiv(ji(l_value * ScrollBarAnimation__uget_height(this)), 100)));
            jm_setDy_1(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), 3), l_newDy);
            if jexc != 0 { return 0; }
        }
    return 0;
}
ScrollBarAnimation__m_setValue2_1 :: proc(this: i64, p_thumbY: i64) -> i64 {
    l_thumbY: i64 = p_thumbY;
        l_usedThumbX: i64 = l_thumbY;
        l_maxY: i64 = ScrollBarAnimation__uget_height(this);
        if jt(jb(jt(jb(l_thumbY >= ScrollBarAnimation__uget_dy(this))) && jt(jb(l_thumbY < ji(ScrollBarAnimation__uget_dy(this) + ScrollBarAnimation__uget_height(this)))))) {
        } else if jt(jb(l_thumbY < 0)) {
            l_usedThumbX = 0;
        } else if jt(jb(l_thumbY > l_maxY)) {
            l_usedThumbX = l_maxY;
        }
        l_value: i64 = (jidiv(ji(100 * l_usedThumbX), ScrollBarAnimation__uget_height(this)));
        if jt(jb(l_value > 100)) {
            l_value = 100;
        }
        jm_setValue_1(this, l_value);
        if jexc != 0 { return 0; }
    return 0;
}
ScrollBarAnimation__m_getThumbDy_0 :: proc(this: i64) -> i64 {
        { return jm_getDy_0(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), 3)); }
    return 0;
}
ScrollBarAnimation__m_getThumbHeight_0 :: proc(this: i64) -> i64 {
        { return jm_getHeight_0(jr_aget(ScrollBarAnimation__uget_animationInterfaceArray(this), 3)); }
    return 0;
}
ScrollBarAnimation__m_getValue_0 :: proc(this: i64) -> i64 {
        { return ScrollBarAnimation__uget_value(this); }
    return 0;
}
ScrollBarAnimation__m_setFocus_1 :: proc(this: i64, p_hasFocus: i64) -> i64 {
    l_hasFocus: i64 = p_hasFocus;
        ScrollBarAnimation__uset_hasFocus(this, l_hasFocus);
    return 0;
}

