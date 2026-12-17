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
NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY :: proc() -> i64 { NullGDGameLayerFactory__clinit(); return NullGDGameLayerFactory__sv_NULL_GD_GAME_LAYER_FACTORY; }
NullGDGameLayerFactory__sset_NULL_GD_GAME_LAYER_FACTORY :: proc(v: i64) -> i64 { NullGDGameLayerFactory__clinit(); NullGDGameLayerFactory__sv_NULL_GD_GAME_LAYER_FACTORY = v; return v; }
NullGDGameLayerFactory__clinit :: proc() -> i64 {
    if NullGDGameLayerFactory__sinit != 0 { return 0; }
    NullGDGameLayerFactory__sinit = 1;
    GDGameLayerFactory__clinit();
    NullGDGameLayerFactory__sv_NULL_GD_GAME_LAYER_FACTORY = NullGDGameLayerFactory__new_0();
    return 0;
}
NullGDGameLayerFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
NullGDGameLayerFactory__init_0 :: proc(this: i64) -> i64 {
        GDGameLayerFactory__init_10(this, jm_getImmutableInstance_0(BasicArrayListUtil__s_getInstance_0()), jm_getImmutableInstance_0(BasicArrayListUtil__s_getInstance_0()), jgetf_NULL_GROUP_ARRAY(GroupFactory__s_getInstance_0()), jm_getImmutableInstance_0(BasicArrayListUtil__s_getInstance_0()), jr_arrayOf([]i64{NullRotationAnimationFactory__s_getFactoryInstance_0()}), jr_arrayOf([]i64{NullRotationAnimationFactory__s_getFactoryInstance_0()}), RectangleFactory__sget_SINGLETON(), RectangleFactory__sget_ARRAY_OF_ARRAYS(), GDRotationBehaviorFactory__s_getInstance_0(), 0);
        if jexc != 0 { return 0; }
        NullGDGameLayerFactory__initFields(this);
    return 0;
}
NullGDGameLayerFactory__new_0 :: proc() -> i64 {
    NullGDGameLayerFactory__clinit();
    this := jnew(jcid_NullGDGameLayerFactory, jsize_NullGDGameLayerFactory);
    NullGDGameLayerFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
NullGDGameLayerFactory__m_create_1 :: proc(this: i64, p_gdObject: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}

