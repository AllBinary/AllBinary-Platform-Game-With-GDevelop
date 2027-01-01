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
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// jimport org.allbinary.media.ScaleProperties

// jclass GDPrimitiveDrawingAnimationFactory extends Object implements AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface
// jfield GDPrimitiveDrawingAnimationFactory clearBetweenFrames absolute filled outlineSize outlineColor fillColor
// jprivate GDPrimitiveDrawingAnimationFactory drawing_0
GDPrimitiveDrawingAnimationFactory__sinit: i64 = 0;
GDPrimitiveDrawingAnimationFactory__clinit :: proc() -> i64 {
    if GDPrimitiveDrawingAnimationFactory__sinit != 0 { return jr_classInitAgain(GDPrimitiveDrawingAnimationFactory__sinit, "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory"); }
    GDPrimitiveDrawingAnimationFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPrimitiveDrawingAnimationFactory__sinit = 2; }
    return 0;
}
GDPrimitiveDrawingAnimationFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDPrimitiveDrawingAnimationFactory__init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDPrimitiveDrawingAnimationFactory__init_5(this, 0, 1, 1, 0, 0xffffff);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
    return 0;
}
GDPrimitiveDrawingAnimationFactory__new_0 :: proc() -> i64 {
    if GDPrimitiveDrawingAnimationFactory__sinit != 1 { GDPrimitiveDrawingAnimationFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPrimitiveDrawingAnimationFactory, jsize_GDPrimitiveDrawingAnimationFactory);
    GDPrimitiveDrawingAnimationFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPrimitiveDrawingAnimationFactory__init_5 :: proc(this: i64, p_absolute: i64, p_filled: i64, p_outlineSize: i64, p_outlineColor: i64, p_fillColor: i64) -> i64 {
    l_absolute: i64 = p_absolute;
    l_filled: i64 = p_filled;
    l_outlineSize: i64 = p_outlineSize;
    l_outlineColor: i64 = p_outlineColor;
    l_fillColor: i64 = p_fillColor;
    jfm := jr_enter();
        GDPrimitiveDrawingAnimationFactory__init_6(this, l_absolute, l_filled, l_outlineSize, l_outlineColor, l_fillColor, 1);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
    return 0;
}
GDPrimitiveDrawingAnimationFactory__new_5 :: proc(p_absolute: i64, p_filled: i64, p_outlineSize: i64, p_outlineColor: i64, p_fillColor: i64) -> i64 {
    if GDPrimitiveDrawingAnimationFactory__sinit != 1 { GDPrimitiveDrawingAnimationFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPrimitiveDrawingAnimationFactory, jsize_GDPrimitiveDrawingAnimationFactory);
    GDPrimitiveDrawingAnimationFactory__init_5(this, p_absolute, p_filled, p_outlineSize, p_outlineColor, p_fillColor);
    if jexc != 0 { return 0; }
    return this;
}
GDPrimitiveDrawingAnimationFactory__init_6 :: proc(this: i64, p_absolute: i64, p_filled: i64, p_outlineSize: i64, p_outlineColor: i64, p_fillColor: i64, p_clearBetweenFrames: i64) -> i64 {
    l_absolute: i64 = p_absolute;
    l_filled: i64 = p_filled;
    l_outlineSize: i64 = p_outlineSize;
    l_outlineColor: i64 = p_outlineColor;
    l_fillColor: i64 = p_fillColor;
    l_clearBetweenFrames: i64 = p_clearBetweenFrames;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDPrimitiveDrawingAnimationFactory__initFields(this);
    jfm := jr_enter();
        GDPrimitiveDrawingAnimationFactory__uset_clearBetweenFrames(this, l_clearBetweenFrames);
        jr_tpop(jfm);
        GDPrimitiveDrawingAnimationFactory__uset_absolute(this, l_absolute);
        jr_tpop(jfm);
        GDPrimitiveDrawingAnimationFactory__uset_filled(this, l_filled);
        jr_tpop(jfm);
        GDPrimitiveDrawingAnimationFactory__uset_outlineSize(this, jr_lmax(0, l_outlineSize));
        jr_tpop(jfm);
        GDPrimitiveDrawingAnimationFactory__uset_outlineColor(this, l_outlineColor);
        jr_tpop(jfm);
        GDPrimitiveDrawingAnimationFactory__uset_fillColor(this, l_fillColor);
        jr_tpop(jfm);
    return 0;
}
GDPrimitiveDrawingAnimationFactory__new_6 :: proc(p_absolute: i64, p_filled: i64, p_outlineSize: i64, p_outlineColor: i64, p_fillColor: i64, p_clearBetweenFrames: i64) -> i64 {
    if GDPrimitiveDrawingAnimationFactory__sinit != 1 { GDPrimitiveDrawingAnimationFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPrimitiveDrawingAnimationFactory, jsize_GDPrimitiveDrawingAnimationFactory);
    GDPrimitiveDrawingAnimationFactory__init_6(this, p_absolute, p_filled, p_outlineSize, p_outlineColor, p_fillColor, p_clearBetweenFrames);
    if jexc != 0 { return 0; }
    return this;
}
GDPrimitiveDrawingAnimationFactory__m_drawing_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        l_drawing: i64 = jr_own(GDPrimitiveDrawing__new_0()); defer jr_ldrop(&l_drawing);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_clearBetweenFrames(l_drawing, GDPrimitiveDrawingAnimationFactory__uget_clearBetweenFrames(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_absolute(l_drawing, GDPrimitiveDrawingAnimationFactory__uget_absolute(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_filled(l_drawing, GDPrimitiveDrawingAnimationFactory__uget_filled(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_outlineSize(l_drawing, GDPrimitiveDrawingAnimationFactory__uget_outlineSize(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_color_2(l_drawing, 0, GDPrimitiveDrawingAnimationFactory__uget_outlineColor(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_color_2(l_drawing, 1, GDPrimitiveDrawingAnimationFactory__uget_fillColor(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(l_drawing, jfm); }
    return 0;
}
GDPrimitiveDrawingAnimationFactory__m_getInstance_1 :: proc(this: i64, p_instanceId: i64) -> i64 {
    l_instanceId: i64 = p_instanceId;
    jfm := jr_enter();
        { return jr_ret(jm_drawing_0(this), jfm); }
    return 0;
}
GDPrimitiveDrawingAnimationFactory__m_getInstanceAnimation_1 :: proc(this: i64, p_animationInterface: i64) -> i64 {
    l_animationInterface: i64 = p_animationInterface;
    jfm := jr_enter();
        { return jr_ret(jm_drawing_0(this), jfm); }
    return 0;
}
GDPrimitiveDrawingAnimationFactory__m_setInitialScale_1 :: proc(this: i64, p_scaleProperties: i64) -> i64 {
    l_scaleProperties: i64 = p_scaleProperties;
    return 0;
}

