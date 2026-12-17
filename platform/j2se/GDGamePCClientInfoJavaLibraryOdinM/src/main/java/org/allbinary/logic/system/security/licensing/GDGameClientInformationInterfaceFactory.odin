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
GDGameClientInformationInterfaceFactory__sget_instance :: proc() -> i64 { GDGameClientInformationInterfaceFactory__clinit(); return GDGameClientInformationInterfaceFactory__sv_instance; }
GDGameClientInformationInterfaceFactory__sset_instance :: proc(v: i64) -> i64 { GDGameClientInformationInterfaceFactory__clinit(); GDGameClientInformationInterfaceFactory__sv_instance = v; return v; }
GDGameClientInformationInterfaceFactory__clinit :: proc() -> i64 {
    if GDGameClientInformationInterfaceFactory__sinit != 0 { return 0; }
    GDGameClientInformationInterfaceFactory__sinit = 1;
    ClientInformationFactory__clinit();
    GDGameClientInformationInterfaceFactory__sv_instance = GDGameClientInformationInterfaceFactory__new_0();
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
    GDGameClientInformationInterfaceFactory__clinit();
    this := jnew(jcid_GDGameClientInformationInterfaceFactory, jsize_GDGameClientInformationInterfaceFactory);
    GDGameClientInformationInterfaceFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameClientInformationInterfaceFactory__s_getFactoryInstance_0 :: proc() -> i64 {
    GDGameClientInformationInterfaceFactory__clinit();
        { return GDGameClientInformationInterfaceFactory__sget_instance(); }
    return 0;
}
GDGameClientInformationInterfaceFactory__m_getInstance_0 :: proc(this: i64) -> i64 {
        { return GDGamePCClientInformation__sget_instance(); }
    return 0;
}

