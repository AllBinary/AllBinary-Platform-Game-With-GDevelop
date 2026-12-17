/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimation
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory

// jclass GDSoftJoystickAnimationBehavior extends GDAnimationBehaviorBase
// jfield GDSoftJoystickAnimationBehavior touchMotionGestureFactory initialX initialY
GDSoftJoystickAnimationBehavior__sinit: i64 = 0;
GDSoftJoystickAnimationBehavior__clinit :: proc() -> i64 {
    if GDSoftJoystickAnimationBehavior__sinit != 0 { return 0; }
    GDSoftJoystickAnimationBehavior__sinit = 1;
    GDAnimationBehaviorBase__clinit();
    return 0;
}
GDSoftJoystickAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    GDSoftJoystickAnimationBehavior__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDSoftJoystickAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return GDSoftJoystickAnimationBehavior__initFields(this);
}
GDSoftJoystickAnimationBehavior__new_0 :: proc() -> i64 {
    GDSoftJoystickAnimationBehavior__clinit();
    this := jnew(jcid_GDSoftJoystickAnimationBehavior, jsize_GDSoftJoystickAnimationBehavior);
    GDSoftJoystickAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSoftJoystickAnimationBehavior__m_init_2 :: proc(this: i64, p_gdObject: i64, p_animationInterfaceFactoryInterfaceArray: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
        l_indexedAnimationArray: i64 = GDAnimationBehaviorBase__m_init_2(this, l_gdObject, l_animationInterfaceFactoryInterfaceArray);
        if jexc != 0 { return 0; }
        l_simultaneousCompoundIndexedAnimation: i64 = jr_aget(l_indexedAnimationArray, 0);
        if jexc != 0 { return 0; }
        l_animation: i64 = jr_aget(jm_getAnimationInterfaceArray_0(l_simultaneousCompoundIndexedAnimation), 1);
        if jexc != 0 { return 0; }
        GDSoftJoystickAnimationBehavior__uset_initialX(this, jm_getDx_0(l_animation));
        if jexc != 0 { return 0; }
        GDSoftJoystickAnimationBehavior__uset_initialY(this, jm_getDy_0(l_animation));
        if jexc != 0 { return 0; }
        { return l_indexedAnimationArray; }
    return 0;
}
GDSoftJoystickAnimationBehavior__m_set_2 :: proc(this: i64, p_gameLayer: i64, p_gdObject: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_gdObject: i64 = p_gdObject;
        l_simultaneousCompoundIndexedAnimation: i64 = jr_aget(jm_getIndexedAnimationInterfaceArray_0(l_gameLayer), 0);
        if jexc != 0 { return 0; }
        l_animation: i64 = jr_aget(jm_getAnimationInterfaceArray_0(l_simultaneousCompoundIndexedAnimation), 1);
        if jexc != 0 { return 0; }
        l_softJoystickInterface: i64 = l_gdObject;
        l_point: i64 = jm_getPoint_0(l_softJoystickInterface);
        if jexc != 0 { return 0; }
        if jt(jb(l_point == jgetf_ZERO_ZERO(PointFactory__s_getInstance_0()))) {
            jm_setDx_1(l_animation, GDSoftJoystickAnimationBehavior__uget_initialX(this));
            if jexc != 0 { return 0; }
            jm_setDy_1(l_animation, GDSoftJoystickAnimationBehavior__uget_initialY(this));
            if jexc != 0 { return 0; }
        } else {
            jm_setDx_1(l_animation, jlsub(jlsub(jm_getX_0(l_point), jm_getXP_0(l_gameLayer)), (jishr(jm_getWidth_0(l_gameLayer), 2))));
            if jexc != 0 { return 0; }
            jm_setDy_1(l_animation, jlsub(jlsub(jm_getY_0(l_point), jm_getYP_0(l_gameLayer)), (jishr(jm_getHeight_0(l_gameLayer), 2))));
            if jexc != 0 { return 0; }
        }
    return 0;
}

