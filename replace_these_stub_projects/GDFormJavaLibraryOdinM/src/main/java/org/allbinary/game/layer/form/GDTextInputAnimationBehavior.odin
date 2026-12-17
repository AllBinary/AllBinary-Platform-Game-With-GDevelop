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
// jpackage org.allbinary.game.layer.form
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent

// jclass GDTextInputAnimationBehavior extends GDItemAnimationBehavior implements GDGameLayerItemStateListener
GDTextInputAnimationBehavior__sinit: i64 = 0;
GDTextInputAnimationBehavior__clinit :: proc() -> i64 {
    if GDTextInputAnimationBehavior__sinit != 0 { return 0; }
    GDTextInputAnimationBehavior__sinit = 1;
    GDItemAnimationBehavior__clinit();
    return 0;
}
GDTextInputAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDTextInputAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDItemAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    GDTextInputAnimationBehavior__initFields(this);
    return 0;
}
GDTextInputAnimationBehavior__new_0 :: proc() -> i64 {
    GDTextInputAnimationBehavior__clinit();
    this := jnew(jcid_GDTextInputAnimationBehavior, jsize_GDTextInputAnimationBehavior);
    GDTextInputAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDTextInputAnimationBehavior__m_init_2 :: proc(this: i64, p_gdObject: i64, p_animationInterfaceFactoryInterfaceArray: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDTextInputAnimationBehavior__m_setAnimationArray_1 :: proc(this: i64, p_animationArray: i64) -> i64 {
    l_animationArray: i64 = p_animationArray;
    return 0;
}
GDTextInputAnimationBehavior__m_add_1 :: proc(this: i64, p_gameLayer: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    return 0;
}
GDTextInputAnimationBehavior__m_itemStateChanged_1 :: proc(this: i64, p_gameLayerAsItem: i64) -> i64 {
    l_gameLayerAsItem: i64 = p_gameLayerAsItem;
    return 0;
}
GDTextInputAnimationBehavior__m_onMotionGestureEvent_1 :: proc(this: i64, p_motionGestureEvent: i64) -> i64 {
    l_motionGestureEvent: i64 = p_motionGestureEvent;
    return 0;
}
GDTextInputAnimationBehavior__m_keyPressed_1 :: proc(this: i64, p_keyCode: i64) -> i64 {
    l_keyCode: i64 = p_keyCode;
    return 0;
}
GDTextInputAnimationBehavior__m_setFocus_1 :: proc(this: i64, p_hasFocus: i64) -> i64 {
    l_hasFocus: i64 = p_hasFocus;
    return 0;
}

