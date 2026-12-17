/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.sprite

// jclass GDSpriteExtension extends Object
GDSpriteExtension__sinit: i64 = 0;
GDSpriteExtension__clinit :: proc() -> i64 {
    if GDSpriteExtension__sinit != 0 { return 0; }
    GDSpriteExtension__sinit = 1;
    Object__clinit();
    return 0;
}
GDSpriteExtension__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDSpriteExtension__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDSpriteExtension__initFields(this);
}
GDSpriteExtension__new_0 :: proc() -> i64 {
    GDSpriteExtension__clinit();
    this := jnew(jcid_GDSpriteExtension, jsize_GDSpriteExtension);
    GDSpriteExtension__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

