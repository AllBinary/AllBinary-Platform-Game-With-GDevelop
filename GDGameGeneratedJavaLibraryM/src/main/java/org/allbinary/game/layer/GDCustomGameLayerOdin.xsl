<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport javax.microedition.lcdui.Canvas
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.game.TiledLayer
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.IndexedAnimationInterface
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.text.TextInterface
// jimport org.allbinary.direction.Direction
// jimport org.allbinary.direction.DirectionFactory
// jimport org.allbinary.game.canvas.GDGameGlobals
// jimport org.allbinary.game.GameTypeFactory
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.InputFeatureFactory
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.identification.GroupCommonFactory
// jimport org.allbinary.game.layer.form.GDSliderAnimationBehavior
// jimport org.allbinary.game.layer.form.GDTextInputAnimationBehavior
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.input.GameInputProcessorUtil
// jimport org.allbinary.game.input.GameKeyEventSourceInterface
// jimport org.allbinary.game.input.InputFactory
// jimport org.allbinary.game.input.PlayerGameInput
// jimport org.allbinary.game.input.event.GameKeyEvent
// jimport org.allbinary.game.input.event.GameKeyEventHandler
// jimport org.allbinary.game.layer.special.Special1GameInputProcessor
// jimport org.allbinary.game.layer.special.Special2GameInputProcessor
// jimport org.allbinary.game.layer.special.SpecialFireGameInputProcessor
// jimport org.allbinary.game.layer.special.SpecialLeftGameInputProcessor
// jimport org.allbinary.game.layer.special.SpecialRightGameInputProcessor
// jimport org.allbinary.game.layer.special.SpecialUpGameInputProcessor
// jimport org.allbinary.game.layer.special.TempMapMovementBehavior
// jimport org.allbinary.game.layer.special.TempMovementBehaviorFactory
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.multiplayer.layer.RemoteInfo
// jimport org.allbinary.game.physics.acceleration.BasicAccelerationProperties
// jimport org.allbinary.game.physics.velocity.VelocityProperties
// jimport org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.layer.AllBinaryLayerManager
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMap
// jimport org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellType
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
// jimport org.allbinary.media.graphics.geography.map.GeographicMapEventHandler
// jimport org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.view.ViewPosition
// jimport org.allbinary.view.ViewPositionBase
// jimport org.allbinary.util.ABHashtable
</xsl:text><xsl:for-each select="layouts"><xsl:text>// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil
</xsl:text></xsl:for-each><xsl:text>
// jclass GDCustomGameLayer extends GDGameLayer implements TopViewCharacterInterface
// jfield GDCustomGameLayer basicGeographicMapUtil gdBehaviorUtil gdUtil gameGlobals groupCommonFactory scale
GDCustomGameLayer__sinit: i64 = 0;
GDCustomGameLayer__clinit :: proc() -&gt; i64 {
    if GDCustomGameLayer__sinit != 0 { return 0; }
    GDCustomGameLayer__sinit = 1;
    GDGameLayer__clinit();
    return 0;
}
GDCustomGameLayer__initFields :: proc(this: i64) -&gt; i64 {
    GDCustomGameLayer__uset_basicGeographicMapUtil(this, BasicGeographicMapUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDCustomGameLayer__uset_gdBehaviorUtil(this, GDBehaviorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDCustomGameLayer__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDCustomGameLayer__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDCustomGameLayer__uset_groupCommonFactory(this, GroupCommonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDCustomGameLayer__init_15 :: proc(this: i64, p_layoutIndex: i64, p_primitiveDrawing: i64, p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_behaviorList: i64, p_remoteInfo: i64, p_groupInterface: i64, p_gdName: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_gdObject: i64, p_animationBehavior: i64, p_resetAnimationBehavior: i64) -&gt; i64 {
    l_layoutIndex: i64 = p_layoutIndex;
    l_primitiveDrawing: i64 = p_primitiveDrawing;
    l_gameLayerList: i64 = p_gameLayerList;
    l_gameLayerDestroyedList: i64 = p_gameLayerDestroyedList;
    l_behaviorList: i64 = p_behaviorList;
    l_remoteInfo: i64 = p_remoteInfo;
    l_groupInterface: i64 = p_groupInterface;
    l_gdName: i64 = p_gdName;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
    l_proceduralAnimationInterfaceFactoryInterfaceArray: i64 = p_proceduralAnimationInterfaceFactoryInterfaceArray;
    l_layerInfo: i64 = p_layerInfo;
    l_rectangleArrayOfArrays: i64 = p_rectangleArrayOfArrays;
    l_gdObject: i64 = p_gdObject;
    l_animationBehavior: i64 = p_animationBehavior;
    l_resetAnimationBehavior: i64 = p_resetAnimationBehavior;
        GDGameLayer__init_16(this, l_primitiveDrawing, l_gameLayerList, l_gameLayerDestroyedList, l_behaviorList, VelocityProperties__new_2(9600, 9600), l_remoteInfo, l_groupInterface, l_gdName, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, ViewPosition__s_getInstanceD_0(), l_gdObject, l_animationBehavior, l_resetAnimationBehavior);
        if jexc != 0 { return 0; }
        GDCustomGameLayer__initFields(this);
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = OpenGLFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_isThreed: i64 = 0;
        if jt(jb(jt(jm_isFeature_1(l_features, jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory))) || jt(jm_isFeature_1(l_features, jgetf_OPENGL_3D(l_openGLFeatureFactory))))) {
            l_isThreed = 1;
        }
</xsl:text><xsl:for-each select="layouts"><xsl:text>        if jt(jb(l_layoutIndex == </xsl:text><xsl:value-of select="position()-1"/><xsl:text>)) {
            jm_handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_0(this);
            if jexc != 0 { return 0; }
            GDCustomGameLayer__uset_scale(this, jm_getScaleThreed_1(GDConfig__s_getInstance_0(), jgetf_scale(GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil__s_getInstance_0())));
            if jexc != 0 { return 0; }
        }
</xsl:text></xsl:for-each><xsl:text>    return 0;
}
GDCustomGameLayer__new_15 :: proc(p_layoutIndex: i64, p_primitiveDrawing: i64, p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_behaviorList: i64, p_remoteInfo: i64, p_groupInterface: i64, p_gdName: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_gdObject: i64, p_animationBehavior: i64, p_resetAnimationBehavior: i64) -&gt; i64 {
    GDCustomGameLayer__clinit();
    this := jnew(jcid_GDCustomGameLayer, jsize_GDCustomGameLayer);
    GDCustomGameLayer__init_15(this, p_layoutIndex, p_primitiveDrawing, p_gameLayerList, p_gameLayerDestroyedList, p_behaviorList, p_remoteInfo, p_groupInterface, p_gdName, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_gdObject, p_animationBehavior, p_resetAnimationBehavior);
    if jexc != 0 { return 0; }
    return this;
}
GDCustomGameLayer__m_onMeasure_0 :: proc(this: i64) -&gt; i64 {
        l_textInterface: i64 = (jr_aget(GDCustomGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0));
        if jexc != 0 { return 0; }
        jsetf_width(GDCustomGameLayer__uget_gdObject(this), ji((jd2f(jd(jf(jm_getWidth_0(l_textInterface)) / jf(GDCustomGameLayer__uget_scale(this)))))));
        if jexc != 0 { return 0; }
        jsetf_height(GDCustomGameLayer__uget_gdObject(this), jm_getFontHeight_0(l_textInterface));
        if jexc != 0 { return 0; }
        jm_setWidth_1(this, jgetf_width(GDCustomGameLayer__uget_gdObject(this)));
        if jexc != 0 { return 0; }
        jm_setHeight_1(this, jgetf_height(GDCustomGameLayer__uget_gdObject(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDCustomGameLayer__m_upp_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}
GDCustomGameLayer__m_leftp_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}
GDCustomGameLayer__m_rightp_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}
GDCustomGameLayer__m_reset_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}
GDCustomGameLayer__m_terrainMove_4 :: proc(this: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_dx: i64, p_dy: i64) -&gt; i64 {
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_dx: i64 = p_dx;
    l_dy: i64 = p_dy;
    return 0;
}
GDCustomGameLayer__m_terrainEvent_5 :: proc(this: i64, p_dx: i64, p_dy: i64, p_geographicMapInterfaceArray: i64, p_geographicMapCellTypeArray: i64, p_geographicMapCellPosition: i64) -&gt; i64 {
    l_dx: i64 = p_dx;
    l_dy: i64 = p_dy;
    l_geographicMapInterfaceArray: i64 = p_geographicMapInterfaceArray;
    l_geographicMapCellTypeArray: i64 = p_geographicMapCellTypeArray;
    l_geographicMapCellPosition: i64 = p_geographicMapCellPosition;
    return 0;
}
GDCustomGameLayer__m_setValue_1 :: proc(this: i64, p_value: i64) -&gt; i64 {
    l_value: i64 = p_value;
        jm_setValue_1((jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(this))), l_value);
        if jexc != 0 { return 0; }
    return 0;
}
GDCustomGameLayer__m_Value_0 :: proc(this: i64) -&gt; i64 {
        { return jm_Value_0((jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(this)))); }
    return 0;
}
</xsl:text><xsl:for-each select="layouts"><xsl:text>GDCustomGameLayer__m_handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text></xsl:for-each><xsl:text>
</xsl:text>
</xsl:template></xsl:stylesheet>
