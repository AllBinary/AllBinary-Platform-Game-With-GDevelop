<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.color.BasicColorSetUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil

// jclass GDGlobalsSpecialAnimation extends GDSpecialAnimation
// jfield GDGlobalsSpecialAnimation nullUtil arrayUtil pointFactory gdUtil gameGlobals gdExtensionGDNodes
GDGlobalsSpecialAnimation__sinit: i64 = 0;
GDGlobalsSpecialAnimation__sv_instance: i64 = 0;
GDGlobalsSpecialAnimation__sget_instance :: proc() -&gt; i64 { GDGlobalsSpecialAnimation__clinit(); return GDGlobalsSpecialAnimation__sv_instance; }
GDGlobalsSpecialAnimation__sset_instance :: proc(v: i64) -&gt; i64 { GDGlobalsSpecialAnimation__clinit(); GDGlobalsSpecialAnimation__sv_instance = v; return v; }
GDGlobalsSpecialAnimation__clinit :: proc() -&gt; i64 {
    if GDGlobalsSpecialAnimation__sinit != 0 { return 0; }
    GDGlobalsSpecialAnimation__sinit = 1;
    GDSpecialAnimation__clinit();
    GDGlobalsSpecialAnimation__sv_instance = GDGlobalsSpecialAnimation__new_0();
    return 0;
}
GDGlobalsSpecialAnimation__initFields :: proc(this: i64) -&gt; i64 {
    GDGlobalsSpecialAnimation__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsSpecialAnimation__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsSpecialAnimation__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsSpecialAnimation__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsSpecialAnimation__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalsSpecialAnimation__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGlobalsSpecialAnimation__s_getInstance_0 :: proc() -&gt; i64 {
    GDGlobalsSpecialAnimation__clinit();
        { return GDGlobalsSpecialAnimation__sget_instance(); }
    return 0;
}
GDGlobalsSpecialAnimation__init_0 :: proc(this: i64) -&gt; i64 {
    GDSpecialAnimation__init_0(this);
    if jexc != 0 { return 0; }
    GDGlobalsSpecialAnimation__initFields(this);
        jm_putF_3(GDGlobalsSpecialAnimation__uget_logUtil(this), jgetf_CONSTRUCTOR(GDGlobalsSpecialAnimation__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDGlobalsSpecialAnimation__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGlobalsSpecialAnimation__new_0 :: proc() -&gt; i64 {
    GDGlobalsSpecialAnimation__clinit();
    this := jnew(jcid_GDGlobalsSpecialAnimation, jsize_GDGlobalsSpecialAnimation);
    GDGlobalsSpecialAnimation__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGlobalsSpecialAnimation__m_process_1 :: proc(this: i64, p_timeDelta: i64) -&gt; i64 {
    l_timeDelta: i64 = p_timeDelta;
        for {
            l_size: i64 = 0;
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGlobalsSpecialAnimation__uget_logUtil(this), jgetf_EXCEPTION(GDGlobalsSpecialAnimation__uget_commonStrings(this)), this, jgetf_PROCESS(GDGlobalsSpecialAnimation__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGlobalsSpecialAnimation__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_basicColorUtil: i64 = BasicColorSetUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_setBasicColorP3_3(l_basicColorUtil, l_graphics, jgetf_RED(BasicColorFactory__s_getInstance_0()), jm_intValue_0(jgetf_RED(BasicColorFactory__s_getInstance_0())));
        if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
