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

// jclass GDPrimitiveDrawingLinesOnlyAnimationFactory extends Object implements AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface
GDPrimitiveDrawingLinesOnlyAnimationFactory__sinit: i64 = 0;
GDPrimitiveDrawingLinesOnlyAnimationFactory__clinit :: proc() -> i64 {
    if GDPrimitiveDrawingLinesOnlyAnimationFactory__sinit != 0 { return jr_classInitAgain(GDPrimitiveDrawingLinesOnlyAnimationFactory__sinit, "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory"); }
    GDPrimitiveDrawingLinesOnlyAnimationFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPrimitiveDrawingLinesOnlyAnimationFactory__sinit = 2; }
    return 0;
}
GDPrimitiveDrawingLinesOnlyAnimationFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDPrimitiveDrawingLinesOnlyAnimationFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPrimitiveDrawingLinesOnlyAnimationFactory__initFields(this);
}
GDPrimitiveDrawingLinesOnlyAnimationFactory__new_0 :: proc() -> i64 {
    if GDPrimitiveDrawingLinesOnlyAnimationFactory__sinit != 1 { GDPrimitiveDrawingLinesOnlyAnimationFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPrimitiveDrawingLinesOnlyAnimationFactory, jsize_GDPrimitiveDrawingLinesOnlyAnimationFactory);
    GDPrimitiveDrawingLinesOnlyAnimationFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPrimitiveDrawingLinesOnlyAnimationFactory__m_getInstance_1 :: proc(this: i64, p_instanceId: i64) -> i64 {
    l_instanceId: i64 = p_instanceId;
    jfm := jr_enter();
        { return jr_ret(GDPrimitiveDrawingLinesOnly__new_0(), jfm); }
    return 0;
}
GDPrimitiveDrawingLinesOnlyAnimationFactory__m_getInstanceAnimation_1 :: proc(this: i64, p_animationInterface: i64) -> i64 {
    l_animationInterface: i64 = p_animationInterface;
    jfm := jr_enter();
        { return jr_ret(GDPrimitiveDrawingLinesOnly__new_0(), jfm); }
    return 0;
}
GDPrimitiveDrawingLinesOnlyAnimationFactory__m_setInitialScale_1 :: proc(this: i64, p_scaleProperties: i64) -> i64 {
    l_scaleProperties: i64 = p_scaleProperties;
    return 0;
}

