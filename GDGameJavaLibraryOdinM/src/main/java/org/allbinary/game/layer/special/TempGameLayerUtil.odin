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
// jpackage org.allbinary.game.layer.special
// jimport org.allbinary.game.layer.CollidableCompositeLayer

// jclass TempGameLayerUtil extends Object
// jfield TempGameLayerUtil gameLayerArray
TempGameLayerUtil__sinit: i64 = 0;
TempGameLayerUtil__sv_instance: i64 = 0;
TempGameLayerUtil__sget_instance :: proc() -> i64 { TempGameLayerUtil__clinit(); return TempGameLayerUtil__sv_instance; }
TempGameLayerUtil__sset_instance :: proc(v: i64) -> i64 { TempGameLayerUtil__clinit(); TempGameLayerUtil__sv_instance = v; return v; }
TempGameLayerUtil__clinit :: proc() -> i64 {
    if TempGameLayerUtil__sinit != 0 { return 0; }
    TempGameLayerUtil__sinit = 1;
    Object__clinit();
    TempGameLayerUtil__sv_instance = TempGameLayerUtil__new_0();
    return 0;
}
TempGameLayerUtil__initFields :: proc(this: i64) -> i64 {
    TempGameLayerUtil__uset_gameLayerArray(this, jr_newArray(5));
    if jexc != 0 { return 0; }
    return 0;
}
TempGameLayerUtil__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return TempGameLayerUtil__initFields(this);
}
TempGameLayerUtil__new_0 :: proc() -> i64 {
    TempGameLayerUtil__clinit();
    this := jnew(jcid_TempGameLayerUtil, jsize_TempGameLayerUtil);
    TempGameLayerUtil__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
TempGameLayerUtil__s_getInstance_0 :: proc() -> i64 {
    TempGameLayerUtil__clinit();
        { return TempGameLayerUtil__sget_instance(); }
    return 0;
}
TempGameLayerUtil__m_clear_0 :: proc(this: i64) -> i64 {
        if true {
            l_index: i64 = 0;
            jfirst_N65800 := true;
            for {
                if !jfirst_N65800 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N65800 = false;
                if !jt(jb(l_index < 5)) { break; }
            jr_aset(TempGameLayerUtil__uget_gameLayerArray(this), l_index, 0);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
TempGameLayerUtil__m_clear2_0 :: proc(this: i64) -> i64 {
        jm_clear_0(this);
        if jexc != 0 { return 0; }
    return 0;
}

