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
// jpackage org.allbinary.game.init
// jimport org.allbinary.game.resource.ResourceInitialization

// jclass GDGameStaticInitializer extends CommonGameInitialization
GDGameStaticInitializer__sinit: i64 = 0;
GDGameStaticInitializer__clinit :: proc() -> i64 {
    if GDGameStaticInitializer__sinit != 0 { return jr_classInitAgain(GDGameStaticInitializer__sinit, "org.allbinary.game.init.GDGameStaticInitializer"); }
    GDGameStaticInitializer__sinit = 1;
    CommonGameInitialization__clinit();
    if jexc != 0 { GDGameStaticInitializer__sinit = 2; }
    return 0;
}
GDGameStaticInitializer__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGameStaticInitializer__init_2 :: proc(this: i64, p_resourceInitializationArray: i64, p_portion: i64) -> i64 {
    l_resourceInitializationArray: i64 = p_resourceInitializationArray;
    l_portion: i64 = p_portion;
    jfm := jr_enter();
        CommonGameInitialization__init_2(this, l_resourceInitializationArray, l_portion);
        if jexc != 0 { return 0; }
        GDGameStaticInitializer__initFields(this);
        jr_tpop(jfm);
    return 0;
}
GDGameStaticInitializer__new_2 :: proc(p_resourceInitializationArray: i64, p_portion: i64) -> i64 {
    if GDGameStaticInitializer__sinit != 1 { GDGameStaticInitializer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameStaticInitializer, jsize_GDGameStaticInitializer);
    GDGameStaticInitializer__init_2(this, p_resourceInitializationArray, p_portion);
    if jexc != 0 { return 0; }
    return this;
}
GDGameStaticInitializer__m_initGame_0 :: proc(this: i64) -> i64 {
    return 0;
}

