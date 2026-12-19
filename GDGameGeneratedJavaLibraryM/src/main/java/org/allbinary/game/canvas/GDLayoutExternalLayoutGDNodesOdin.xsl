<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts[position()-1 = <GD_CURRENT_INDEX>]"><xsl:variable name="index" select="count(preceding-sibling::layouts)"/><xsl:variable name="scene" select="."/><xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes extends SpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes globals layoutNameList layoutGDNodeList
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uset_layoutNameList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uset_layoutGDNodeList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__clinit();
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__m_createSpecialAnimationImageResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_logUtil(this), jr_concat(jr_strOf(jgetf_EXCEPTION_LABEL(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_commonStrings(this))), jr_str("GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources")), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__m_createSpecialAnimationGDResources_0 :: proc(this: i64) -&gt; i64 {
        for {
            { jreturn: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGDResources__s_getInstanceOrCreate_0(); if jexc != 0 { break; }; return jreturn; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__initFields(this);
        for {
            jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_logUtil(this), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_imageResources: i64 = jm_createSpecialAnimationImageResources_0(this);
            if jexc != 0 { break; }
            l_resources: i64 = jm_createSpecialAnimationGDResources_0(this);
            if jexc != 0 { break; }
</xsl:text><xsl:for-each select="/game/externalLayouts[associatedLayout=$scene/name]"><xsl:text>            jm_init_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>Game</xsl:text><xsl:value-of select="position()-1"/><xsl:text>ExternalLinkLayoutGDNode__s_getInstance_0(), l_imageResources, l_resources);
            if jexc != 0 { break; }
            jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_layoutNameList(this), jr_str("</xsl:text><xsl:value-of select="name"/><xsl:text>"));
            if jexc != 0 { break; }
            jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_layoutGDNodeList(this), jgetf_</xsl:text><xsl:value-of select="name"/><xsl:text>GDNode(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_globals(this)));
            if jexc != 0 { break; }
</xsl:text></xsl:for-each><xsl:text>            jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationExternalLayoutGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
