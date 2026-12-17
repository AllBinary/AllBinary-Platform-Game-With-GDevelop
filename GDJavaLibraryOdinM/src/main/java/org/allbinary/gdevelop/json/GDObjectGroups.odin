/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json

// jclass GDObjectGroups extends Object
GDObjectGroups__sinit: i64 = 0;
GDObjectGroups__clinit :: proc() -> i64 {
    if GDObjectGroups__sinit != 0 { return 0; }
    GDObjectGroups__sinit = 1;
    Object__clinit();
    return 0;
}
GDObjectGroups__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDObjectGroups__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDObjectGroups__initFields(this);
}
GDObjectGroups__new_0 :: proc() -> i64 {
    GDObjectGroups__clinit();
    this := jnew(jcid_GDObjectGroups, jsize_GDObjectGroups);
    GDObjectGroups__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

