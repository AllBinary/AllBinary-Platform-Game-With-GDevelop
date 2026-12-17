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
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.animation.text.CustomTextAnimation
// jimport org.allbinary.game.layer.SWTUtil
// jimport org.allbinary.logic.math.PrimitiveIntUtil

// jclass SliderAnimation extends IndexedAnimation
// jfield SliderAnimation animationInterfaceArray width height dx value hasFocus
SliderAnimation__sinit: i64 = 0;
SliderAnimation__clinit :: proc() -> i64 {
    if SliderAnimation__sinit != 0 { return 0; }
    SliderAnimation__sinit = 1;
    IndexedAnimation__clinit();
    return 0;
}
SliderAnimation__initFields :: proc(this: i64) -> i64 {
    return 0;
}
SliderAnimation__init_4 :: proc(this: i64, p_animationInterfaceArray: i64, p_width: i64, p_height: i64, p_animationBehavior: i64) -> i64 {
    l_animationInterfaceArray: i64 = p_animationInterfaceArray;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_animationBehavior: i64 = p_animationBehavior;
        IndexedAnimation__init_1(this, l_animationBehavior);
        if jexc != 0 { return 0; }
        SliderAnimation__initFields(this);
        SliderAnimation__uset_animationInterfaceArray(this, l_animationInterfaceArray);
        SliderAnimation__uset_dx(this, jm_getDx_0(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 3)));
        if jexc != 0 { return 0; }
        SliderAnimation__uset_width(this, l_width);
        SliderAnimation__uset_height(this, l_height);
        l_animation: i64 = jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 4);
        if jexc != 0 { return 0; }
        if jt(SWTUtil__sget_isSWT()) {
            l_h: i64 = jm_dxhack_0(this);
            if jexc != 0 { return 0; }
            jm_setDy_1(l_animation, ji(jidiv(ji(0 - l_h), 3) * 2));
            if jexc != 0 { return 0; }
        } else {
            l_h: i64 = jm_dxhack_0(this);
            if jexc != 0 { return 0; }
            jm_setDy_1(l_animation, ji(ji(0 - l_h) + (jidiv(l_h, 10))));
            if jexc != 0 { return 0; }
        }
    return 0;
}
SliderAnimation__new_4 :: proc(p_animationInterfaceArray: i64, p_width: i64, p_height: i64, p_animationBehavior: i64) -> i64 {
    SliderAnimation__clinit();
    this := jnew(jcid_SliderAnimation, jsize_SliderAnimation);
    SliderAnimation__init_4(this, p_animationInterfaceArray, p_width, p_height, p_animationBehavior);
    if jexc != 0 { return 0; }
    return this;
}
SliderAnimation__m_dxhack_0 :: proc(this: i64) -> i64 {
        if jt(J2MEUtil__s_isHTML_0()) {
            { return jidiv(ji(SliderAnimation__uget_height(this) * 2), 3); }
        } else {
            { return SliderAnimation__uget_height(this); }
        }
    return 0;
}
SliderAnimation__m_setFrame_1 :: proc(this: i64, p_frameIndex: i64) -> i64 {
    l_frameIndex: i64 = p_frameIndex;
        if true {
            l_index: i64 = jr_alen(SliderAnimation__uget_animationInterfaceArray(this));
            jfirst_N66659 := true;
            for {
                jfirst_N66659 = false;
                if !jt(jb(jr_predec(&l_index) >= 0)) { break; }
            jm_setFrame_1(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), l_index), l_frameIndex);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
SliderAnimation__m_getFrame_0 :: proc(this: i64) -> i64 {
        { return jm_getFrame_0(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 0)); }
    return 0;
}
SliderAnimation__m_getSize_0 :: proc(this: i64) -> i64 {
        { return jm_getSize_0(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 0)); }
    return 0;
}
SliderAnimation__m_previousFrame_0 :: proc(this: i64) -> i64 {
        if true {
            l_index: i64 = jr_alen(SliderAnimation__uget_animationInterfaceArray(this));
            jfirst_N66974 := true;
            for {
                jfirst_N66974 = false;
                if !jt(jb(jr_predec(&l_index) >= 0)) { break; }
            jm_previousFrame_0(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), l_index));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
SliderAnimation__m_setSequence_1 :: proc(this: i64, p_sequence: i64) -> i64 {
    l_sequence: i64 = p_sequence;
    return 0;
}
SliderAnimation__m_getSequence_0 :: proc(this: i64) -> i64 {
        { return PrimitiveIntUtil__s_getArrayInstance_0(); }
    return 0;
}
SliderAnimation__m_nextFrame_0 :: proc(this: i64) -> i64 {
        if true {
            l_index: i64 = jr_alen(SliderAnimation__uget_animationInterfaceArray(this));
            jfirst_N67241 := true;
            for {
                jfirst_N67241 = false;
                if !jt(jb(jr_predec(&l_index) >= 0)) { break; }
            jm_nextFrame_0(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), l_index));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
SliderAnimation__m_paintXY_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_size: i64 = jr_alen(SliderAnimation__uget_animationInterfaceArray(this));
        if true {
            l_index: i64 = 0;
            jfirst_N67439 := true;
            for {
                if !jfirst_N67439 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67439 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_paintXY_3(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), l_index), l_graphics, l_x, l_y);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
SliderAnimation__m_paintThreedXYZ_4 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
        l_size: i64 = jr_alen(SliderAnimation__uget_animationInterfaceArray(this));
        if true {
            l_index: i64 = 0;
            jfirst_N67720 := true;
            for {
                if !jfirst_N67720 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67720 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_paintThreedXYZ_4(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), l_index), l_graphics, l_x, l_y, l_z);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
SliderAnimation__m_getAnimationInterfaceArray_0 :: proc(this: i64) -> i64 {
        { return SliderAnimation__uget_animationInterfaceArray(this); }
    return 0;
}
SliderAnimation__m_setAnimationInterfaceArray_1 :: proc(this: i64, p_animationInterfaceArray: i64) -> i64 {
    l_animationInterfaceArray: i64 = p_animationInterfaceArray;
        SliderAnimation__uset_animationInterfaceArray(this, l_animationInterfaceArray);
    return 0;
}
SliderAnimation__m_setValue_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        if jt(jb(jt(jb(l_value >= 0)) && jt(jb(l_value < 101)))) {
            SliderAnimation__uset_value(this, l_value);
            l_newDx: i64 = ji(SliderAnimation__uget_dx(this) + (jidiv(ji(l_value * SliderAnimation__uget_width(this)), 100)));
            jm_setDx_1(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 3), l_newDx);
            if jexc != 0 { return 0; }
            l_customTextAnimation: i64 = (jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 4));
            if jexc != 0 { return 0; }
            jm_setText_1(l_customTextAnimation, jr_strOfLong(SliderAnimation__uget_value(this)));
            if jexc != 0 { return 0; }
            jm_setDx_1(l_customTextAnimation, ji(ji(l_newDx + (jidiv(jm_getThumbWidth_0(this), 2))) - (jidiv(jm_getWidth_0(l_customTextAnimation), 2))));
            if jexc != 0 { return 0; }
        }
    return 0;
}
SliderAnimation__m_setValue2_1 :: proc(this: i64, p_thumbX: i64) -> i64 {
    l_thumbX: i64 = p_thumbX;
        l_usedThumbX: i64 = l_thumbX;
        l_maxX: i64 = SliderAnimation__uget_width(this);
        if jt(jb(jt(jb(l_thumbX >= SliderAnimation__uget_dx(this))) && jt(jb(l_thumbX < ji(SliderAnimation__uget_dx(this) + SliderAnimation__uget_width(this)))))) {
        } else if jt(jb(l_thumbX < 0)) {
            l_usedThumbX = 0;
        } else if jt(jb(l_thumbX > l_maxX)) {
            l_usedThumbX = l_maxX;
        }
        l_value: i64 = (jidiv(ji(100 * l_usedThumbX), SliderAnimation__uget_width(this)));
        if jt(jb(l_value > 100)) {
            l_value = 100;
        }
        jm_setValue_1(this, l_value);
        if jexc != 0 { return 0; }
    return 0;
}
SliderAnimation__m_getThumbDx_0 :: proc(this: i64) -> i64 {
        { return jm_getDx_0(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 3)); }
    return 0;
}
SliderAnimation__m_getThumbWidth_0 :: proc(this: i64) -> i64 {
        { return jm_getWidth_0(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 3)); }
    return 0;
}
SliderAnimation__m_getValue_0 :: proc(this: i64) -> i64 {
        { return SliderAnimation__uget_value(this); }
    return 0;
}
SliderAnimation__m_setFocus_1 :: proc(this: i64, p_hasFocus: i64) -> i64 {
    l_hasFocus: i64 = p_hasFocus;
        SliderAnimation__uset_hasFocus(this, l_hasFocus);
    return 0;
}

