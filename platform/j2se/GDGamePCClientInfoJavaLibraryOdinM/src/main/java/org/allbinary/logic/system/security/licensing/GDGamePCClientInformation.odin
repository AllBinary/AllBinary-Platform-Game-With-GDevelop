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
// jpackage org.allbinary.logic.system.security.licensing
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.game.canvas.GDGameSoftwareInfo

// jclass GDGamePCClientInformation extends AbeClientInformation
GDGamePCClientInformation__sinit: i64 = 0;
GDGamePCClientInformation__sv_instance: i64 = 0;
GDGamePCClientInformation__sget_instance :: proc() -> i64 { if GDGamePCClientInformation__sinit != 1 { GDGamePCClientInformation__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGamePCClientInformation__sv_instance); }
GDGamePCClientInformation__sset_instance :: proc(v: i64) -> i64 { if GDGamePCClientInformation__sinit != 1 { GDGamePCClientInformation__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGamePCClientInformation__sv_instance, v); return v; }
GDGamePCClientInformation__sv_PC_DESC: i64 = 0;
GDGamePCClientInformation__sget_PC_DESC :: proc() -> i64 { return jr_str("PC"); }
GDGamePCClientInformation__sset_PC_DESC :: proc(v: i64) -> i64 { if GDGamePCClientInformation__sinit != 1 { GDGamePCClientInformation__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGamePCClientInformation__sv_PC_DESC, v); return v; }
GDGamePCClientInformation__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDGamePCClientInformation__sv_instance, GDGamePCClientInformation__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDGamePCClientInformation__sv_PC_DESC, jr_str("PC"));
    jr_tpop(jfm);
    return 0;
}
GDGamePCClientInformation__clinit :: proc() -> i64 {
    if GDGamePCClientInformation__sinit != 0 { return jr_classInitAgain(GDGamePCClientInformation__sinit, "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation"); }
    GDGamePCClientInformation__sinit = 1;
    AbeClientInformation__clinit();
    if jexc != 0 { GDGamePCClientInformation__sinit = 2; return 0; }
    GDGamePCClientInformation__sbody();
    if jexc != 0 { GDGamePCClientInformation__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGamePCClientInformation__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGamePCClientInformation__init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        AbeClientInformation__init_4(this, jr_concat((jx(jm_getName_0((jx(GDGameSoftwareInfo__s_getInstance_0()) or_break jbody))) or_break jbody), GDGamePCClientInformation__sget_PC_DESC()), (jx(jm_getVersion_0((jx(GDGameSoftwareInfo__s_getInstance_0()) or_break jbody))) or_break jbody), jr_concat(jr_concat(jr_concat((jx(jm_getName_0((jx(GDGameSoftwareInfo__s_getInstance_0()) or_break jbody))) or_break jbody), GDGamePCClientInformation__sget_PC_DESC()), (jx(jgetf_SPACE(CommonSeps__s_getInstance_0())) or_break jbody)), (jx(jm_getVersion_0((jx(GDGameSoftwareInfo__s_getInstance_0()) or_break jbody))) or_break jbody)), (jx(jm_toShortString_0((jx(GDGameSoftwareInfo__s_getInstance_0()) or_break jbody))) or_break jbody));
        if jexc != 0 { return 0; }
        GDGamePCClientInformation__initFields(this);
        jr_tpop(jfm);
    }
    return 0;
}
GDGamePCClientInformation__new_0 :: proc() -> i64 {
    if GDGamePCClientInformation__sinit != 1 { GDGamePCClientInformation__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGamePCClientInformation, jsize_GDGamePCClientInformation);
    GDGamePCClientInformation__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

