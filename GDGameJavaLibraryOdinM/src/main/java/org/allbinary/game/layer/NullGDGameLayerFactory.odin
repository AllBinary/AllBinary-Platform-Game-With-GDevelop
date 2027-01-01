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
// jpackage org.allbinary.game.layer
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.NullRotationAnimationFactory
// jimport org.allbinary.game.identification.GroupFactory
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.graphics.RectangleFactory
// jimport org.allbinary.util.BasicArrayListUtil

// jclass NullGDGameLayerFactory extends GDGameLayerFactory
NullGDGameLayerFactory__sinit: i64 = 0;
NullGDGameLayerFactory__sv_NULL_GD_GAME_LAYER_FACTORY: i64 = 0;
NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY :: proc() -> i64 { if NullGDGameLayerFactory__sinit != 1 { NullGDGameLayerFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(NullGDGameLayerFactory__sv_NULL_GD_GAME_LAYER_FACTORY); }
NullGDGameLayerFactory__sset_NULL_GD_GAME_LAYER_FACTORY :: proc(v: i64) -> i64 { if NullGDGameLayerFactory__sinit != 1 { NullGDGameLayerFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&NullGDGameLayerFactory__sv_NULL_GD_GAME_LAYER_FACTORY, v); return v; }
NullGDGameLayerFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&NullGDGameLayerFactory__sv_NULL_GD_GAME_LAYER_FACTORY, NullGDGameLayerFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
NullGDGameLayerFactory__clinit :: proc() -> i64 {
    if NullGDGameLayerFactory__sinit != 0 { return jr_classInitAgain(NullGDGameLayerFactory__sinit, "org.allbinary.game.layer.NullGDGameLayerFactory"); }
    NullGDGameLayerFactory__sinit = 1;
    GDGameLayerFactory__clinit();
    if jexc != 0 { NullGDGameLayerFactory__sinit = 2; return 0; }
    NullGDGameLayerFactory__sbody();
    if jexc != 0 { NullGDGameLayerFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
NullGDGameLayerFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
NullGDGameLayerFactory__init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        GDGameLayerFactory__init_10(this, (jx(jm_getImmutableInstance_0((jx(BasicArrayListUtil__s_getInstance_0()) or_break jbody))) or_break jbody), (jx(jm_getImmutableInstance_0((jx(BasicArrayListUtil__s_getInstance_0()) or_break jbody))) or_break jbody), (jx(jgetf_NULL_GROUP_ARRAY(GroupFactory__s_getInstance_0())) or_break jbody), (jx(jm_getImmutableInstance_0((jx(BasicArrayListUtil__s_getInstance_0()) or_break jbody))) or_break jbody), jr_arrayOfR([]i64{(jx(NullRotationAnimationFactory__s_getFactoryInstance_0()) or_break jbody)}), jr_arrayOfR([]i64{(jx(NullRotationAnimationFactory__s_getFactoryInstance_0()) or_break jbody)}), (jx(RectangleFactory__sget_SINGLETON()) or_break jbody), (jx(RectangleFactory__sget_ARRAY_OF_ARRAYS()) or_break jbody), (jx(GDRotationBehaviorFactory__s_getInstance_0()) or_break jbody), 0);
        if jexc != 0 { return 0; }
        NullGDGameLayerFactory__initFields(this);
        jr_tpop(jfm);
    }
    return 0;
}
NullGDGameLayerFactory__new_0 :: proc() -> i64 {
    if NullGDGameLayerFactory__sinit != 1 { NullGDGameLayerFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_NullGDGameLayerFactory, jsize_NullGDGameLayerFactory);
    NullGDGameLayerFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
NullGDGameLayerFactory__m_create_1 :: proc(this: i64, p_gdObject: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    jfm := jr_enter();
        jthrow(RuntimeException__new_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

