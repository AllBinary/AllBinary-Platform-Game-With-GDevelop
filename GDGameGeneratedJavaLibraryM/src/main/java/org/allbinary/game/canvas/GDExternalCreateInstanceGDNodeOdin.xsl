<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:template match="/game">
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:variable name="scene" select="layouts[position()=$index+1]"/>
<xsl:variable name="externals" select="externalLayouts[associatedLayout=$scene/name]"/>
<xsl:for-each select="$externals[last()]/instances[position()=$instance+1]">
<xsl:variable name="z"><xsl:choose>
<xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder"/></xsl:when>
<xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder+200"/></xsl:when>
<xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder+400"/></xsl:when>
<xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder+600"/></xsl:when>
<xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder+800"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown instance layer</xsl:message></xsl:otherwise>
</xsl:choose></xsl:variable>
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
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
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.BaseGDNodeStats
// jimport org.allbinary.game.layout.GDNodeStatsFactory
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance extends Object
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sinit = 1;
    Object__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uset_gdObjectsFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__clinit();
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__initFields(this);
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__m_init_2 :: proc(this: i64, p_imageResources: i64, p_resources: i64) -&gt; i64 {
    l_imageResources: i64 = p_imageResources;
    l_resources: i64 = p_resources;
        for {
            l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = </xsl:text><xsl:choose><xsl:when test="$index=1"><xsl:text>jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>));
            if jexc != 0 { break; }</xsl:text></xsl:when><xsl:otherwise>jd(1.0);</xsl:otherwise></xsl:choose><xsl:text>
            l_baseLayerScale: i64 = l_scale;
            l_abToGBUtil: i64 = ABToGBUtil__s_getInstance_0();
            if jexc != 0 { break; }
            l_allBinaryGameLayerManager: i64 = jgetf_allBinaryGameLayerManager(l_abToGBUtil);
            if jt(1) {
</xsl:text><xsl:choose><xsl:when test="number(width)!=0 and number(height)!=0"><xsl:text>                l_width: i64 = </xsl:text><xsl:value-of select="width"/><xsl:text>;
                l_height: i64 = </xsl:text><xsl:value-of select="height"/><xsl:text>;
</xsl:text></xsl:when><xsl:otherwise><xsl:text>                l_width: i64 = ji(jm_getWidth_0(jgetf_</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle(l_imageResources)));
                if jexc != 0 { break; }
                l_height: i64 = ji(jm_getHeight_0(jgetf_</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle(l_imageResources)));
                if jexc != 0 { break; }
</xsl:text></xsl:otherwise></xsl:choose><xsl:text>                l_customScale: i64 = jd(1.0);
                l_tempX: i64 = jd2f(jd(jf(</xsl:text><xsl:choose><xsl:when test="x &lt; 0 and floor(x)=x"><xsl:text>jd2f(jl2d((</xsl:text><xsl:value-of select="x"/><xsl:text>)))</xsl:text></xsl:when><xsl:otherwise><xsl:text>jd(</xsl:text><xsl:value-of select="format-number(x,'0.0######')"/><xsl:text>)</xsl:text></xsl:otherwise></xsl:choose><xsl:text>) * jf(l_baseLayerScale)));
                l_tempY: i64 = jd2f(jd(jf(</xsl:text><xsl:choose><xsl:when test="y &lt; 0 and floor(y)=y"><xsl:text>jd2f(jl2d((</xsl:text><xsl:value-of select="y"/><xsl:text>)))</xsl:text></xsl:when><xsl:otherwise><xsl:text>jd(</xsl:text><xsl:value-of select="format-number(y,'0.0######')"/><xsl:text>)</xsl:text></xsl:otherwise></xsl:choose><xsl:text>) * jf(l_baseLayerScale)));
                l_</xsl:text><xsl:value-of select="name"/><xsl:text>X: i64 = jr_d2i(l_tempX);
                l_</xsl:text><xsl:value-of select="name"/><xsl:text>Y: i64 = jr_d2i(l_tempY);
                if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_globals(this))) == jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_nullUtil(this)))) {
                    jm_ensureCapacity_1(jgetf_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_globals(this)), 1);
                    if jexc != 0 { break; }
                }
                l_</xsl:text><xsl:value-of select="name"/><xsl:text>: i64 = jm_get_3(jgetf_</xsl:text><xsl:value-of select="name"/><xsl:text>GDObjectFactory(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_gdObjectsFactory(this)), l_width, l_height, jgetf_</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_globals(this)));
                if jexc != 0 { break; }
                jm_set_4(l_</xsl:text><xsl:value-of select="name"/><xsl:text>, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), l_</xsl:text><xsl:value-of select="name"/><xsl:text>X, l_</xsl:text><xsl:value-of select="name"/><xsl:text>Y, </xsl:text><xsl:value-of select="$z"/><xsl:text>);
                if jexc != 0 { break; }
                jsetf_customScale(l_</xsl:text><xsl:value-of select="name"/><xsl:text>, l_customScale);
                l_index: i64 = jm_size_0(jgetf_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_globals(this)));
                if jexc != 0 { break; }
                l_stringBuilder: i64 = StringMaker__new_0();
                if jexc != 0 { break; }
                l_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer: i64 = jm_create_6(jgetf_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerFactory(l_resources), </xsl:text><xsl:value-of select="$index"/><xsl:text>, jm_toString_0(jm_appendint_1(jm_append_1(jm_append_1(l_stringBuilder, jgetf_</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_globals(this))), jgetf_UNDERSCORE(CommonSeps__s_getInstance_0())), l_index)), l_</xsl:text><xsl:value-of select="name"/><xsl:text>, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                if jexc != 0 { break; }
                jm_setAllBinaryGameLayerManager_1(l_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer, l_allBinaryGameLayerManager);
                if jexc != 0 { break; }
                jm_add_1(jgetf_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_globals(this)), l_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer);
                if jexc != 0 { break; }
                jm_add_1(jgetf_</xsl:text><xsl:value-of select="name"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_globals(this)), l_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer);
                if jexc != 0 { break; }
                jm_updateGDObject_1(l_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_gdUtil(this))));
                if jexc != 0 { break; }
                jm_insert_1(l_allBinaryGameLayerManager, l_</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer);
                if jexc != 0 { break; }
            }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
