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

// jclass GDRectOnlyPrimitiveDrawingAnimationFactory extends Object implements AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface
GDRectOnlyPrimitiveDrawingAnimationFactory__sinit: i64 = 0;
GDRectOnlyPrimitiveDrawingAnimationFactory__clinit :: proc() -> i64 {
    if GDRectOnlyPrimitiveDrawingAnimationFactory__sinit != 0 { return jr_classInitAgain(GDRectOnlyPrimitiveDrawingAnimationFactory__sinit, "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory"); }
    GDRectOnlyPrimitiveDrawingAnimationFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDRectOnlyPrimitiveDrawingAnimationFactory__sinit = 2; }
    return 0;
}
GDRectOnlyPrimitiveDrawingAnimationFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDRectOnlyPrimitiveDrawingAnimationFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDRectOnlyPrimitiveDrawingAnimationFactory__initFields(this);
}
GDRectOnlyPrimitiveDrawingAnimationFactory__new_0 :: proc() -> i64 {
    if GDRectOnlyPrimitiveDrawingAnimationFactory__sinit != 1 { GDRectOnlyPrimitiveDrawingAnimationFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRectOnlyPrimitiveDrawingAnimationFactory, jsize_GDRectOnlyPrimitiveDrawingAnimationFactory);
    GDRectOnlyPrimitiveDrawingAnimationFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRectOnlyPrimitiveDrawingAnimationFactory__m_getInstance_1 :: proc(this: i64, p_instanceId: i64) -> i64 {
    l_instanceId: i64 = p_instanceId;
    jfm := jr_enter();
        { return jr_ret(GDRectOnlyPrimitiveDrawing__new_0(), jfm); }
    return 0;
}
GDRectOnlyPrimitiveDrawingAnimationFactory__m_getInstanceAnimation_1 :: proc(this: i64, p_animationInterface: i64) -> i64 {
    l_animationInterface: i64 = p_animationInterface;
    jfm := jr_enter();
        { return jr_ret(GDRectOnlyPrimitiveDrawing__new_0(), jfm); }
    return 0;
}
GDRectOnlyPrimitiveDrawingAnimationFactory__m_setInitialScale_1 :: proc(this: i64, p_scaleProperties: i64) -> i64 {
    l_scaleProperties: i64 = p_scaleProperties;
    return 0;
}

