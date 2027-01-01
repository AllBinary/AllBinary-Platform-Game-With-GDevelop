/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// jpackage org.allbinary.game.layout
// jimport org.allbinary.logic.string.StringMaker

// jclass BaseGDNodeStats extends Object
BaseGDNodeStats__sinit: i64 = 0;
BaseGDNodeStats__clinit :: proc() -> i64 {
    if BaseGDNodeStats__sinit != 0 { return jr_classInitAgain(BaseGDNodeStats__sinit, "org.allbinary.game.layout.BaseGDNodeStats"); }
    BaseGDNodeStats__sinit = 1;
    Object__clinit();
    if jexc != 0 { BaseGDNodeStats__sinit = 2; }
    return 0;
}
BaseGDNodeStats__initFields :: proc(this: i64) -> i64 {
    return 0;
}
BaseGDNodeStats__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return BaseGDNodeStats__initFields(this);
}
BaseGDNodeStats__new_0 :: proc() -> i64 {
    if BaseGDNodeStats__sinit != 1 { BaseGDNodeStats__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_BaseGDNodeStats, jsize_BaseGDNodeStats);
    BaseGDNodeStats__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
BaseGDNodeStats__m_reset_0 :: proc(this: i64) -> i64 {
    return 0;
}
BaseGDNodeStats__m_push_2 :: proc(this: i64, p_index: i64, p_name: i64) -> i64 {
    l_index: i64 = p_index;
    l_name: i64 = p_name;
    return 0;
}
BaseGDNodeStats__m_log_2 :: proc(this: i64, p_stringBuilder: i64, p_anyType: i64) -> i64 {
    l_stringBuilder: i64 = p_stringBuilder;
    l_anyType: i64 = p_anyType;
    return 0;
}

