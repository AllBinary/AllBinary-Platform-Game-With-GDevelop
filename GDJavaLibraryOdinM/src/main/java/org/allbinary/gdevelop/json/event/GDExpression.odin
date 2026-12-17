/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.gdevelop.json.event

// jclass GDExpression extends Object
// jfield GDExpression plainString
GDExpression__sinit: i64 = 0;
GDExpression__clinit :: proc() -> i64 {
    if GDExpression__sinit != 0 { return 0; }
    GDExpression__sinit = 1;
    Object__clinit();
    return 0;
}
GDExpression__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDExpression__init_1 :: proc(this: i64, p_plainString: i64) -> i64 {
    l_plainString: i64 = p_plainString;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDExpression__initFields(this);
        GDExpression__uset_plainString(this, l_plainString);
    return 0;
}
GDExpression__new_1 :: proc(p_plainString: i64) -> i64 {
    GDExpression__clinit();
    this := jnew(jcid_GDExpression, jsize_GDExpression);
    GDExpression__init_1(this, p_plainString);
    if jexc != 0 { return 0; }
    return this;
}
GDExpression__m_toString_0 :: proc(this: i64) -> i64 {
        { return GDExpression__uget_plainString(this); }
    return 0;
}

