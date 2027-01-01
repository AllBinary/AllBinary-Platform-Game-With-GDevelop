/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// jpackage org.allbinary.media.audio
// jimport org.allbinary.media.audio.SoundsFactoryInterface

// jclass GDGameSoundsFactory extends Object
GDGameSoundsFactory__sinit: i64 = 0;
GDGameSoundsFactory__sv_STATIC: i64 = 0;
GDGameSoundsFactory__sget_STATIC :: proc() -> i64 { if GDGameSoundsFactory__sinit != 1 { GDGameSoundsFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameSoundsFactory__sv_STATIC); }
GDGameSoundsFactory__sset_STATIC :: proc(v: i64) -> i64 { if GDGameSoundsFactory__sinit != 1 { GDGameSoundsFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameSoundsFactory__sv_STATIC, v); return v; }
GDGameSoundsFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDGameSoundsFactory__sv_STATIC, GDGameSounds__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameSoundsFactory__clinit :: proc() -> i64 {
    if GDGameSoundsFactory__sinit != 0 { return jr_classInitAgain(GDGameSoundsFactory__sinit, "org.allbinary.media.audio.GDGameSoundsFactory"); }
    GDGameSoundsFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGameSoundsFactory__sinit = 2; return 0; }
    GDGameSoundsFactory__sbody();
    if jexc != 0 { GDGameSoundsFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGameSoundsFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameSoundsFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameSoundsFactory__initFields(this);
}
GDGameSoundsFactory__new_0 :: proc() -> i64 {
    if GDGameSoundsFactory__sinit != 1 { GDGameSoundsFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameSoundsFactory, jsize_GDGameSoundsFactory);
    GDGameSoundsFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameSoundsFactory__s_getInstance_0 :: proc() -> i64 {
    if GDGameSoundsFactory__sinit != 1 { GDGameSoundsFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDGameSoundsFactory__sget_STATIC(), jfm); }
    return 0;
}

