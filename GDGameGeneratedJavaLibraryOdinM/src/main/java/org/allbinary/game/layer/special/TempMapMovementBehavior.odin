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
// jpackage org.allbinary.game.layer.special

// jclass TempMapMovementBehavior extends TempMovementBehavior
TempMapMovementBehavior__sinit: i64 = 0;
TempMapMovementBehavior__sv_instance: i64 = 0;
TempMapMovementBehavior__sget_instance :: proc() -> i64 { if TempMapMovementBehavior__sinit != 1 { TempMapMovementBehavior__clinit(); if jexc != 0 { return 0; } } return jr_hold(TempMapMovementBehavior__sv_instance); }
TempMapMovementBehavior__sset_instance :: proc(v: i64) -> i64 { if TempMapMovementBehavior__sinit != 1 { TempMapMovementBehavior__clinit(); if jexc != 0 { return 0; } } jr_sset(&TempMapMovementBehavior__sv_instance, v); return v; }
TempMapMovementBehavior__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&TempMapMovementBehavior__sv_instance, TempMapMovementBehavior__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
TempMapMovementBehavior__clinit :: proc() -> i64 {
    if TempMapMovementBehavior__sinit != 0 { return jr_classInitAgain(TempMapMovementBehavior__sinit, "org.allbinary.game.layer.special.TempMapMovementBehavior"); }
    TempMapMovementBehavior__sinit = 1;
    TempMovementBehavior__clinit();
    if jexc != 0 { TempMapMovementBehavior__sinit = 2; return 0; }
    TempMapMovementBehavior__sbody();
    if jexc != 0 { TempMapMovementBehavior__sinit = 2; jr_classInitFailed(); }
    return 0;
}
TempMapMovementBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
TempMapMovementBehavior__init_0 :: proc(this: i64) -> i64 {
    TempMovementBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return TempMapMovementBehavior__initFields(this);
}
TempMapMovementBehavior__new_0 :: proc() -> i64 {
    if TempMapMovementBehavior__sinit != 1 { TempMapMovementBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_TempMapMovementBehavior, jsize_TempMapMovementBehavior);
    TempMapMovementBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
TempMapMovementBehavior__s_getInstance_0 :: proc() -> i64 {
    if TempMapMovementBehavior__sinit != 1 { TempMapMovementBehavior__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(TempMapMovementBehavior__sget_instance(), jfm); }
    return 0;
}

