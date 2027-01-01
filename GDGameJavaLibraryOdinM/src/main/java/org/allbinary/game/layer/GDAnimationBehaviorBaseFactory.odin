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

// jclass GDAnimationBehaviorBaseFactory extends Object
GDAnimationBehaviorBaseFactory__sinit: i64 = 0;
GDAnimationBehaviorBaseFactory__sv_instance: i64 = 0;
GDAnimationBehaviorBaseFactory__sget_instance :: proc() -> i64 { if GDAnimationBehaviorBaseFactory__sinit != 1 { GDAnimationBehaviorBaseFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDAnimationBehaviorBaseFactory__sv_instance); }
GDAnimationBehaviorBaseFactory__sset_instance :: proc(v: i64) -> i64 { if GDAnimationBehaviorBaseFactory__sinit != 1 { GDAnimationBehaviorBaseFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDAnimationBehaviorBaseFactory__sv_instance, v); return v; }
GDAnimationBehaviorBaseFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDAnimationBehaviorBaseFactory__sv_instance, GDAnimationBehaviorBaseFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDAnimationBehaviorBaseFactory__clinit :: proc() -> i64 {
    if GDAnimationBehaviorBaseFactory__sinit != 0 { return jr_classInitAgain(GDAnimationBehaviorBaseFactory__sinit, "org.allbinary.game.layer.GDAnimationBehaviorBaseFactory"); }
    GDAnimationBehaviorBaseFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDAnimationBehaviorBaseFactory__sinit = 2; return 0; }
    GDAnimationBehaviorBaseFactory__sbody();
    if jexc != 0 { GDAnimationBehaviorBaseFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDAnimationBehaviorBaseFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDAnimationBehaviorBaseFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDAnimationBehaviorBaseFactory__initFields(this);
}
GDAnimationBehaviorBaseFactory__new_0 :: proc() -> i64 {
    if GDAnimationBehaviorBaseFactory__sinit != 1 { GDAnimationBehaviorBaseFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDAnimationBehaviorBaseFactory, jsize_GDAnimationBehaviorBaseFactory);
    GDAnimationBehaviorBaseFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDAnimationBehaviorBaseFactory__s_getInstance_0 :: proc() -> i64 {
    if GDAnimationBehaviorBaseFactory__sinit != 1 { GDAnimationBehaviorBaseFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDAnimationBehaviorBaseFactory__sget_instance(), jfm); }
    return 0;
}
GDAnimationBehaviorBaseFactory__m_create_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDAnimationBehaviorBase__s_getInstance_0(), jfm); }
    return 0;
}

