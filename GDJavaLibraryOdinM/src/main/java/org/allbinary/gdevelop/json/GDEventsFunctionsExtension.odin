/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json

// jclass GDEventsFunctionsExtension extends Object
GDEventsFunctionsExtension__sinit: i64 = 0;
GDEventsFunctionsExtension__clinit :: proc() -> i64 {
    if GDEventsFunctionsExtension__sinit != 0 { return 0; }
    GDEventsFunctionsExtension__sinit = 1;
    Object__clinit();
    return 0;
}
GDEventsFunctionsExtension__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDEventsFunctionsExtension__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDEventsFunctionsExtension__initFields(this);
}
GDEventsFunctionsExtension__new_0 :: proc() -> i64 {
    GDEventsFunctionsExtension__clinit();
    this := jnew(jcid_GDEventsFunctionsExtension, jsize_GDEventsFunctionsExtension);
    GDEventsFunctionsExtension__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

