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
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation

// jclass GDSpecialAnimation extends SpecialAnimation
GDSpecialAnimation__sinit: i64 = 0;
GDSpecialAnimation__clinit :: proc() -> i64 {
    if GDSpecialAnimation__sinit != 0 { return 0; }
    GDSpecialAnimation__sinit = 1;
    SpecialAnimation__clinit();
    return 0;
}
GDSpecialAnimation__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSpecialAnimation__init_0 :: proc(this: i64) -> i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GDSpecialAnimation__initFields(this);
    return 0;
}
GDSpecialAnimation__new_0 :: proc() -> i64 {
    GDSpecialAnimation__clinit();
    this := jnew(jcid_GDSpecialAnimation, jsize_GDSpecialAnimation);
    GDSpecialAnimation__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSpecialAnimation__m_getGlobals_0 :: proc(this: i64) -> i64 {
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}

