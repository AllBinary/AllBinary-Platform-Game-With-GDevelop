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
// jimport org.allbinary.logic.communication.log.LogUtil

// jclass GDRectOnlyPrimitiveDrawing extends Animation
// jfield GDRectOnlyPrimitiveDrawing logUtil rectangleFilledAnimation x y
// jref GDRectOnlyPrimitiveDrawing logUtil rectangleFilledAnimation
GDRectOnlyPrimitiveDrawing__sinit: i64 = 0;
GDRectOnlyPrimitiveDrawing__clinit :: proc() -> i64 {
    if GDRectOnlyPrimitiveDrawing__sinit != 0 { return jr_classInitAgain(GDRectOnlyPrimitiveDrawing__sinit, "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing"); }
    GDRectOnlyPrimitiveDrawing__sinit = 1;
    Animation__clinit();
    if jexc != 0 { GDRectOnlyPrimitiveDrawing__sinit = 2; }
    return 0;
}
GDRectOnlyPrimitiveDrawing__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDRectOnlyPrimitiveDrawing__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDRectOnlyPrimitiveDrawing__uset_rectangleFilledAnimation(this, ARectangleFilledAnimation__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDRectOnlyPrimitiveDrawing__init_0 :: proc(this: i64) -> i64 {
    Animation__init_0(this);
    if jexc != 0 { return 0; }
    return GDRectOnlyPrimitiveDrawing__initFields(this);
}
GDRectOnlyPrimitiveDrawing__new_0 :: proc() -> i64 {
    if GDRectOnlyPrimitiveDrawing__sinit != 1 { GDRectOnlyPrimitiveDrawing__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRectOnlyPrimitiveDrawing, jsize_GDRectOnlyPrimitiveDrawing);
    GDRectOnlyPrimitiveDrawing__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRectOnlyPrimitiveDrawing__m_nextFrame_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDRectOnlyPrimitiveDrawing__m_addFillColor_1 :: proc(this: i64, p_basicColor: i64) -> i64 {
    l_basicColor: i64 = p_basicColor;
    jfm := jr_enter();
        jm_setBasicColorP_1(GDRectOnlyPrimitiveDrawing__uget_rectangleFilledAnimation(this), l_basicColor);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDRectOnlyPrimitiveDrawing__m_addFillRectangle_4 :: proc(this: i64, p_x: i64, p_y: i64, p_x2: i64, p_y2: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
    jfm := jr_enter();
        jsetf_x(GDRectOnlyPrimitiveDrawing__uget_rectangleFilledAnimation(this), l_x);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_y(GDRectOnlyPrimitiveDrawing__uget_rectangleFilledAnimation(this), l_y);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setWidth_1(GDRectOnlyPrimitiveDrawing__uget_rectangleFilledAnimation(this), ji(l_x2 - l_x));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setHeight_1(GDRectOnlyPrimitiveDrawing__uget_rectangleFilledAnimation(this), ji(l_y2 - l_y));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDRectOnlyPrimitiveDrawing__m_paintXY_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        jm_paintXY_3(GDRectOnlyPrimitiveDrawing__uget_rectangleFilledAnimation(this), l_graphics, GDRectOnlyPrimitiveDrawing__uget_x(this), GDRectOnlyPrimitiveDrawing__uget_y(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDRectOnlyPrimitiveDrawing__m_paintThreedXYZ_4 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    return 0;
}

