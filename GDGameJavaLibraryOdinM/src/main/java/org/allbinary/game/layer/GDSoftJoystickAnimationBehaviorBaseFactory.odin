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

// jclass GDSoftJoystickAnimationBehaviorBaseFactory extends GDAnimationBehaviorBaseFactory
GDSoftJoystickAnimationBehaviorBaseFactory__sinit: i64 = 0;
GDSoftJoystickAnimationBehaviorBaseFactory__sv_instance: i64 = 0;
GDSoftJoystickAnimationBehaviorBaseFactory__sget_instance :: proc() -> i64 { if GDSoftJoystickAnimationBehaviorBaseFactory__sinit != 1 { GDSoftJoystickAnimationBehaviorBaseFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDSoftJoystickAnimationBehaviorBaseFactory__sv_instance); }
GDSoftJoystickAnimationBehaviorBaseFactory__sset_instance :: proc(v: i64) -> i64 { if GDSoftJoystickAnimationBehaviorBaseFactory__sinit != 1 { GDSoftJoystickAnimationBehaviorBaseFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDSoftJoystickAnimationBehaviorBaseFactory__sv_instance, v); return v; }
GDSoftJoystickAnimationBehaviorBaseFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDSoftJoystickAnimationBehaviorBaseFactory__sv_instance, GDSoftJoystickAnimationBehaviorBaseFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDSoftJoystickAnimationBehaviorBaseFactory__clinit :: proc() -> i64 {
    if GDSoftJoystickAnimationBehaviorBaseFactory__sinit != 0 { return jr_classInitAgain(GDSoftJoystickAnimationBehaviorBaseFactory__sinit, "org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory"); }
    GDSoftJoystickAnimationBehaviorBaseFactory__sinit = 1;
    GDAnimationBehaviorBaseFactory__clinit();
    if jexc != 0 { GDSoftJoystickAnimationBehaviorBaseFactory__sinit = 2; return 0; }
    GDSoftJoystickAnimationBehaviorBaseFactory__sbody();
    if jexc != 0 { GDSoftJoystickAnimationBehaviorBaseFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDSoftJoystickAnimationBehaviorBaseFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSoftJoystickAnimationBehaviorBaseFactory__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBaseFactory__init_0(this);
    if jexc != 0 { return 0; }
    return GDSoftJoystickAnimationBehaviorBaseFactory__initFields(this);
}
GDSoftJoystickAnimationBehaviorBaseFactory__new_0 :: proc() -> i64 {
    if GDSoftJoystickAnimationBehaviorBaseFactory__sinit != 1 { GDSoftJoystickAnimationBehaviorBaseFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSoftJoystickAnimationBehaviorBaseFactory, jsize_GDSoftJoystickAnimationBehaviorBaseFactory);
    GDSoftJoystickAnimationBehaviorBaseFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSoftJoystickAnimationBehaviorBaseFactory__s_getInstance_0 :: proc() -> i64 {
    if GDSoftJoystickAnimationBehaviorBaseFactory__sinit != 1 { GDSoftJoystickAnimationBehaviorBaseFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDSoftJoystickAnimationBehaviorBaseFactory__sget_instance(), jfm); }
    return 0;
}
GDSoftJoystickAnimationBehaviorBaseFactory__m_create_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDSoftJoystickAnimationBehavior__new_0(), jfm); }
    return 0;
}

