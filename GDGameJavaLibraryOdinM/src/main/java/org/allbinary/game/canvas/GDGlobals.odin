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
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.game.identification.GroupFactory
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.util.ArrayUtil

// jclass GDGlobals extends Object
// jfield GDGlobals nullUtil arrayUtil groupFactory commonStrings
GDGlobals__sinit: i64 = 0;
GDGlobals__clinit :: proc() -> i64 {
    if GDGlobals__sinit != 0 { return 0; }
    GDGlobals__sinit = 1;
    Object__clinit();
    return 0;
}
GDGlobals__initFields :: proc(this: i64) -> i64 {
    GDGlobals__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobals__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobals__uset_groupFactory(this, GroupFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobals__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGlobals__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDGlobals__initFields(this);
}
GDGlobals__new_0 :: proc() -> i64 {
    GDGlobals__clinit();
    this := jnew(jcid_GDGlobals, jsize_GDGlobals);
    GDGlobals__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

