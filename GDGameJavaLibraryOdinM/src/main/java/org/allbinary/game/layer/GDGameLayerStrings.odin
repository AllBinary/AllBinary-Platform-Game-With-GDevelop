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
// jpackage org.allbinary.game.layer

// jclass GDGameLayerStrings extends Object
// jfield GDGameLayerStrings ADD_FORCE_AL LENGTH MULTIPLE_TIMES
// jref GDGameLayerStrings ADD_FORCE_AL LENGTH MULTIPLE_TIMES
GDGameLayerStrings__sinit: i64 = 0;
GDGameLayerStrings__sv_instance: i64 = 0;
GDGameLayerStrings__sget_instance :: proc() -> i64 { if GDGameLayerStrings__sinit != 1 { GDGameLayerStrings__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameLayerStrings__sv_instance); }
GDGameLayerStrings__sset_instance :: proc(v: i64) -> i64 { if GDGameLayerStrings__sinit != 1 { GDGameLayerStrings__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameLayerStrings__sv_instance, v); return v; }
GDGameLayerStrings__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDGameLayerStrings__sv_instance, GDGameLayerStrings__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameLayerStrings__clinit :: proc() -> i64 {
    if GDGameLayerStrings__sinit != 0 { return jr_classInitAgain(GDGameLayerStrings__sinit, "org.allbinary.game.layer.GDGameLayerStrings"); }
    GDGameLayerStrings__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGameLayerStrings__sinit = 2; return 0; }
    GDGameLayerStrings__sbody();
    if jexc != 0 { GDGameLayerStrings__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGameLayerStrings__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGameLayerStrings__uset_ADD_FORCE_AL(this, jr_str("AddForceUsingPolarCoordinates"));
    jr_tpop(jfm);
    GDGameLayerStrings__uset_LENGTH(this, jr_str("length: "));
    jr_tpop(jfm);
    GDGameLayerStrings__uset_MULTIPLE_TIMES(this, jr_str("Attempting to add to cache more than 1 time: "));
    jr_tpop(jfm);
    return 0;
}
GDGameLayerStrings__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameLayerStrings__initFields(this);
}
GDGameLayerStrings__new_0 :: proc() -> i64 {
    if GDGameLayerStrings__sinit != 1 { GDGameLayerStrings__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameLayerStrings, jsize_GDGameLayerStrings);
    GDGameLayerStrings__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameLayerStrings__s_getInstance_0 :: proc() -> i64 {
    if GDGameLayerStrings__sinit != 1 { GDGameLayerStrings__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDGameLayerStrings__sget_instance(), jfm); }
    return 0;
}

