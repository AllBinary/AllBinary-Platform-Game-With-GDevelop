<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.BaseGDNodeStats
// jimport org.allbinary.game.layout.GDNodeStatsFactory
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil

// jclass GDExtensionGDNodes extends SpecialAnimation
// jfield GDExtensionGDNodes stringUtil nullUtil arrayUtil gdUtil gameGlobals gdNodeStatsFactory
GDExtensionGDNodes__sinit: i64 = 0;
GDExtensionGDNodes__sv_instance: i64 = 0;
GDExtensionGDNodes__sget_instance :: proc() -&gt; i64 { GDExtensionGDNodes__clinit(); return GDExtensionGDNodes__sv_instance; }
GDExtensionGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GDExtensionGDNodes__clinit(); GDExtensionGDNodes__sv_instance = v; return v; }
GDExtensionGDNodes__clinit :: proc() -&gt; i64 {
    if GDExtensionGDNodes__sinit != 0 { return 0; }
    GDExtensionGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GDExtensionGDNodes__sv_instance = GDExtensionGDNodes__new_0();
    return 0;
}
GDExtensionGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GDExtensionGDNodes__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDExtensionGDNodes__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDExtensionGDNodes__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDExtensionGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDExtensionGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDExtensionGDNodes__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDExtensionGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GDExtensionGDNodes__clinit();
        { return GDExtensionGDNodes__sget_instance(); }
    return 0;
}
GDExtensionGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GDExtensionGDNodes__initFields(this);
        for {
            jm_putF_3(GDExtensionGDNodes__uget_logUtil(this), jgetf_START(GDExtensionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDExtensionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            jm_putF_3(GDExtensionGDNodes__uget_logUtil(this), jgetf_END(GDExtensionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDExtensionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDExtensionGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GDExtensionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDExtensionGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDExtensionGDNodes__new_0 :: proc() -&gt; i64 {
    GDExtensionGDNodes__clinit();
    this := jnew(jcid_GDExtensionGDNodes, jsize_GDExtensionGDNodes);
    GDExtensionGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDExtensionGDNodes__m_mod_2 :: proc(this: i64, p_value: i64, p_mod: i64) -&gt; i64 {
    l_value: i64 = p_value;
    l_mod: i64 = p_mod;
        { return jirem(l_value, l_mod); }
    return 0;
}
GDExtensionGDNodes__m_round_1 :: proc(this: i64, p_value: i64) -&gt; i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDExtensionGDNodes__m_round_b_1 :: proc(this: i64, p_value: i64) -&gt; i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDExtensionGDNodes__m_round_c_1 :: proc(this: i64, p_value: i64) -&gt; i64 {
    l_value: i64 = p_value;
        { return jd2f(jl2d(Math__s_roundFloat_1(l_value))); }
    return 0;
}
GDExtensionGDNodes__m_GetArgumentAsNumber_1 :: proc(this: i64, p_value: i64) -&gt; i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
