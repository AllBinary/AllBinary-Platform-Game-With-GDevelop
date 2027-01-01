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
// jpackage org.allbinary.game.layout

// jclass GDObjectStrings extends Object
// jfield GDObjectStrings GDOBJECT NAME GD_GAME_LAYER_WAS_NULL CALLING_GDNODE
// jref GDObjectStrings GDOBJECT NAME GD_GAME_LAYER_WAS_NULL CALLING_GDNODE
GDObjectStrings__sinit: i64 = 0;
GDObjectStrings__sv_instance: i64 = 0;
GDObjectStrings__sget_instance :: proc() -> i64 { if GDObjectStrings__sinit != 1 { GDObjectStrings__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDObjectStrings__sv_instance); }
GDObjectStrings__sset_instance :: proc(v: i64) -> i64 { if GDObjectStrings__sinit != 1 { GDObjectStrings__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDObjectStrings__sv_instance, v); return v; }
GDObjectStrings__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDObjectStrings__sv_instance, GDObjectStrings__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDObjectStrings__clinit :: proc() -> i64 {
    if GDObjectStrings__sinit != 0 { return jr_classInitAgain(GDObjectStrings__sinit, "org.allbinary.game.layout.GDObjectStrings"); }
    GDObjectStrings__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDObjectStrings__sinit = 2; return 0; }
    GDObjectStrings__sbody();
    if jexc != 0 { GDObjectStrings__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDObjectStrings__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDObjectStrings__uset_GDOBJECT(this, jr_str("GDObject"));
    jr_tpop(jfm);
    GDObjectStrings__uset_NAME(this, jr_str("name"));
    jr_tpop(jfm);
    GDObjectStrings__uset_GD_GAME_LAYER_WAS_NULL(this, jr_str("GDGameLayer was null"));
    jr_tpop(jfm);
    GDObjectStrings__uset_CALLING_GDNODE(this, jr_str(" calling GDNode: "));
    jr_tpop(jfm);
    return 0;
}
GDObjectStrings__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDObjectStrings__initFields(this);
}
GDObjectStrings__new_0 :: proc() -> i64 {
    if GDObjectStrings__sinit != 1 { GDObjectStrings__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDObjectStrings, jsize_GDObjectStrings);
    GDObjectStrings__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDObjectStrings__s_getInstance_0 :: proc() -> i64 {
    if GDObjectStrings__sinit != 1 { GDObjectStrings__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDObjectStrings__sget_instance(), jfm); }
    return 0;
}

