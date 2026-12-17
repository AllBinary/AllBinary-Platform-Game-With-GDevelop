/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.extensions.builtin.metadata
// jimport org.allbinary.logic.string.StringUtil

// jclass GDExtraInformation extends Object
// jfield GDExtraInformation type
GDExtraInformation__sinit: i64 = 0;
GDExtraInformation__clinit :: proc() -> i64 {
    if GDExtraInformation__sinit != 0 { return 0; }
    GDExtraInformation__sinit = 1;
    Object__clinit();
    return 0;
}
GDExtraInformation__initFields :: proc(this: i64) -> i64 {
    GDExtraInformation__uset_type(this, jgetf_NULL_STRING(StringUtil__s_getInstance_0()));
    if jexc != 0 { return 0; }
    return 0;
}
GDExtraInformation__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDExtraInformation__initFields(this);
}
GDExtraInformation__new_0 :: proc() -> i64 {
    GDExtraInformation__clinit();
    this := jnew(jcid_GDExtraInformation, jsize_GDExtraInformation);
    GDExtraInformation__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDExtraInformation__m_setManipulatedType_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
        GDExtraInformation__uset_type(this, l_type);
    return 0;
}

