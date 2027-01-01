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

// jclass GDGameClientInformationInterfaceFactory extends ClientInformationFactory
GDGameClientInformationInterfaceFactory__sinit: i64 = 0;
GDGameClientInformationInterfaceFactory__sv_instance: i64 = 0;
GDGameClientInformationInterfaceFactory__sget_instance :: proc() -> i64 { if GDGameClientInformationInterfaceFactory__sinit != 1 { GDGameClientInformationInterfaceFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameClientInformationInterfaceFactory__sv_instance); }
GDGameClientInformationInterfaceFactory__sset_instance :: proc(v: i64) -> i64 { if GDGameClientInformationInterfaceFactory__sinit != 1 { GDGameClientInformationInterfaceFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameClientInformationInterfaceFactory__sv_instance, v); return v; }
GDGameClientInformationInterfaceFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDGameClientInformationInterfaceFactory__sv_instance, GDGameClientInformationInterfaceFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameClientInformationInterfaceFactory__clinit :: proc() -> i64 {
    if GDGameClientInformationInterfaceFactory__sinit != 0 { return jr_classInitAgain(GDGameClientInformationInterfaceFactory__sinit, "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory"); }
    GDGameClientInformationInterfaceFactory__sinit = 1;
    ClientInformationFactory__clinit();
    if jexc != 0 { GDGameClientInformationInterfaceFactory__sinit = 2; return 0; }
    GDGameClientInformationInterfaceFactory__sbody();
    if jexc != 0 { GDGameClientInformationInterfaceFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGameClientInformationInterfaceFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameClientInformationInterfaceFactory__init_0 :: proc(this: i64) -> i64 {
    ClientInformationFactory__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameClientInformationInterfaceFactory__initFields(this);
}
GDGameClientInformationInterfaceFactory__new_0 :: proc() -> i64 {
    if GDGameClientInformationInterfaceFactory__sinit != 1 { GDGameClientInformationInterfaceFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameClientInformationInterfaceFactory, jsize_GDGameClientInformationInterfaceFactory);
    GDGameClientInformationInterfaceFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameClientInformationInterfaceFactory__s_getFactoryInstance_0 :: proc() -> i64 {
    if GDGameClientInformationInterfaceFactory__sinit != 1 { GDGameClientInformationInterfaceFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDGameClientInformationInterfaceFactory__sget_instance(), jfm); }
    return 0;
}
GDGameClientInformationInterfaceFactory__m_getInstance_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGamePCClientInformation__sget_instance(), jfm); }
    return 0;
}

