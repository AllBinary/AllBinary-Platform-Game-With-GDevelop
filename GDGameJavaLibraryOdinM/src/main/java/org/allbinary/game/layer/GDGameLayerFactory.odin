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
// jref GDGameLayerFactory logUtil behaviorList groupInterface animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays animationBehaviorFactory gameLayerList gameLayerDestroyedList
GDGameLayerFactory__sinit: i64 = 0;
GDGameLayerFactory__clinit :: proc() -> i64 {
    if GDGameLayerFactory__sinit != 0 { return jr_classInitAgain(GDGameLayerFactory__sinit, "org.allbinary.game.layer.GDGameLayerFactory"); }
    GDGameLayerFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGameLayerFactory__sinit = 2; }
    return 0;
}
GDGameLayerFactory__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGameLayerFactory__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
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
    if jexc != 0 { return 0; }
    jfm := jr_enter();
        GDGameLayerFactory__uset_groupInterface(this, l_groupInterface);
        jr_tpop(jfm);
        GDGameLayerFactory__uset_behaviorList(this, l_behaviorList);
        jr_tpop(jfm);
        GDGameLayerFactory__uset_animationInterfaceFactoryInterfaceArray(this, l_animationInterfaceFactoryInterfaceArray);
        jr_tpop(jfm);
        GDGameLayerFactory__uset_proceduralAnimationInterfaceFactoryInterfaceArray(this, l_proceduralAnimationInterfaceFactoryInterfaceArray);
        jr_tpop(jfm);
        GDGameLayerFactory__uset_layerInfo(this, l_layerInfo);
        jr_tpop(jfm);
        GDGameLayerFactory__uset_rectangleArrayOfArrays(this, l_rectangleArrayOfArrays);
        jr_tpop(jfm);
        GDGameLayerFactory__uset_animationBehaviorFactory(this, l_animationBehaviorFactory);
        jr_tpop(jfm);
        GDGameLayerFactory__uset_gameLayerList(this, l_gameLayerList);
        jr_tpop(jfm);
        GDGameLayerFactory__uset_gameLayerDestroyedList(this, l_gameLayerDestroyedList);
        jr_tpop(jfm);
        GDGameLayerFactory__uset_resetAnimationBehavior(this, l_resetAnimationBehavior);
        jr_tpop(jfm);
    return 0;
}
GDGameLayerFactory__new_10 :: proc(p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_groupInterface: i64, p_behaviorList: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_animationBehaviorFactory: i64, p_resetAnimationBehavior: i64) -> i64 {
    if GDGameLayerFactory__sinit != 1 { GDGameLayerFactory__clinit(); if jexc != 0 { return 0; } }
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
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_startsWith_1(l_name, (jx(jgetf_name(l_gdObject)) or_break jbody))) or_break jbody))), jfm) {
            l_animationName: i64 = jr_own((jm_toString_0((jx(jr_aget(GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this), 0)) or_break jbody)) if jt(jb(jr_alen(GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this)) > 0)) else jr_str("empty"))); defer jr_ldrop(&l_animationName);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_4(GDGameLayerFactory__uget_logUtil(this), (jx(jm_toString_0((jx(jm_append_1((jx(jm_append_1((jx(jm_appendint_1(jm_append_1((jx(jm_append_1(jm_append_1((jx(jm_append_1((jx(StringMaker__new_0()) or_break jbody), l_name)) or_break jbody), jr_str(" GDObject name: ")), (jx(jgetf_name(l_gdObject)) or_break jbody))) or_break jbody), jr_str(" animationInterfaceFactoryInterfaceArray size: ")), (jx(jr_alen(GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this))) or_break jbody))) or_break jbody), jr_str(" animationInterfaceFactoryInterfaceArray[0]: "))) or_break jbody), l_animationName)) or_break jbody))) or_break jbody), this, jr_str("create"), (jx(Exception__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_rectangle: i64 = jr_own(Rectangle__new_3((jx(jgetf_ZERO_ZERO(PointFactory__s_getInstance_0())) or_break jbody), jr_d2i((jd2f(jd(jf((jx(jd2f(jl2d(jm_getWidth_0(GDGameLayerFactory__uget_layerInfo(this))))) or_break jbody)) * jf(l_scaleX))))), jr_d2i((jd2f(jd(jf((jx(jd2f(jl2d(jm_getHeight_0(GDGameLayerFactory__uget_layerInfo(this))))) or_break jbody)) * jf(l_scaleY))))))); defer jr_ldrop(&l_rectangle);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateScale_2(l_gdObject, l_scaleX, l_scaleY);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gameLayer: i64 = jr_own(GDGameLayer__new_16((jx(jm_getInstance_1((jx(NullAnimationFactory__s_getFactoryInstance_0()) or_break jbody), 0)) or_break jbody), GDGameLayerFactory__uget_gameLayerList(this), GDGameLayerFactory__uget_gameLayerDestroyedList(this), GDGameLayerFactory__uget_behaviorList(this), (jx(VelocityProperties__new_2(9600, 9600)) or_break jbody), (jx(RemoteInfo__sget_REMOTE_INFO()) or_break jbody), GDGameLayerFactory__uget_groupInterface(this), l_name, GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this), GDGameLayerFactory__uget_proceduralAnimationInterfaceFactoryInterfaceArray(this), l_rectangle, GDGameLayerFactory__uget_rectangleArrayOfArrays(this), (jx(ViewPosition__s_getInstanceD_0()) or_break jbody), l_gdObject, (jx(jm_create_0(GDGameLayerFactory__uget_animationBehaviorFactory(this))) or_break jbody), GDGameLayerFactory__uget_resetAnimationBehavior(this))); defer jr_ldrop(&l_gameLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(l_gameLayer, jfm); }
    }
    return 0;
}

