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

// jclass GDIndividualAnimationBehaviorFactory extends GDAnimationBehaviorBaseFactory
GDIndividualAnimationBehaviorFactory__sinit: i64 = 0;
GDIndividualAnimationBehaviorFactory__sv_instance: i64 = 0;
GDIndividualAnimationBehaviorFactory__sget_instance :: proc() -> i64 { if GDIndividualAnimationBehaviorFactory__sinit != 1 { GDIndividualAnimationBehaviorFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDIndividualAnimationBehaviorFactory__sv_instance); }
GDIndividualAnimationBehaviorFactory__sset_instance :: proc(v: i64) -> i64 { if GDIndividualAnimationBehaviorFactory__sinit != 1 { GDIndividualAnimationBehaviorFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDIndividualAnimationBehaviorFactory__sv_instance, v); return v; }
GDIndividualAnimationBehaviorFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDIndividualAnimationBehaviorFactory__sv_instance, GDIndividualAnimationBehaviorFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDIndividualAnimationBehaviorFactory__clinit :: proc() -> i64 {
    if GDIndividualAnimationBehaviorFactory__sinit != 0 { return jr_classInitAgain(GDIndividualAnimationBehaviorFactory__sinit, "org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory"); }
    GDIndividualAnimationBehaviorFactory__sinit = 1;
    GDAnimationBehaviorBaseFactory__clinit();
    if jexc != 0 { GDIndividualAnimationBehaviorFactory__sinit = 2; return 0; }
    GDIndividualAnimationBehaviorFactory__sbody();
    if jexc != 0 { GDIndividualAnimationBehaviorFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDIndividualAnimationBehaviorFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDIndividualAnimationBehaviorFactory__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBaseFactory__init_0(this);
    if jexc != 0 { return 0; }
    return GDIndividualAnimationBehaviorFactory__initFields(this);
}
GDIndividualAnimationBehaviorFactory__new_0 :: proc() -> i64 {
    if GDIndividualAnimationBehaviorFactory__sinit != 1 { GDIndividualAnimationBehaviorFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDIndividualAnimationBehaviorFactory, jsize_GDIndividualAnimationBehaviorFactory);
    GDIndividualAnimationBehaviorFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDIndividualAnimationBehaviorFactory__s_getInstance_0 :: proc() -> i64 {
    if GDIndividualAnimationBehaviorFactory__sinit != 1 { GDIndividualAnimationBehaviorFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDIndividualAnimationBehaviorFactory__sget_instance(), jfm); }
    return 0;
}
GDIndividualAnimationBehaviorFactory__m_create_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDIndividualAnimationBehavior__new_0(), jfm); }
    return 0;
}

