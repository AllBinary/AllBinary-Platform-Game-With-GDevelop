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
    if GDSpecialAnimation__sinit != 0 { return jr_classInitAgain(GDSpecialAnimation__sinit, "org.allbinary.game.canvas.GDSpecialAnimation"); }
    GDSpecialAnimation__sinit = 1;
    SpecialAnimation__clinit();
    if jexc != 0 { GDSpecialAnimation__sinit = 2; }
    return 0;
}
GDSpecialAnimation__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSpecialAnimation__init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        SpecialAnimation__init_1(this, (jx(AnimationBehavior__s_getInstance_0()) or_break jbody));
        if jexc != 0 { return 0; }
        GDSpecialAnimation__initFields(this);
        jr_tpop(jfm);
    }
    return 0;
}
GDSpecialAnimation__new_0 :: proc() -> i64 {
    if GDSpecialAnimation__sinit != 1 { GDSpecialAnimation__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSpecialAnimation, jsize_GDSpecialAnimation);
    GDSpecialAnimation__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSpecialAnimation__m_getGlobals_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jthrow(RuntimeException__new_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

