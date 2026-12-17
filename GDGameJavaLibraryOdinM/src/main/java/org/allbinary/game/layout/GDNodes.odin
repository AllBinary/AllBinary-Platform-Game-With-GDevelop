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
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.thread.NullRunnable
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDNodes extends Object
// jfield GDNodes runnableList
GDNodes__sinit: i64 = 0;
GDNodes__clinit :: proc() -> i64 {
    if GDNodes__sinit != 0 { return 0; }
    GDNodes__sinit = 1;
    Object__clinit();
    return 0;
}
GDNodes__initFields :: proc(this: i64) -> i64 {
    GDNodes__uset_runnableList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDNodes__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDNodes__initFields(this);
}
GDNodes__new_0 :: proc() -> i64 {
    GDNodes__clinit();
    this := jnew(jcid_GDNodes, jsize_GDNodes);
    GDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDNodes__m_process_0 :: proc(this: i64) -> i64 {
        l_gdNode: i64 = 0;
        l_size2: i64 = jm_size_0(GDNodes__uget_runnableList(this));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N65886 := true;
            for {
                if !jfirst_N65886 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N65886 = false;
                if !jt(jb(l_index < l_size2)) { break; }
            l_gdNode = jm_get_1(GDNodes__uget_runnableList(this), l_index);
            if jexc != 0 { break; }
            jm_run_0(jgetf_currentRunnable(l_gdNode));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDNodes__m_clear_0 :: proc(this: i64) -> i64 {
        l_gdNode: i64 = 0;
        l_size2: i64 = jm_size_0(GDNodes__uget_runnableList(this));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66152 := true;
            for {
                if !jfirst_N66152 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66152 = false;
                if !jt(jb(l_index < l_size2)) { break; }
            l_gdNode = jm_get_1(GDNodes__uget_runnableList(this), l_index);
            if jexc != 0 { break; }
            jsetf_currentRunnable(l_gdNode, NullRunnable__s_getInstance_0());
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}

