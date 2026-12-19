<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.layer.special.GDCustomCollidableBehavior
// jimport org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.multiplayer.layer.RemoteInfo
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil

// jclass GDCustomGameLayerFactory extends GDGameLayerFactory
// jfield GDCustomGameLayerFactory primitiveDrawingAnimationFactory width height
GDCustomGameLayerFactory__sinit: i64 = 0;
GDCustomGameLayerFactory__clinit :: proc() -&gt; i64 {
    if GDCustomGameLayerFactory__sinit != 0 { return 0; }
    GDCustomGameLayerFactory__sinit = 1;
    GDGameLayerFactory__clinit();
    return 0;
}
GDCustomGameLayerFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
GDCustomGameLayerFactory__init_10 :: proc(this: i64, p_primitiveDrawingAnimationFactory: i64, p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_groupInterface: i64, p_behaviorList: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_animationBehaviorFactory: i64) -&gt; i64 {
    l_primitiveDrawingAnimationFactory: i64 = p_primitiveDrawingAnimationFactory;
    l_gameLayerList: i64 = p_gameLayerList;
    l_gameLayerDestroyedList: i64 = p_gameLayerDestroyedList;
    l_groupInterface: i64 = p_groupInterface;
    l_behaviorList: i64 = p_behaviorList;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
    l_proceduralAnimationInterfaceFactoryInterfaceArray: i64 = p_proceduralAnimationInterfaceFactoryInterfaceArray;
    l_layerInfo: i64 = p_layerInfo;
    l_rectangleArrayOfArrays: i64 = p_rectangleArrayOfArrays;
    l_animationBehaviorFactory: i64 = p_animationBehaviorFactory;
        GDGameLayerFactory__init_10(this, l_gameLayerList, l_gameLayerDestroyedList, l_groupInterface, l_behaviorList, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, l_animationBehaviorFactory, 1);
        if jexc != 0 { return 0; }
        GDCustomGameLayerFactory__initFields(this);
        GDCustomGameLayerFactory__uset_primitiveDrawingAnimationFactory(this, l_primitiveDrawingAnimationFactory);
        GDCustomGameLayerFactory__uset_width(this, jm_getWidth_0(l_layerInfo));
        if jexc != 0 { return 0; }
        GDCustomGameLayerFactory__uset_height(this, jm_getHeight_0(l_layerInfo));
        if jexc != 0 { return 0; }
    return 0;
}
GDCustomGameLayerFactory__new_10 :: proc(p_primitiveDrawingAnimationFactory: i64, p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_groupInterface: i64, p_behaviorList: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_animationBehaviorFactory: i64) -&gt; i64 {
    GDCustomGameLayerFactory__clinit();
    this := jnew(jcid_GDCustomGameLayerFactory, jsize_GDCustomGameLayerFactory);
    GDCustomGameLayerFactory__init_10(this, p_primitiveDrawingAnimationFactory, p_gameLayerList, p_gameLayerDestroyedList, p_groupInterface, p_behaviorList, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_animationBehaviorFactory);
    if jexc != 0 { return 0; }
    return this;
}
GDCustomGameLayerFactory__m_create_6 :: proc(this: i64, p_layoutIndex: i64, p_name: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64, p_collidableBehavior: i64) -&gt; i64 {
    l_layoutIndex: i64 = p_layoutIndex;
    l_name: i64 = p_name;
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
    l_collidableBehavior: i64 = p_collidableBehavior;
        if jt(jnot(jm_startsWith_1(l_name, jgetf_name(l_gdObject)))) {
            l_stringUtil: i64 = StringUtil__s_getInstance_0();
            if jexc != 0 { return 0; }
            jm_put_4(GDCustomGameLayerFactory__uget_logUtil(this), jm_toString_0(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_append_1(jm_append_1(StringMaker__new_0(), l_name), jr_str(" 0GDObject name: ")), jgetf_name(l_gdObject)), jr_str(" animationInterfaceFactoryInterfaceArray size: ")), jr_alen(GDCustomGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this))), jr_str(" animationInterfaceFactoryInterfaceArray[0]: ")), jm_toString_1(l_stringUtil, jr_aget(GDCustomGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this), 0)))), this, jr_str("create"), Exception__new_0());
            if jexc != 0 { return 0; }
        }
        l_gdObjectWidth: i64 = jm_Width_1(l_gdObject, 0);
        if jexc != 0 { return 0; }
        l_gdObjectHeight: i64 = jm_Height_1(l_gdObject, 0);
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jt(jb(l_gdObjectWidth != 0)) &amp;&amp; jt(jb(l_gdObjectHeight != 0)))) &amp;&amp; jt((jb(jt(jb(GDCustomGameLayerFactory__uget_width(this) != l_gdObjectWidth)) || jt(jb(GDCustomGameLayerFactory__uget_height(this) != l_gdObjectHeight))))))) {
            jm_setWidth_1(GDCustomGameLayerFactory__uget_layerInfo(this), l_gdObjectWidth);
            if jexc != 0 { return 0; }
            jm_setHeight_1(GDCustomGameLayerFactory__uget_layerInfo(this), l_gdObjectHeight);
            if jexc != 0 { return 0; }
        } else {
            jm_setWidth_1(GDCustomGameLayerFactory__uget_layerInfo(this), GDCustomGameLayerFactory__uget_width(this));
            if jexc != 0 { return 0; }
            jm_setHeight_1(GDCustomGameLayerFactory__uget_layerInfo(this), GDCustomGameLayerFactory__uget_height(this));
            if jexc != 0 { return 0; }
        }
        l_rectangle: i64 = jm_init_3(this, l_gdObject, l_scaleX, l_scaleY);
        if jexc != 0 { return 0; }
        l_gameLayer: i64 = GDCustomGameLayer__new_15(l_layoutIndex, jm_getInstance_1(GDCustomGameLayerFactory__uget_primitiveDrawingAnimationFactory(this), 0), GDCustomGameLayerFactory__uget_gameLayerList(this), GDCustomGameLayerFactory__uget_gameLayerDestroyedList(this), GDCustomGameLayerFactory__uget_behaviorList(this), RemoteInfo__sget_REMOTE_INFO(), GDCustomGameLayerFactory__uget_groupInterface(this), l_name, GDCustomGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray(this), GDCustomGameLayerFactory__uget_proceduralAnimationInterfaceFactoryInterfaceArray(this), l_rectangle, GDCustomGameLayerFactory__uget_rectangleArrayOfArrays(this), l_gdObject, jm_create_0(GDCustomGameLayerFactory__uget_animationBehaviorFactory(this)), GDCustomGameLayerFactory__uget_resetAnimationBehavior(this));
        if jexc != 0 { return 0; }
        if jt(jm_hasCollisionMask_0(l_gameLayer)) {
            jm_setCollidableInferface_1(l_gameLayer, GDCustomMaskCollidableBehavior__new_2(l_collidableBehavior, 1));
            if jexc != 0 { return 0; }
        } else {
            jm_setCollidableInferface_1(l_gameLayer, GDCustomCollidableBehavior__new_2(l_collidableBehavior, 1));
            if jexc != 0 { return 0; }
        }
        { return l_gameLayer; }
    return 0;
}
GDCustomGameLayerFactory__m_init_3 :: proc(this: i64, p_gdObject: i64, p_scaleX: i64, p_scaleY: i64) -&gt; i64 {
    l_gdObject: i64 = p_gdObject;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
        jm_updateScale_2(l_gdObject, l_scaleX, l_scaleY);
        if jexc != 0 { return 0; }
        l_rectangle: i64 = Rectangle__new_3(jgetf_ZERO_ZERO(PointFactory__s_getInstance_0()), jr_d2i((jd2f(jd(f64(jm_getWidth_0(GDCustomGameLayerFactory__uget_layerInfo(this))) * jf(l_scaleX))))), jr_d2i((jd2f(jd(f64(jm_getHeight_0(GDCustomGameLayerFactory__uget_layerInfo(this))) * jf(l_scaleY))))));
        if jexc != 0 { return 0; }
        { return l_rectangle; }
    return 0;
}

</xsl:text>
</xsl:template></xsl:stylesheet>
