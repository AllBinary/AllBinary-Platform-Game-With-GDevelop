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
// jimport org.json.me.JSONTokener
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.layer.behavior.PathFindingBehavior
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.media.audio.PlayerComposite
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.thread.PathFindingThreadPool
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.allbinary.game.layout.GDUtil

// jclass GD0SpecialAnimationExternalActionGDNodes extends SpecialAnimation
// jfield GD0SpecialAnimationExternalActionGDNodes gdUtil gameGlobals gdExtensionGDNodes abeClientInformation
GD0SpecialAnimationExternalActionGDNodes__sinit: i64 = 0;
GD0SpecialAnimationExternalActionGDNodes__sv_instance: i64 = 0;
GD0SpecialAnimationExternalActionGDNodes__sget_instance :: proc() -&gt; i64 { GD0SpecialAnimationExternalActionGDNodes__clinit(); return GD0SpecialAnimationExternalActionGDNodes__sv_instance; }
GD0SpecialAnimationExternalActionGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD0SpecialAnimationExternalActionGDNodes__clinit(); GD0SpecialAnimationExternalActionGDNodes__sv_instance = v; return v; }
GD0SpecialAnimationExternalActionGDNodes__clinit :: proc() -&gt; i64 {
    if GD0SpecialAnimationExternalActionGDNodes__sinit != 0 { return 0; }
    GD0SpecialAnimationExternalActionGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD0SpecialAnimationExternalActionGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD0SpecialAnimationExternalActionGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationExternalActionGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalActionGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalActionGDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationExternalActionGDNodes__uset_abeClientInformation(this, GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION());
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationExternalActionGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD0SpecialAnimationExternalActionGDNodes__clinit();
        if jt(jb(GD0SpecialAnimationExternalActionGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD0SpecialAnimationExternalActionGDNodes__sset_instance(GD0SpecialAnimationExternalActionGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD0SpecialAnimationExternalActionGDNodes__sget_instance(); }
    return 0;
}
GD0SpecialAnimationExternalActionGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD0SpecialAnimationExternalActionGDNodes__initFields(this);
        for {
            jm_putF_3(GD0SpecialAnimationExternalActionGDNodes__uget_logUtil(this), jgetf_START(GD0SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_scale: i64 = jgetf_scale(GD0LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = jd(1.0);
            jm_putF_3(GD0SpecialAnimationExternalActionGDNodes__uget_logUtil(this), jgetf_END(GD0SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD0SpecialAnimationExternalActionGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD0SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationExternalActionGDNodes__new_0 :: proc() -&gt; i64 {
    GD0SpecialAnimationExternalActionGDNodes__clinit();
    this := jnew(jcid_GD0SpecialAnimationExternalActionGDNodes, jsize_GD0SpecialAnimationExternalActionGDNodes);
    GD0SpecialAnimationExternalActionGDNodes__init_0(this);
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
// jimport org.json.me.JSONTokener
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.layer.behavior.PathFindingBehavior
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.media.audio.PlayerComposite
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.thread.PathFindingThreadPool
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.allbinary.game.layout.GDUtil

// jclass GD1SpecialAnimationExternalActionGDNodes extends SpecialAnimation
// jfield GD1SpecialAnimationExternalActionGDNodes gdUtil gameGlobals gdExtensionGDNodes abeClientInformation
GD1SpecialAnimationExternalActionGDNodes__sinit: i64 = 0;
GD1SpecialAnimationExternalActionGDNodes__sv_instance: i64 = 0;
GD1SpecialAnimationExternalActionGDNodes__sget_instance :: proc() -&gt; i64 { GD1SpecialAnimationExternalActionGDNodes__clinit(); return GD1SpecialAnimationExternalActionGDNodes__sv_instance; }
GD1SpecialAnimationExternalActionGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD1SpecialAnimationExternalActionGDNodes__clinit(); GD1SpecialAnimationExternalActionGDNodes__sv_instance = v; return v; }
GD1SpecialAnimationExternalActionGDNodes__clinit :: proc() -&gt; i64 {
    if GD1SpecialAnimationExternalActionGDNodes__sinit != 0 { return 0; }
    GD1SpecialAnimationExternalActionGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD1SpecialAnimationExternalActionGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD1SpecialAnimationExternalActionGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD1SpecialAnimationExternalActionGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalActionGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalActionGDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationExternalActionGDNodes__uset_abeClientInformation(this, GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION());
    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationExternalActionGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD1SpecialAnimationExternalActionGDNodes__clinit();
        if jt(jb(GD1SpecialAnimationExternalActionGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD1SpecialAnimationExternalActionGDNodes__sset_instance(GD1SpecialAnimationExternalActionGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD1SpecialAnimationExternalActionGDNodes__sget_instance(); }
    return 0;
}
GD1SpecialAnimationExternalActionGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD1SpecialAnimationExternalActionGDNodes__initFields(this);
        for {
            jm_putF_3(GD1SpecialAnimationExternalActionGDNodes__uget_logUtil(this), jgetf_START(GD1SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_scale: i64 = jgetf_scale(GD1LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
            if jexc != 0 { break; }
            jm_putF_3(GD1SpecialAnimationExternalActionGDNodes__uget_logUtil(this), jgetf_END(GD1SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD1SpecialAnimationExternalActionGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD1SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationExternalActionGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationExternalActionGDNodes__new_0 :: proc() -&gt; i64 {
    GD1SpecialAnimationExternalActionGDNodes__clinit();
    this := jnew(jcid_GD1SpecialAnimationExternalActionGDNodes, jsize_GD1SpecialAnimationExternalActionGDNodes);
    GD1SpecialAnimationExternalActionGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
