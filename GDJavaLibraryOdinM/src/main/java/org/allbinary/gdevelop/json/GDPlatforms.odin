/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json

// jclass GDPlatforms extends Object
GDPlatforms__sinit: i64 = 0;
GDPlatforms__clinit :: proc() -> i64 {
    if GDPlatforms__sinit != 0 { return 0; }
    GDPlatforms__sinit = 1;
    Object__clinit();
    return 0;
}
GDPlatforms__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDPlatforms__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPlatforms__initFields(this);
}
GDPlatforms__new_0 :: proc() -> i64 {
    GDPlatforms__clinit();
    this := jnew(jcid_GDPlatforms, jsize_GDPlatforms);
    GDPlatforms__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

