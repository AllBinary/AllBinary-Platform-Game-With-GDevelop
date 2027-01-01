/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.animation.NullRotationAnimationFactory
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.RectangleFactory
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.layer.LayerInterfaceFactoryInterface
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.util.ABHashtable
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD

// jclass GDFlagLayerInterfaceFactory extends Object implements LayerInterfaceFactoryInterface
// jfield GDFlagLayerInterfaceFactory logUtil index
// jref GDFlagLayerInterfaceFactory logUtil
GDFlagLayerInterfaceFactory__sinit: i64 = 0;
GDFlagLayerInterfaceFactory__sv_instance: i64 = 0;
GDFlagLayerInterfaceFactory__sget_instance :: proc() -> i64 { if GDFlagLayerInterfaceFactory__sinit != 1 { GDFlagLayerInterfaceFactory__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDFlagLayerInterfaceFactory__sv_instance); }
GDFlagLayerInterfaceFactory__sset_instance :: proc(v: i64) -> i64 { if GDFlagLayerInterfaceFactory__sinit != 1 { GDFlagLayerInterfaceFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDFlagLayerInterfaceFactory__sv_instance, v); return v; }
GDFlagLayerInterfaceFactory__sv_NAME: i64 = 0;
GDFlagLayerInterfaceFactory__sget_NAME :: proc() -> i64 { return jr_str("GDFlagLayerInterfaceFactory"); }
GDFlagLayerInterfaceFactory__sset_NAME :: proc(v: i64) -> i64 { if GDFlagLayerInterfaceFactory__sinit != 1 { GDFlagLayerInterfaceFactory__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDFlagLayerInterfaceFactory__sv_NAME, v); return v; }
GDFlagLayerInterfaceFactory__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDFlagLayerInterfaceFactory__sv_instance, GDFlagLayerInterfaceFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDFlagLayerInterfaceFactory__sv_NAME, jr_str("GDFlagLayerInterfaceFactory"));
    jr_tpop(jfm);
    return 0;
}
GDFlagLayerInterfaceFactory__clinit :: proc() -> i64 {
    if GDFlagLayerInterfaceFactory__sinit != 0 { return jr_classInitAgain(GDFlagLayerInterfaceFactory__sinit, "org.allbinary.game.layer.GDFlagLayerInterfaceFactory"); }
    GDFlagLayerInterfaceFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDFlagLayerInterfaceFactory__sinit = 2; return 0; }
    GDFlagLayerInterfaceFactory__sbody();
    if jexc != 0 { GDFlagLayerInterfaceFactory__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDFlagLayerInterfaceFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDFlagLayerInterfaceFactory__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDFlagLayerInterfaceFactory__uset_index(this, 0);
    jr_tpop(jfm);
    return 0;
}
GDFlagLayerInterfaceFactory__s_getInstance_0 :: proc() -> i64 {
    if GDFlagLayerInterfaceFactory__sinit != 1 { GDFlagLayerInterfaceFactory__clinit(); if jexc != 0 { return 0; } }
    jfm := jr_enter();
        { return jr_ret(GDFlagLayerInterfaceFactory__sget_instance(), jfm); }
    return 0;
}
GDFlagLayerInterfaceFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDFlagLayerInterfaceFactory__initFields(this);
    if jexc != 0 { return 0; }
    return 0;
}
GDFlagLayerInterfaceFactory__new_0 :: proc() -> i64 {
    if GDFlagLayerInterfaceFactory__sinit != 1 { GDFlagLayerInterfaceFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDFlagLayerInterfaceFactory, jsize_GDFlagLayerInterfaceFactory);
    GDFlagLayerInterfaceFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDFlagLayerInterfaceFactory__m_getNextInstance_4 :: proc(this: i64, p_hashtable: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_hashtable: i64 = p_hashtable;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    jfm := jr_enter();
    jbody: {
        l_gameLayerList: i64 = jr_own(BasicArrayListD__new_0()); defer jr_ldrop(&l_gameLayerList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gameLayerDestroyedList: i64 = jr_own(BasicArrayListD__new_0()); defer jr_ldrop(&l_gameLayerDestroyedList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_behaviorList: i64 = jr_own(BasicArrayListD__new_0()); defer jr_ldrop(&l_behaviorList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_groupInterface: i64 = jr_own(jr_newArrayR(0)); defer jr_ldrop(&l_groupInterface);
        jr_tpop(jfm);
        l_animationInterfaceFactoryInterfaceArray: i64 = jr_own(jr_arrayOfR([]i64{NullRotationAnimationFactory__s_getFactoryInstance_0()})); defer jr_ldrop(&l_animationInterfaceFactoryInterfaceArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_proceduralAnimationInterfaceFactoryInterfaceArray: i64 = jr_own(jr_arrayOfR([]i64{NullRotationAnimationFactory__s_getFactoryInstance_0()})); defer jr_ldrop(&l_proceduralAnimationInterfaceFactoryInterfaceArray);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_layerInfo: i64 = jr_own(RectangleFactory__sget_SINGLETON()); defer jr_ldrop(&l_layerInfo);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_rectangleArrayOfArrays: i64 = jr_own(RectangleFactory__sget_ARRAY_OF_ARRAYS()); defer jr_ldrop(&l_rectangleArrayOfArrays);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gameLayerFactory: i64 = jr_own(GDGameLayerFactory__new_10(l_gameLayerList, l_gameLayerDestroyedList, l_groupInterface, l_behaviorList, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, (jx(GDRotationBehaviorFactory__s_getInstance_0()) or_break jbody), 0)); defer jr_ldrop(&l_gameLayerFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gdObject: i64 = jr_own(GDObject__new_4(0, 0, GDFlagLayerInterfaceFactory__sget_NAME(), (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody))); defer jr_ldrop(&l_gdObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_set_b_4(l_gdObject, (jx(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0())) or_break jbody), l_x, l_y, l_z);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_layer: i64 = jr_own(jm_create_6(l_gameLayerFactory, (-1), GDFlagLayerInterfaceFactory__sget_NAME(), l_gdObject, jd(0.0), jd(0.0), (jx(GDConditionWithGroupActions__new_0()) or_break jbody))); defer jr_ldrop(&l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setAllBinaryGameLayerManager_1(l_layer, (jx(jm_get_1(l_hashtable, (jx(AllBinaryGameLayerManager__sget_ID()) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(l_layer, jfm); }
    }
    return 0;
}

