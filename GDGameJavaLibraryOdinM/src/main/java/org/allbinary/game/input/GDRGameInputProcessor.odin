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
// jpackage org.allbinary.game.input
// jimport org.allbinary.game.input.event.GameKeyEvent
// jimport org.allbinary.layer.AllBinaryLayerManager

// jclass GDRGameInputProcessor extends GameInputProcessor
// jfield GDRGameInputProcessor releasedGameInputProcessor
// jref GDRGameInputProcessor releasedGameInputProcessor
GDRGameInputProcessor__sinit: i64 = 0;
GDRGameInputProcessor__clinit :: proc() -> i64 {
    if GDRGameInputProcessor__sinit != 0 { return jr_classInitAgain(GDRGameInputProcessor__sinit, "org.allbinary.game.input.GDRGameInputProcessor"); }
    GDRGameInputProcessor__sinit = 1;
    GameInputProcessor__clinit();
    if jexc != 0 { GDRGameInputProcessor__sinit = 2; }
    return 0;
}
GDRGameInputProcessor__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDRGameInputProcessor__uset_releasedGameInputProcessor(this, GameInputProcessor__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDRGameInputProcessor__init_0 :: proc(this: i64) -> i64 {
    GameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    return GDRGameInputProcessor__initFields(this);
}
GDRGameInputProcessor__new_0 :: proc() -> i64 {
    if GDRGameInputProcessor__sinit != 1 { GDRGameInputProcessor__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRGameInputProcessor, jsize_GDRGameInputProcessor);
    GDRGameInputProcessor__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRGameInputProcessor__m_processReleasedEvent_2 :: proc(this: i64, p_allbinaryLayerManager: i64, p_gameKeyEvent: i64) -> i64 {
    l_allbinaryLayerManager: i64 = p_allbinaryLayerManager;
    l_gameKeyEvent: i64 = p_gameKeyEvent;
    return 0;
}

