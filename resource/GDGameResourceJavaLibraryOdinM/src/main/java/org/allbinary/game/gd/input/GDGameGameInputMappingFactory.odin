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
GDGameGameInputMappingFactory__sinit: i64 = 0;
GDGameGameInputMappingFactory__sv_SINGLETON: i64 = 0;
GDGameGameInputMappingFactory__sget_SINGLETON :: proc() -> i64 { GDGameGameInputMappingFactory__clinit(); return GDGameGameInputMappingFactory__sv_SINGLETON; }
GDGameGameInputMappingFactory__sset_SINGLETON :: proc(v: i64) -> i64 { GDGameGameInputMappingFactory__clinit(); GDGameGameInputMappingFactory__sv_SINGLETON = v; return v; }
GDGameGameInputMappingFactory__clinit :: proc() -> i64 {
    if GDGameGameInputMappingFactory__sinit != 0 { return 0; }
    GDGameGameInputMappingFactory__sinit = 1;
    Object__clinit();
    GDGameGameInputMappingFactory__sv_SINGLETON = GDGameGameInputMappingFactory__new_0();
    return 0;
}
GDGameGameInputMappingFactory__initFields :: proc(this: i64) -> i64 {
    GDGameGameInputMappingFactory__uset_gameInputMappingArray(this, jr_newArray(7));
    if jexc != 0 { return 0; }
    return 0;
}
GDGameGameInputMappingFactory__s_getInstance_0 :: proc() -> i64 {
    GDGameGameInputMappingFactory__clinit();
        { return GDGameGameInputMappingFactory__sget_SINGLETON(); }
    return 0;
}
GDGameGameInputMappingFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGameGameInputMappingFactory__initFields(this);
        l_gameKeyFactory: i64 = GameKeyFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 0, GameInputMapping__new_2(jr_str("Fire"), jgetf_KEY_NUM1(l_gameKeyFactory)));
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 1, GameInputMapping__new_2(jr_str("Up"), jgetf_UP(l_gameKeyFactory)));
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 2, GameInputMapping__new_2(jr_str("Left"), jgetf_LEFT(l_gameKeyFactory)));
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 3, GameInputMapping__new_2(jr_str("Right"), jgetf_RIGHT(l_gameKeyFactory)));
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 4, GameInputMapping__new_2(jr_str("Down"), jgetf_DOWN(l_gameKeyFactory)));
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 5, GameInputMapping__new_2(jr_str("Zoom Out"), jgetf_KEY_NUM3(l_gameKeyFactory)));
        if jexc != 0 { return 0; }
        jr_aset(GDGameGameInputMappingFactory__uget_gameInputMappingArray(this), 6, GameInputMapping__new_2(jr_str("Zoom In"), jgetf_KEY_NUM0(l_gameKeyFactory)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameGameInputMappingFactory__new_0 :: proc() -> i64 {
    GDGameGameInputMappingFactory__clinit();
    this := jnew(jcid_GDGameGameInputMappingFactory, jsize_GDGameGameInputMappingFactory);
    GDGameGameInputMappingFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameGameInputMappingFactory__m_get_0 :: proc(this: i64) -> i64 {
        { return GDGameGameInputMappingFactory__uget_gameInputMappingArray(this); }
    return 0;
}

