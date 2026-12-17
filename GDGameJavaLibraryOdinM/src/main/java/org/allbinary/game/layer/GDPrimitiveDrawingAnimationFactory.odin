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
GDPrimitiveDrawingAnimationFactory__sinit: i64 = 0;
GDPrimitiveDrawingAnimationFactory__clinit :: proc() -> i64 {
    if GDPrimitiveDrawingAnimationFactory__sinit != 0 { return 0; }
    GDPrimitiveDrawingAnimationFactory__sinit = 1;
    Object__clinit();
    return 0;
}
GDPrimitiveDrawingAnimationFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDPrimitiveDrawingAnimationFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPrimitiveDrawingAnimationFactory__initFields(this);
}
GDPrimitiveDrawingAnimationFactory__new_0 :: proc() -> i64 {
    GDPrimitiveDrawingAnimationFactory__clinit();
    this := jnew(jcid_GDPrimitiveDrawingAnimationFactory, jsize_GDPrimitiveDrawingAnimationFactory);
    GDPrimitiveDrawingAnimationFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPrimitiveDrawingAnimationFactory__m_getInstance_1 :: proc(this: i64, p_instanceId: i64) -> i64 {
    l_instanceId: i64 = p_instanceId;
        { return GDPrimitiveDrawing__new_0(); }
    return 0;
}
GDPrimitiveDrawingAnimationFactory__m_getInstanceAnimation_1 :: proc(this: i64, p_animationInterface: i64) -> i64 {
    l_animationInterface: i64 = p_animationInterface;
        { return GDPrimitiveDrawing__new_0(); }
    return 0;
}
GDPrimitiveDrawingAnimationFactory__m_setInitialScale_1 :: proc(this: i64, p_scaleProperties: i64) -> i64 {
    l_scaleProperties: i64 = p_scaleProperties;
    return 0;
}

