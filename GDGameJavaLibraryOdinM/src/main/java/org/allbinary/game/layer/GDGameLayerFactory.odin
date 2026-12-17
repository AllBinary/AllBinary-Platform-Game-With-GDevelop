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
// jimport org.allbinary.animation.NullAnimationFactory
// jimport org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.multiplayer.layer.RemoteInfo
// jimport org.allbinary.game.physics.velocity.VelocityProperties
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.view.ViewPosition

// jclass GDGameLayerFactory extends Object
// jfield GDGameLayerFactory logUtil behaviorList groupInterface animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays animationBehaviorFactory gameLayerList gameLayerDestroyedList resetAnimationBehavior
GDGameLayerFactory__sinit: i64 = 0;
GDGameLayerFactory__clinit :: proc() -> i64 {
    if GDGameLayerFactory__sinit != 0 { return 0; }
    GDGameLayerFactory__sinit = 1;
    Object__clinit();
    return 0;
}
GDGameLayerFactory__initFields :: proc(this: i64) -> i64 {
    GDGameLayerFactory__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGameLayerFactory__init_10 :: proc(this: i64, p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_groupInterface: i64, p_behaviorList: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_animationBehaviorFactory: i64, p_resetAnimationBehavior: i64) -> i64 {
    l_gameLayerList: i64 = p_gameLayerList;
    l_gameLayerDestroyedList: i64 = p_gameLayerDestroyedList;
    l_groupInterface: i64 = p_groupInterface;
    l_behaviorList: i64 = p_behaviorList;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
    l_proceduralAnimationInterfaceFactoryInterfaceArray: i64 = p_proceduralAnimationInterfaceFactoryInterfaceArray;
    l_layerInfo: i64 = p_layerInfo;
    l_rectangleArrayOfArrays: i64 = p_rectangleArrayOfArrays;
    l_animationBehaviorFactory: i64 = p_animationBehaviorFactory;
    l_resetAnimationBehavior: i64 = p_resetAnimationBehavior;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGameLayerFactory__initFields(this);
        GDGameLayerFactory__uset_groupInterface(this, l_groupInterface);
        GDGameLayerFactory__uset_behaviorList(this, l_behaviorList);
        GDGameLayerFactory__uset_animationInterfaceFactoryInterfaceArray(this, l_animationInterfaceFactoryInterfaceArray);
        GDGameLayerFactory__uset_proceduralAnimationInterfaceFactoryInterfaceArray(this, l_proceduralAnimationInterfaceFactoryInterfaceArray);
        GDGameLayerFactory__uset_layerInfo(this, l_layerInfo);
        GDGameLayerFactory__uset_rectangleArrayOfArrays(this, l_rectangleArrayOfArrays);
        GDGameLayerFactory__uset_animationBehaviorFactory(this, l_animationBehaviorFactory);
        GDGameLayerFactory__uset_gameLayerList(this, l_gameLayerList);
        GDGameLayerFactory__uset_gameLayerDestroyedList(this, l_gameLayerDestroyedList);
        GDGameLayerFactory__uset_resetAnimationBehavior(this, l_resetAnimationBehavior);
    return 0;
}
GDGameLayerFactory__new_10 :: proc(p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_groupInterface: i64, p_behaviorList: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_animationBehaviorFactory: i64, p_resetAnimationBehavior: i64) -> i64 {
    GDGameLayerFactory__clinit();
    this := jnew(jcid_GDGameLayerFactory, jsize_GDGameLayerFactory);
    GDGameLayerFactory__init_10(this, p_gameLayerList, p_gameLayerDestroyedList, p_groupInterface, p_behaviorList, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_animationBehaviorFactory, p_resetAnimationBehavior);
    if jexc != 0 { return 0; }
    return this;
}
GDGameLayerFactory__m_create_6 :: proc(this: i64, p_layoutIndex: i64, p_name: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64, p_collidableBehavior: i64) -> i64 {
    l_layoutIndex: i64 = p_layoutIndex;
    l_name: i64 = p_name;
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
    l_collidableBehavior: i64 = p_collidableBehavior;
        if jt(jnot(jm_startsWith_1(l_name, jgetf_name(l_gdObject)))) {
            l_animationName: i64 = (jm_toString_0(jr_aget(GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this), 0)) if jt(jb(jr_alen(GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this)) > 0)) else jr_str("empty"));
            if jexc != 0 { return 0; }
            jm_put_4(GDGameLayerFactory__uget_logUtil(this), jm_toString_0(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_append_1(jm_append_1(StringMaker__new_0(), l_name), jr_str(" GDObject name: ")), jgetf_name(l_gdObject)), jr_str(" animationInterfaceFactoryInterfaceArray size: ")), jr_alen(GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this))), jr_str(" animationInterfaceFactoryInterfaceArray[0]: ")), l_animationName)), this, jr_str("create"), Exception__new_0());
            if jexc != 0 { return 0; }
        }
        l_rectangle: i64 = Rectangle__new_3(jgetf_ZERO_ZERO(PointFactory__s_getInstance_0()), ji((jd2f(jd(jf(jm_getWidth_0(GDGameLayerFactory__uget_layerInfo(this))) * jf(l_scaleX))))), ji((jd2f(jd(jf(jm_getHeight_0(GDGameLayerFactory__uget_layerInfo(this))) * jf(l_scaleY))))));
        if jexc != 0 { return 0; }
        jm_updateScale_2(l_gdObject, l_scaleX, l_scaleY);
        if jexc != 0 { return 0; }
        l_gameLayer: i64 = GDGameLayer__new_16(jm_getInstance_1(NullAnimationFactory__s_getFactoryInstance_0(), 0), GDGameLayerFactory__uget_gameLayerList(this), GDGameLayerFactory__uget_gameLayerDestroyedList(this), GDGameLayerFactory__uget_behaviorList(this), VelocityProperties__new_2(9600, 9600), RemoteInfo__sget_REMOTE_INFO(), GDGameLayerFactory__uget_groupInterface(this), l_name, GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this), GDGameLayerFactory__uget_proceduralAnimationInterfaceFactoryInterfaceArray(this), l_rectangle, GDGameLayerFactory__uget_rectangleArrayOfArrays(this), ViewPosition__s_getInstanceD_0(), l_gdObject, jm_create_0(GDGameLayerFactory__uget_animationBehaviorFactory(this)), GDGameLayerFactory__uget_resetAnimationBehavior(this));
        if jexc != 0 { return 0; }
        { return l_gameLayer; }
    return 0;
}

