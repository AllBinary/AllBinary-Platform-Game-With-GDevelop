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

// jclass GDSingleAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory
GDSingleAnimationBehaviorFactory__sinit: i64 = 0;
GDSingleAnimationBehaviorFactory__sv_instance: i64 = 0;
GDSingleAnimationBehaviorFactory__sget_instance :: proc() -> i64 { if GDSingleAnimationBehaviorFactory__sinit != 1 { GDSingleAnimationBehaviorFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDSingleAnimationBehaviorFactory__sv_instance); }
GDSingleAnimationBehaviorFactory__sset_instance :: proc(v: i64) -> i64 { if GDSingleAnimationBehaviorFactory__sinit != 1 { GDSingleAnimationBehaviorFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDSingleAnimationBehaviorFactory__sv_instance, v); return v; }
GDSingleAnimationBehaviorFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDSingleAnimationBehaviorFactory__sv_instance, GDSingleAnimationBehaviorFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDSingleAnimationBehaviorFactory__clinit :: proc() -> i64 {
    if GDSingleAnimationBehaviorFactory__sinit != 0 { return jr_classInitAgain(GDSingleAnimationBehaviorFactory__sinit, "org.allbinary.game.layer.GDSingleAnimationBehaviorFactory"); }
    GDSingleAnimationBehaviorFactory__sinit = 1;
    GDAnimationBehaviorBaseFactory__clinit();
    if jexc != 0 { GDSingleAnimationBehaviorFactory__sinit = 2; return 0; }
    GDSingleAnimationBehaviorFactory__sbody();
    if jexc != 0 { GDSingleAnimationBehaviorFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDSingleAnimationBehaviorFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSingleAnimationBehaviorFactory__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBaseFactory__init_0(this);
    if jexc != 0 { return 0; }
    return GDSingleAnimationBehaviorFactory__initFields(this);
}
GDSingleAnimationBehaviorFactory__new_0 :: proc() -> i64 {
    if GDSingleAnimationBehaviorFactory__sinit != 1 { GDSingleAnimationBehaviorFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSingleAnimationBehaviorFactory, jsize_GDSingleAnimationBehaviorFactory);
    GDSingleAnimationBehaviorFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSingleAnimationBehaviorFactory__s_getInstance_0 :: proc() -> i64 {
    if GDSingleAnimationBehaviorFactory__sinit != 1 { GDSingleAnimationBehaviorFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDSingleAnimationBehaviorFactory__sget_instance(), jfm); }
    return 0;
}
GDSingleAnimationBehaviorFactory__m_create_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDSingleAnimationBehavior__new_0(), jfm); }
    return 0;
}

