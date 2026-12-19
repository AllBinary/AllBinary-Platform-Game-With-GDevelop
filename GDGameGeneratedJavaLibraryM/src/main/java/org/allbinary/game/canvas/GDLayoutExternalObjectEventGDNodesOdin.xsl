<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.game.layout.GDUtil

// jclass GD0SpecialAnimationExternalObjectEventGDNodes extends SpecialAnimation
// jfield GD0SpecialAnimationExternalObjectEventGDNodes stringUtil nullUtil arrayUtil gameTickDisplayInfoSingleton smallIntegerSingletonFactory objectStrings gdUtil gameGlobals gdExtensionGDNodes globals
GD0SpecialAnimationExternalObjectEventGDNodes__sinit: i64 = 0;
GD0SpecialAnimationExternalObjectEventGDNodes__sv_instance: i64 = 0;
GD0SpecialAnimationExternalObjectEventGDNodes__sget_instance :: proc() -&gt; i64 { GD0SpecialAnimationExternalObjectEventGDNodes__clinit(); return GD0SpecialAnimationExternalObjectEventGDNodes__sv_instance; }
GD0SpecialAnimationExternalObjectEventGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD0SpecialAnimationExternalObjectEventGDNodes__clinit(); GD0SpecialAnimationExternalObjectEventGDNodes__sv_instance = v; return v; }
GD0SpecialAnimationExternalObjectEventGDNodes__clinit :: proc() -&gt; i64 {
    if GD0SpecialAnimationExternalObjectEventGDNodes__sinit != 0 { return 0; }
    GD0SpecialAnimationExternalObjectEventGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD0SpecialAnimationExternalObjectEventGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD0SpecialAnimationExternalObjectEventGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationExternalObjectEventGDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalObjectEventGDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalObjectEventGDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalObjectEventGDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalObjectEventGDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalObjectEventGDNodes__uset_objectStrings(this, GDObjectStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalObjectEventGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalObjectEventGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalObjectEventGDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalObjectEventGDNodes__uset_globals(this, GD0SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD0SpecialAnimationExternalObjectEventGDNodes__clinit();
        if jt(jb(GD0SpecialAnimationExternalObjectEventGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD0SpecialAnimationExternalObjectEventGDNodes__sset_instance(GD0SpecialAnimationExternalObjectEventGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD0SpecialAnimationExternalObjectEventGDNodes__sget_instance(); }
    return 0;
}
GD0SpecialAnimationExternalObjectEventGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD0SpecialAnimationExternalObjectEventGDNodes__initFields(this);
        for {
            jm_putF_3(GD0SpecialAnimationExternalObjectEventGDNodes__uget_logUtil(this), jgetf_START(GD0SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            jm_putF_3(GD0SpecialAnimationExternalObjectEventGDNodes__uget_logUtil(this), jgetf_END(GD0SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD0SpecialAnimationExternalObjectEventGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD0SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationExternalObjectEventGDNodes__new_0 :: proc() -&gt; i64 {
    GD0SpecialAnimationExternalObjectEventGDNodes__clinit();
    this := jnew(jcid_GD0SpecialAnimationExternalObjectEventGDNodes, jsize_GD0SpecialAnimationExternalObjectEventGDNodes);
    GD0SpecialAnimationExternalObjectEventGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.game.layout.GDObjectStrings
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.CollidableCompositeLayer
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.game.layout.GDUtil

// jclass GD1SpecialAnimationExternalObjectEventGDNodes extends SpecialAnimation
// jfield GD1SpecialAnimationExternalObjectEventGDNodes stringUtil nullUtil arrayUtil gameTickDisplayInfoSingleton smallIntegerSingletonFactory objectStrings gdUtil gameGlobals gdExtensionGDNodes globals
GD1SpecialAnimationExternalObjectEventGDNodes__sinit: i64 = 0;
GD1SpecialAnimationExternalObjectEventGDNodes__sv_instance: i64 = 0;
GD1SpecialAnimationExternalObjectEventGDNodes__sget_instance :: proc() -&gt; i64 { GD1SpecialAnimationExternalObjectEventGDNodes__clinit(); return GD1SpecialAnimationExternalObjectEventGDNodes__sv_instance; }
GD1SpecialAnimationExternalObjectEventGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD1SpecialAnimationExternalObjectEventGDNodes__clinit(); GD1SpecialAnimationExternalObjectEventGDNodes__sv_instance = v; return v; }
GD1SpecialAnimationExternalObjectEventGDNodes__clinit :: proc() -&gt; i64 {
    if GD1SpecialAnimationExternalObjectEventGDNodes__sinit != 0 { return 0; }
    GD1SpecialAnimationExternalObjectEventGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD1SpecialAnimationExternalObjectEventGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD1SpecialAnimationExternalObjectEventGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD1SpecialAnimationExternalObjectEventGDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalObjectEventGDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalObjectEventGDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalObjectEventGDNodes__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalObjectEventGDNodes__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalObjectEventGDNodes__uset_objectStrings(this, GDObjectStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalObjectEventGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalObjectEventGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalObjectEventGDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalObjectEventGDNodes__uset_globals(this, GD1SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD1SpecialAnimationExternalObjectEventGDNodes__clinit();
        if jt(jb(GD1SpecialAnimationExternalObjectEventGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD1SpecialAnimationExternalObjectEventGDNodes__sset_instance(GD1SpecialAnimationExternalObjectEventGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD1SpecialAnimationExternalObjectEventGDNodes__sget_instance(); }
    return 0;
}
GD1SpecialAnimationExternalObjectEventGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD1SpecialAnimationExternalObjectEventGDNodes__initFields(this);
        for {
            jm_putF_3(GD1SpecialAnimationExternalObjectEventGDNodes__uget_logUtil(this), jgetf_START(GD1SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            jm_putF_3(GD1SpecialAnimationExternalObjectEventGDNodes__uget_logUtil(this), jgetf_END(GD1SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD1SpecialAnimationExternalObjectEventGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD1SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationExternalObjectEventGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationExternalObjectEventGDNodes__new_0 :: proc() -&gt; i64 {
    GD1SpecialAnimationExternalObjectEventGDNodes__clinit();
    this := jnew(jcid_GD1SpecialAnimationExternalObjectEventGDNodes, jsize_GD1SpecialAnimationExternalObjectEventGDNodes);
    GD1SpecialAnimationExternalObjectEventGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
