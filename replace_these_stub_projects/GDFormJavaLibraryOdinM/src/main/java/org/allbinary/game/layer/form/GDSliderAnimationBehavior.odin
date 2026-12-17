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

// jclass GDSliderAnimationBehavior extends GDItemAnimationBehavior implements GDGameLayerItemStateListener
GDSliderAnimationBehavior__sinit: i64 = 0;
GDSliderAnimationBehavior__clinit :: proc() -> i64 {
    if GDSliderAnimationBehavior__sinit != 0 { return 0; }
    GDSliderAnimationBehavior__sinit = 1;
    GDItemAnimationBehavior__clinit();
    return 0;
}
GDSliderAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSliderAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDItemAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    GDSliderAnimationBehavior__initFields(this);
    return 0;
}
GDSliderAnimationBehavior__new_0 :: proc() -> i64 {
    GDSliderAnimationBehavior__clinit();
    this := jnew(jcid_GDSliderAnimationBehavior, jsize_GDSliderAnimationBehavior);
    GDSliderAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSliderAnimationBehavior__m_init_2 :: proc(this: i64, p_gdObject: i64, p_animationInterfaceFactoryInterfaceArray: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDSliderAnimationBehavior__m_setAnimationArray_1 :: proc(this: i64, p_animationArray: i64) -> i64 {
    l_animationArray: i64 = p_animationArray;
    return 0;
}
GDSliderAnimationBehavior__m_setValue_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    return 0;
}
GDSliderAnimationBehavior__m_add_1 :: proc(this: i64, p_gameLayer: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    return 0;
}
GDSliderAnimationBehavior__m_itemStateChanged_1 :: proc(this: i64, p_gameLayerAsItem: i64) -> i64 {
    l_gameLayerAsItem: i64 = p_gameLayerAsItem;
    return 0;
}
GDSliderAnimationBehavior__m_Value_0 :: proc(this: i64) -> i64 {
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}

