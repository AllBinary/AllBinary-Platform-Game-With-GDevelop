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
GDFlagLayerInterfaceFactory__sinit: i64 = 0;
GDFlagLayerInterfaceFactory__sv_instance: i64 = 0;
GDFlagLayerInterfaceFactory__sget_instance :: proc() -> i64 { GDFlagLayerInterfaceFactory__clinit(); return GDFlagLayerInterfaceFactory__sv_instance; }
GDFlagLayerInterfaceFactory__sset_instance :: proc(v: i64) -> i64 { GDFlagLayerInterfaceFactory__clinit(); GDFlagLayerInterfaceFactory__sv_instance = v; return v; }
GDFlagLayerInterfaceFactory__sv_NAME: i64 = 0;
GDFlagLayerInterfaceFactory__sget_NAME :: proc() -> i64 { GDFlagLayerInterfaceFactory__clinit(); return GDFlagLayerInterfaceFactory__sv_NAME; }
GDFlagLayerInterfaceFactory__sset_NAME :: proc(v: i64) -> i64 { GDFlagLayerInterfaceFactory__clinit(); GDFlagLayerInterfaceFactory__sv_NAME = v; return v; }
GDFlagLayerInterfaceFactory__clinit :: proc() -> i64 {
    if GDFlagLayerInterfaceFactory__sinit != 0 { return 0; }
    GDFlagLayerInterfaceFactory__sinit = 1;
    Object__clinit();
    GDFlagLayerInterfaceFactory__sv_instance = GDFlagLayerInterfaceFactory__new_0();
    GDFlagLayerInterfaceFactory__sv_NAME = jr_str("GDFlagLayerInterfaceFactory");
    return 0;
}
GDFlagLayerInterfaceFactory__initFields :: proc(this: i64) -> i64 {
    GDFlagLayerInterfaceFactory__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDFlagLayerInterfaceFactory__uset_index(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GDFlagLayerInterfaceFactory__s_getInstance_0 :: proc() -> i64 {
    GDFlagLayerInterfaceFactory__clinit();
        { return GDFlagLayerInterfaceFactory__sget_instance(); }
    return 0;
}
GDFlagLayerInterfaceFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDFlagLayerInterfaceFactory__initFields(this);
    return 0;
}
GDFlagLayerInterfaceFactory__new_0 :: proc() -> i64 {
    GDFlagLayerInterfaceFactory__clinit();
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
        l_gameLayerList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_gameLayerDestroyedList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_behaviorList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        l_groupInterface: i64 = jr_newArray(0);
        l_animationInterfaceFactoryInterfaceArray: i64 = jr_arrayOf([]i64{NullRotationAnimationFactory__s_getFactoryInstance_0()});
        if jexc != 0 { return 0; }
        l_proceduralAnimationInterfaceFactoryInterfaceArray: i64 = jr_arrayOf([]i64{NullRotationAnimationFactory__s_getFactoryInstance_0()});
        if jexc != 0 { return 0; }
        l_layerInfo: i64 = RectangleFactory__sget_SINGLETON();
        l_rectangleArrayOfArrays: i64 = RectangleFactory__sget_ARRAY_OF_ARRAYS();
        l_gameLayerFactory: i64 = GDGameLayerFactory__new_10(l_gameLayerList, l_gameLayerDestroyedList, l_groupInterface, l_behaviorList, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0(), 0);
        if jexc != 0 { return 0; }
        l_gdObject: i64 = GDObject__new_4(0, 0, GDFlagLayerInterfaceFactory__sget_NAME(), jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
        if jexc != 0 { return 0; }
        jm_set_4(l_gdObject, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), l_x, l_y, l_z);
        if jexc != 0 { return 0; }
        l_layer: i64 = jm_create_6(l_gameLayerFactory, (-1), GDFlagLayerInterfaceFactory__sget_NAME(), l_gdObject, jd(0.0), jd(0.0), GDConditionWithGroupActions__new_0());
        if jexc != 0 { return 0; }
        jm_setAllBinaryGameLayerManager_1(l_layer, jm_get_1(l_hashtable, AllBinaryGameLayerManager__sget_ID()));
        if jexc != 0 { return 0; }
        { return l_layer; }
    return 0;
}

