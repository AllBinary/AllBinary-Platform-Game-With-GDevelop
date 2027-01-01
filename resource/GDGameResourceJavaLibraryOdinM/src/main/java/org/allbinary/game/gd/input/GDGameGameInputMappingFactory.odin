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
// jpackage org.allbinary.game.gd.input
// jimport org.allbinary.game.input.GameKeyFactory
// jimport org.allbinary.game.input.mapping.GameInputMapping

// jclass GDGameGameInputMappingFactory extends Object
// jfield GDGameGameInputMappingFactory gameInputMappingArray
// jref GDGameGameInputMappingFactory gameInputMappingArray
GDGameGameInputMappingFactory__sinit: i64 = 0;
GDGameGameInputMappingFactory__sv_SINGLETON: i64 = 0;
GDGameGameInputMappingFactory__sget_SINGLETON :: proc() -> i64 { if GDGameGameInputMappingFactory__sinit != 1 { GDGameGameInputMappingFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameGameInputMappingFactory__sv_SINGLETON); }
GDGameGameInputMappingFactory__sset_SINGLETON :: proc(v: i64) -> i64 { if GDGameGameInputMappingFactory__sinit != 1 { GDGameGameInputMappingFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameGameInputMappingFactory__sv_SINGLETON, v); return v; }
GDGameGameInputMappingFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDGameGameInputMappingFactory__sv_SINGLETON, GDGameGameInputMappingFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameGameInputMappingFactory__clinit :: proc() -> i64 {
    if GDGameGameInputMappingFactory__sinit != 0 { return jr_classInitAgain(GDGameGameInputMappingFactory__sinit, "org.allbinary.game.gd.input.GDGameGameInputMappingFactory"); }
    GDGameGameInputMappingFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGameGameInputMappingFactory__sinit = 2; return 0; }
    GDGameGameInputMappingFactory__sbody();
    if jexc != 0 { GDGameGameInputMappingFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGameGameInputMappingFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGameGameInputMappingFactory__uset_gameInputMappingArray(this, jr_newArrayR(7));
    jr_tpop(jfm);
    return 0;
}
GDGameGameInputMappingFactory__s_getInstance_0 :: proc() -> i64 {
    if GDGameGameInputMappingFactory__sinit != 1 { GDGameGameInputMappingFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDGameGameInputMappingFactory__sget_SINGLETON(), jfm); }
    return 0;
}
GDGameGameInputMappingFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGameGameInputMappingFactory__initFields(this);
    jfm := jr_enter();
    jbody: {
        l_gameKeyFactory: i64 = jr_own(GameKeyFactory__s_getInstance_0()); defer jr_ldrop(&l_gameKeyFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 0, (jx(GameInputMapping__new_2(jr_str("Fire"), (jx(jgetf_KEY_NUM1(l_gameKeyFactory)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 1, (jx(GameInputMapping__new_2(jr_str("Up"), (jx(jgetf_UP(l_gameKeyFactory)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 2, (jx(GameInputMapping__new_2(jr_str("Left"), (jx(jgetf_LEFT(l_gameKeyFactory)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 3, (jx(GameInputMapping__new_2(jr_str("Right"), (jx(jgetf_RIGHT(l_gameKeyFactory)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 4, (jx(GameInputMapping__new_2(jr_str("Down"), (jx(jgetf_DOWN(l_gameKeyFactory)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 5, (jx(GameInputMapping__new_2(jr_str("Zoom Out"), (jx(jgetf_KEY_NUM3(l_gameKeyFactory)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 6, (jx(GameInputMapping__new_2(jr_str("Zoom In"), (jx(jgetf_KEY_NUM0(l_gameKeyFactory)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameGameInputMappingFactory__new_0 :: proc() -> i64 {
    if GDGameGameInputMappingFactory__sinit != 1 { GDGameGameInputMappingFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameGameInputMappingFactory, jsize_GDGameGameInputMappingFactory);
    GDGameGameInputMappingFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameGameInputMappingFactory__m_get_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), jfm); }
    return 0;
}

