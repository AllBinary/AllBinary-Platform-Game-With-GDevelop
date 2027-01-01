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
// jref SliderAnimation animationInterfaceArray
// jprivate SliderAnimation dxhack_0
SliderAnimation__sinit: i64 = 0;
SliderAnimation__clinit :: proc() -> i64 {
    if SliderAnimation__sinit != 0 { return jr_classInitAgain(SliderAnimation__sinit, "org.allbinary.animation.compound.SliderAnimation"); }
    SliderAnimation__sinit = 1;
    IndexedAnimation__clinit();
    if jexc != 0 { SliderAnimation__sinit = 2; }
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
    jfm := jr_enter();
    jbody: {
        IndexedAnimation__init_1(this, l_animationBehavior);
        if jexc != 0 { return 0; }
        SliderAnimation__initFields(this);
        jr_tpop(jfm);
        SliderAnimation__uset_animationInterfaceArray(this, l_animationInterfaceArray);
        jr_tpop(jfm);
        SliderAnimation__uset_dx(this, (jx(jm_getDx_0((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 3)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        SliderAnimation__uset_width(this, l_width);
        jr_tpop(jfm);
        SliderAnimation__uset_height(this, l_height);
        jr_tpop(jfm);
        l_animation: i64 = jr_own(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 4)); defer jr_ldrop(&l_animation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(SWTUtil__sget_isSWT()) or_break jbody)), jfm) {
            l_h: i64 = jm_dxhack_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setDy_1(l_animation, ji(jidiv(ji(0 - l_h), 3) * 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            l_h: i64 = jm_dxhack_0(this);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setDy_1(l_animation, ji(ji(0 - l_h) + (jidiv(l_h, 10))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
SliderAnimation__new_4 :: proc(p_animationInterfaceArray: i64, p_width: i64, p_height: i64, p_animationBehavior: i64) -> i64 {
    if SliderAnimation__sinit != 1 { SliderAnimation__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_SliderAnimation, jsize_SliderAnimation);
    SliderAnimation__init_4(this, p_animationInterfaceArray, p_width, p_height, p_animationBehavior);
    if jexc != 0 { return 0; }
    return this;
}
SliderAnimation__m_dxhack_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(J2MEUtil__s_isHTML_0()) or_break jbody)), jfm) {
            { return jr_tv(jidiv(ji(SliderAnimation__uget_height(this) * 2), 3), jfm); }
        } else {
            { return jr_tv(SliderAnimation__uget_height(this), jfm); }
        }
    }
    return 0;
}
SliderAnimation__m_setFrame_1 :: proc(this: i64, p_frameIndex: i64) -> i64 {
    l_frameIndex: i64 = p_frameIndex;
    jfm := jr_enter();
    jbody: {
        if true {
            l_index: i64 = jr_alen(SliderAnimation__uget_animationInterfaceArray(this)); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_1 := true;
            for {
                jfirst_1 = false;
                if !jr_tv(jt(jb(jr_predec(&l_index) >= 0)), jfm) { break; }
            jm_setFrame_1((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), l_index)) or_break jbody), l_frameIndex);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
SliderAnimation__m_getFrame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_getFrame_0((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 0)) or_break jbody)), jfm); }
    }
    return 0;
}
SliderAnimation__m_getSize_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_getSize_0((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 0)) or_break jbody)), jfm); }
    }
    return 0;
}
SliderAnimation__m_previousFrame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if true {
            l_index: i64 = jr_alen(SliderAnimation__uget_animationInterfaceArray(this)); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_2 := true;
            for {
                jfirst_2 = false;
                if !jr_tv(jt(jb(jr_predec(&l_index) >= 0)), jfm) { break; }
            jm_previousFrame_0((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), l_index)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
SliderAnimation__m_setSequence_1 :: proc(this: i64, p_sequence: i64) -> i64 {
    l_sequence: i64 = p_sequence;
    return 0;
}
SliderAnimation__m_getSequence_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(PrimitiveIntUtil__s_getArrayInstance_0(), jfm); }
    return 0;
}
SliderAnimation__m_nextFrame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if true {
            l_index: i64 = jr_alen(SliderAnimation__uget_animationInterfaceArray(this)); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_3 := true;
            for {
                jfirst_3 = false;
                if !jr_tv(jt(jb(jr_predec(&l_index) >= 0)), jfm) { break; }
            jm_nextFrame_0((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), l_index)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
SliderAnimation__m_paintXY_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_size: i64 = jr_alen(SliderAnimation__uget_animationInterfaceArray(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_paintXY_3((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), l_index)) or_break jbody), l_graphics, l_x, l_y);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
SliderAnimation__m_paintThreedXYZ_4 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    jfm := jr_enter();
    jbody: {
        l_size: i64 = jr_alen(SliderAnimation__uget_animationInterfaceArray(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_5 := true;
            for {
                if !jfirst_5 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jm_paintThreedXYZ_4((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), l_index)) or_break jbody), l_graphics, l_x, l_y, l_z);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
SliderAnimation__m_getAnimationInterfaceArray_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(SliderAnimation__uget_animationInterfaceArray(this), jfm); }
    return 0;
}
SliderAnimation__m_setAnimationInterfaceArray_1 :: proc(this: i64, p_animationInterfaceArray: i64) -> i64 {
    l_animationInterfaceArray: i64 = p_animationInterfaceArray;
    jfm := jr_enter();
        SliderAnimation__uset_animationInterfaceArray(this, l_animationInterfaceArray);
        jr_tpop(jfm);
    return 0;
}
SliderAnimation__m_setValue_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_value >= 0)) && jt(jb(l_value < 101)))), jfm) {
            SliderAnimation__uset_value(this, l_value);
            jr_tpop(jfm);
            l_newDx: i64 = ji(SliderAnimation__uget_dx(this) + (jidiv(ji(l_value * SliderAnimation__uget_width(this)), 100)));
            jr_tpop(jfm);
            jm_setDx_1((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 3)) or_break jbody), l_newDx);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_customTextAnimation: i64 = jr_own((jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 4))); defer jr_ldrop(&l_customTextAnimation);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setText_1(l_customTextAnimation, (jx(jr_strOfLong(SliderAnimation__uget_value(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setDx_1(l_customTextAnimation, ji(ji(l_newDx + (jidiv((jx(jm_getThumbWidth_0(this)) or_break jbody), 2))) - (jidiv((jx(jm_getWidth_0(l_customTextAnimation)) or_break jbody), 2))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
SliderAnimation__m_setValue2_1 :: proc(this: i64, p_thumbX: i64) -> i64 {
    l_thumbX: i64 = p_thumbX;
    jfm := jr_enter();
        l_usedThumbX: i64 = l_thumbX;
        l_maxX: i64 = SliderAnimation__uget_width(this);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(l_thumbX >= SliderAnimation__uget_dx(this))) && jt(jb(l_thumbX < ji(SliderAnimation__uget_dx(this) + SliderAnimation__uget_width(this)))))), jfm) {
        } else if jr_tv(jt(jb(l_thumbX < 0)), jfm) {
            l_usedThumbX = 0;
            jr_tpop(jfm);
        } else if jr_tv(jt(jb(l_thumbX > l_maxX)), jfm) {
            l_usedThumbX = l_maxX;
            jr_tpop(jfm);
        }
        l_value: i64 = (jidiv(ji(100 * l_usedThumbX), SliderAnimation__uget_width(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_value > 100)), jfm) {
            l_value = 100;
            jr_tpop(jfm);
        }
        jm_setValue_1(this, l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
SliderAnimation__m_getThumbDx_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_getDx_0((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 3)) or_break jbody)), jfm); }
    }
    return 0;
}
SliderAnimation__m_getThumbWidth_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_getWidth_0((jx(jr_aget(SliderAnimation__uget_animationInterfaceArray(this), 3)) or_break jbody)), jfm); }
    }
    return 0;
}
SliderAnimation__m_getValue_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(SliderAnimation__uget_value(this), jfm); }
    return 0;
}
SliderAnimation__m_setFocus_1 :: proc(this: i64, p_hasFocus: i64) -> i64 {
    l_hasFocus: i64 = p_hasFocus;
    jfm := jr_enter();
        SliderAnimation__uset_hasFocus(this, l_hasFocus);
        jr_tpop(jfm);
    return 0;
}

