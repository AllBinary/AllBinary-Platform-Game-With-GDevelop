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
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDPrimitiveDrawingLinesOnly extends Animation
// jfield GDPrimitiveDrawingLinesOnly logUtil pointFactory NULL_ALLBINARY_LAYER colorAnimation linePathAnimation pointList
GDPrimitiveDrawingLinesOnly__sinit: i64 = 0;
GDPrimitiveDrawingLinesOnly__clinit :: proc() -> i64 {
    if GDPrimitiveDrawingLinesOnly__sinit != 0 { return 0; }
    GDPrimitiveDrawingLinesOnly__sinit = 1;
    Animation__clinit();
    return 0;
}
GDPrimitiveDrawingLinesOnly__initFields :: proc(this: i64) -> i64 {
    GDPrimitiveDrawingLinesOnly__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDPrimitiveDrawingLinesOnly__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDPrimitiveDrawingLinesOnly__uset_NULL_ALLBINARY_LAYER(this, AllBinaryLayer__sget_NULL_ALLBINARY_LAYER());
    if jexc != 0 { return 0; }
    GDPrimitiveDrawingLinesOnly__uset_colorAnimation(this, Animation__new_0());
    if jexc != 0 { return 0; }
    GDPrimitiveDrawingLinesOnly__uset_linePathAnimation(this, LinePathAnimation__new_0());
    if jexc != 0 { return 0; }
    GDPrimitiveDrawingLinesOnly__uset_pointList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDPrimitiveDrawingLinesOnly__init_0 :: proc(this: i64) -> i64 {
    Animation__init_0(this);
    if jexc != 0 { return 0; }
    return GDPrimitiveDrawingLinesOnly__initFields(this);
}
GDPrimitiveDrawingLinesOnly__new_0 :: proc() -> i64 {
    GDPrimitiveDrawingLinesOnly__clinit();
    this := jnew(jcid_GDPrimitiveDrawingLinesOnly, jsize_GDPrimitiveDrawingLinesOnly);
    GDPrimitiveDrawingLinesOnly__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPrimitiveDrawingLinesOnly__m_nextFrame_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDPrimitiveDrawingLinesOnly__m_clear_0 :: proc(this: i64) -> i64 {
        jm_clear_0(GDPrimitiveDrawingLinesOnly__uget_pointList(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDPrimitiveDrawingLinesOnly__m_addFillColor_1 :: proc(this: i64, p_basicColor: i64) -> i64 {
    l_basicColor: i64 = p_basicColor;
        jm_setBasicColorP_1(GDPrimitiveDrawingLinesOnly__uget_colorAnimation(this), l_basicColor);
        if jexc != 0 { return 0; }
    return 0;
}
GDPrimitiveDrawingLinesOnly__m_addLineV2_5 :: proc(this: i64, p_x: i64, p_y: i64, p_x2: i64, p_y2: i64, p_thickness: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
    l_thickness: i64 = p_thickness;
        jm_add_1(GDPrimitiveDrawingLinesOnly__uget_pointList(this), jm_createXY_2(GDPrimitiveDrawingLinesOnly__uget_pointFactory(this), l_x, l_y));
        if jexc != 0 { return 0; }
        jm_add_1(GDPrimitiveDrawingLinesOnly__uget_pointList(this), jm_createXY_2(GDPrimitiveDrawingLinesOnly__uget_pointFactory(this), l_x2, l_y2));
        if jexc != 0 { return 0; }
    return 0;
}
GDPrimitiveDrawingLinesOnly__m_paintXY_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        jm_paintXY_3(GDPrimitiveDrawingLinesOnly__uget_colorAnimation(this), l_graphics, l_x, l_y);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_size_0(GDPrimitiveDrawingLinesOnly__uget_pointList(this));
        if jexc != 0 { return 0; }
        l_point: i64 = 0;
        l_nextPoint: i64 = 0;
        if true {
            l_index: i64 = 1;
            jfirst_N66713 := true;
            for {
                if !jfirst_N66713 {
                    l_index = ji(l_index + 2);
                }
                jfirst_N66713 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_point = jm_get_1(GDPrimitiveDrawingLinesOnly__uget_pointList(this), ji(l_index - 1));
            if jexc != 0 { break; }
            l_nextPoint = jm_get_1(GDPrimitiveDrawingLinesOnly__uget_pointList(this), l_index);
            if jexc != 0 { break; }
            jm_paint_4(GDPrimitiveDrawingLinesOnly__uget_linePathAnimation(this), l_graphics, l_point, l_nextPoint, GDPrimitiveDrawingLinesOnly__uget_NULL_ALLBINARY_LAYER(this));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDPrimitiveDrawingLinesOnly__m_paintThreedXYZ_4 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    return 0;
}

