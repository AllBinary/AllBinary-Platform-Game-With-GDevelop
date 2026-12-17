/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json

// jclass GDExternalEvents extends Object
GDExternalEvents__sinit: i64 = 0;
GDExternalEvents__clinit :: proc() -> i64 {
    if GDExternalEvents__sinit != 0 { return 0; }
    GDExternalEvents__sinit = 1;
    Object__clinit();
    return 0;
}
GDExternalEvents__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDExternalEvents__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDExternalEvents__initFields(this);
}
GDExternalEvents__new_0 :: proc() -> i64 {
    GDExternalEvents__clinit();
    this := jnew(jcid_GDExternalEvents, jsize_GDExternalEvents);
    GDExternalEvents__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

