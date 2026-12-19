<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *objectsGroupsAsString=,</xsl:text><xsl:value-of select="$name0"/><xsl:text>,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.layer.SoftJoystickInterface
// jimport org.allbinary.game.layer.SWTUtil
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDObjectFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.logic.NullUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory extends Object
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory logUtil commonStrings stringUtil pointFactory basicColorUtil gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sinit = 1;
    Object__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_gdBehaviorUtil(this, GDBehaviorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit();
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__initFields(this);
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_logUtil(this), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDObjectFactoryList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory(this));
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__m_getEnemyIndex_1 :: proc(this: i64, p_name: i64) -&gt; i64 {
    l_name: i64 = p_name;
        if jt(jb(l_name == jgetf_INVADER1_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)))) {
            { return 0; }
        } else if jt(jb(l_name == jgetf_INVADER2_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)))) {
            { return 1; }
        } else if jt(jb(l_name == jgetf_INVADER3_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)))) {
            { return 2; }
        }
        jthrow(RuntimeException__new_1(jr_concat(jr_str("Missing index for Name: "), l_name)));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__m_getEnemyName_1 :: proc(this: i64, p_name: i64) -&gt; i64 {
    l_name: i64 = p_name;
        if jt(jb(l_name == jgetf_INVADER1_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)))) {
            { return jgetf_INVADER1_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)); }
        } else if jt(jb(l_name == jgetf_INVADER2_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)))) {
            { return jgetf_INVADER2_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)); }
        } else if jt(jb(l_name == jgetf_INVADER3_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)))) {
            { return jgetf_INVADER3_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)); }
        } else if jt(jm_equals_1(l_name, jgetf_INVADER1_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)))) {
            { return jgetf_INVADER1_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)); }
        } else if jt(jm_equals_1(l_name, jgetf_INVADER2_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)))) {
            { return jgetf_INVADER2_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)); }
        } else if jt(jm_equals_1(l_name, jgetf_INVADER3_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)))) {
            { return jgetf_INVADER3_OBJECT_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_globals(this)); }
        }
        jthrow(RuntimeException__new_1(jr_concat(jr_str("Missing Name: "), l_name)));
        if jexc != 0 { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name0"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name0"/><xsl:text> jouter stringUtil tsUtil
// jouter </xsl:text><xsl:value-of select="$name0"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name0"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name0"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name0"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name0"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name0"/><xsl:text>__init_5 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64, p_type: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
    l_type: i64 = p_type;
            GDObject__init_4(this, l_width, l_height, l_name, l_type);
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name0"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name0"/><xsl:text>__new_5 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64, p_type: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name0"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name0"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>__init_5(this, p_jouter, p_width, p_height, p_name, p_type);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name0"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name0"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name1"/><xsl:text> extends </xsl:text><xsl:value-of select="$name0"/><xsl:text>
// jfield </xsl:text><xsl:value-of select="$name1"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name1"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name1"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__sinit = 1;
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_arrayOf([]i64{jgetf_INVADER(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_globals(this))}));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            </xsl:text><xsl:value-of select="$name0"/><xsl:text>__init_5(this, p_jouter, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name1"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name1"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N67880 := true;
                for {
                    if !jfirst_N67880 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N67880 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N68032 := true;
                for {
                    if !jfirst_N68032 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N68032 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N68358 := true;
                for {
                    if !jfirst_N68358 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N68358 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name1"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name2"/><xsl:text> extends </xsl:text><xsl:value-of select="$name0"/><xsl:text>
// jfield </xsl:text><xsl:value-of select="$name2"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name2"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name2"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__sinit = 1;
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            </xsl:text><xsl:value-of select="$name0"/><xsl:text>__init_5(this, p_jouter, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name2"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name2"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N69427 := true;
                for {
                    if !jfirst_N69427 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N69427 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N69579 := true;
                for {
                    if !jfirst_N69579 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N69579 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N69905 := true;
                for {
                    if !jfirst_N69905 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N69905 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name2"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name2"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name3"/><xsl:text> extends </xsl:text><xsl:value-of select="$name0"/><xsl:text>
// jfield </xsl:text><xsl:value-of select="$name3"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name3"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name3"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__sinit = 1;
    </xsl:text><xsl:value-of select="$name0"/><xsl:text>__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            </xsl:text><xsl:value-of select="$name0"/><xsl:text>__init_5(this, p_jouter, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name3"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name3"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N70974 := true;
                for {
                    if !jfirst_N70974 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N70974 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N71126 := true;
                for {
                    if !jfirst_N71126 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N71126 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N71452 := true;
                for {
                    if !jfirst_N71452 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N71452 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name3"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name3"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name4"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name4"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name4"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name4"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_arrayOf([]i64{jgetf_SHIP(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_globals(this))}));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name4"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name4"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jr_aget(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N72611 := true;
                for {
                    if !jfirst_N72611 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N72611 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N72763 := true;
                for {
                    if !jfirst_N72763 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N72763 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N73089 := true;
                for {
                    if !jfirst_N73089 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N73089 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name4"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name4"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name5"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name5"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name5"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name5"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name5"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name5"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N74221 := true;
                for {
                    if !jfirst_N74221 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N74221 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N74373 := true;
                for {
                    if !jfirst_N74373 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N74373 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N74699 := true;
                for {
                    if !jfirst_N74699 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N74699 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name5"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name5"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name6"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name6"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name6"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name6"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name6"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name6"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name6"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name6"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name6"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N75831 := true;
                for {
                    if !jfirst_N75831 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N75831 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N75983 := true;
                for {
                    if !jfirst_N75983 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N75983 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N76309 := true;
                for {
                    if !jfirst_N76309 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N76309 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name6"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name6"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name6"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name7"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name7"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name7"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name7"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name7"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name7"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name7"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name7"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name7"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N77441 := true;
                for {
                    if !jfirst_N77441 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N77441 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N77593 := true;
                for {
                    if !jfirst_N77593 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N77593 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N77919 := true;
                for {
                    if !jfirst_N77919 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N77919 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name7"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name7"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name7"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name8"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name8"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name8"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name8"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name8"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name8"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name8"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name8"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name8"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N79051 := true;
                for {
                    if !jfirst_N79051 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N79051 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N79203 := true;
                for {
                    if !jfirst_N79203 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N79203 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N79529 := true;
                for {
                    if !jfirst_N79529 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N79529 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name8"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name8"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name8"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name9"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name9"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name9"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name9"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name9"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name9"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name9"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name9"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name9"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N80661 := true;
                for {
                    if !jfirst_N80661 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N80661 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N80813 := true;
                for {
                    if !jfirst_N80813 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N80813 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N81139 := true;
                for {
                    if !jfirst_N81139 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N81139 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name9"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name9"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name9"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name10"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name10"/><xsl:text> jouter globals stringUtil tsUtil
// jouter </xsl:text><xsl:value-of select="$name10"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name10"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name10"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name10"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name10"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name10"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name10"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name10"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name10"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name10"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name10"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name10"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}

// jclass </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name10"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name11"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name11"/><xsl:text> jouter globals stringUtil tsUtil
// jouter </xsl:text><xsl:value-of select="$name11"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name11"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name11"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name11"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name11"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name11"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name11"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name11"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name11"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name11"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name11"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name11"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}

// jclass </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name11"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name12"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name12"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name12"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name12"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name12"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name12"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name12"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name12"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name12"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N83511 := true;
                for {
                    if !jfirst_N83511 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N83511 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N83663 := true;
                for {
                    if !jfirst_N83663 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N83663 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N83989 := true;
                for {
                    if !jfirst_N83989 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N83989 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name12"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name12"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name12"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name13"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name13"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name13"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name13"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name13"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name13"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name13"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name13"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name13"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N85121 := true;
                for {
                    if !jfirst_N85121 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N85121 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N85273 := true;
                for {
                    if !jfirst_N85273 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N85273 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N85599 := true;
                for {
                    if !jfirst_N85599 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N85599 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name13"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name13"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name13"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name14"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name14"/><xsl:text> jouter globals stringUtil tsUtil
// jouter </xsl:text><xsl:value-of select="$name14"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name14"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name14"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name14"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name14"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name14"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name14"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name14"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name14"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name14"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name14"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name14"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}

// jclass </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name14"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name15"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name15"/><xsl:text> jouter globals stringUtil tsUtil
// jouter </xsl:text><xsl:value-of select="$name15"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name15"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name15"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name15"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name15"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name15"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name15"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name15"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name15"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name15"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name15"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name15"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}

// jclass </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name15"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name16"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name16"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name16"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name16"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name16"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name16"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name16"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name16"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name16"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N87971 := true;
                for {
                    if !jfirst_N87971 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N87971 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N88123 := true;
                for {
                    if !jfirst_N88123 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N88123 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N88449 := true;
                for {
                    if !jfirst_N88449 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N88449 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name16"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name16"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name16"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.layer.SoftJoystickInterface
// jimport org.allbinary.game.layer.SWTUtil
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDObjectFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.logic.NullUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory extends Object
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory logUtil commonStrings stringUtil pointFactory basicColorUtil gdBehaviorUtil gdUtil gameGlobals gdExtensionGDNodes globals </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sinit = 1;
    Object__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_gdBehaviorUtil(this, GDBehaviorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectFactory(this, </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__new_1(this));
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit();
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__initFields(this);
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_logUtil(this), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Enemy extends GDObject
// jfield Enemy jouter stringUtil tsUtil
// jouter Enemy GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
Enemy__sinit: i64 = 0;
Enemy__clinit :: proc() -&gt; i64 {
    if Enemy__sinit != 0 { return 0; }
    Enemy__sinit = 1;
    GDObject__clinit();
    return 0;
}
Enemy__initFields :: proc(this: i64) -&gt; i64 {
    Enemy__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    Enemy__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
Enemy__init_5 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64, p_type: i64) -&gt; i64 {
    Enemy__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
    l_type: i64 = p_type;
            GDObject__init_4(this, l_width, l_height, l_name, l_type);
            if jexc != 0 { return 0; }
            Enemy__initFields(this);
    return 0;
}
Enemy__new_5 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64, p_type: i64) -&gt; i64 {
    Enemy__clinit();
    this := jnew(jcid_Enemy, jsize_Enemy);
    Enemy__init_5(this, p_jouter, p_width, p_height, p_name, p_type);
    if jexc != 0 { return 0; }
    return this;
}
Enemy__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(Enemy__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name1"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name1"/><xsl:text> jouter globals stringUtil tsUtil ANIMATION_NAMES
// jouter </xsl:text><xsl:value-of select="$name1"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name1"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_ANIMATION_NAMES(this, jr_newArray(0));
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name1"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name1"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name1"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
            { return jgetf_EMPTY_STRING(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_stringUtil(this)); }
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N67916 := true;
                for {
                    if !jfirst_N67916 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N67916 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            if true {
                l_index: i64 = 0;
                jfirst_N68068 := true;
                for {
                    if !jfirst_N68068 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N68068 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jm_compareTo_2(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_tsUtil(this), jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index), l_animationName) == 0)) {
                    { return jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index); }
                }
                }
            }
            if jexc != 0 { return 0; }
            jthrow(RuntimeException__new_1(l_animationName));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -&gt; i64 {
    l_animationName: i64 = p_animationName;
            l_size: i64 = jr_alen(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this));
            if true {
                l_index: i64 = 0;
                jfirst_N68394 := true;
                for {
                    if !jfirst_N68394 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N68394 = false;
                    if !jt(jb(l_index &lt; l_size)) { break; }
                if jt(jb(jr_aget(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this), l_index) == l_animationName)) {
                    if jt(jb(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_animation(this) != l_index)) {
                        </xsl:text><xsl:value-of select="$name1"/><xsl:text>__uset_animation(this, l_index);
                        { return 1; }
                    } else if jt(jb(jr_alen(</xsl:text><xsl:value-of select="$name1"/><xsl:text>__uget_ANIMATION_NAMES(this)) == 1)) {
                        { return 1; }
                    } else {
                        { return 0; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name1"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name2"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name2"/><xsl:text> jouter globals stringUtil tsUtil
// jouter </xsl:text><xsl:value-of select="$name2"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name2"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name2"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name2"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name2"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name2"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}

// jclass </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name2"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name3"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name3"/><xsl:text> jouter globals stringUtil tsUtil
// jouter </xsl:text><xsl:value-of select="$name3"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name3"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name3"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name3"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name3"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name3"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}

// jclass </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name3"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name4"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name4"/><xsl:text> jouter globals stringUtil tsUtil
// jouter </xsl:text><xsl:value-of select="$name4"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name4"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name4"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name4"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name4"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name4"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}

// jclass </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name4"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

// jclass </xsl:text><xsl:value-of select="$name5"/><xsl:text> extends GDObject
// jfield </xsl:text><xsl:value-of select="$name5"/><xsl:text> jouter globals stringUtil tsUtil
// jouter </xsl:text><xsl:value-of select="$name5"/><xsl:text> GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name5"/><xsl:text>__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__sinit = 1;
    GDObject__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__initFields :: proc(this: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__uset_tsUtil(this, TsUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__m_reset_0 :: proc(this: i64) -&gt; i64 {
            jm_reset_0(</xsl:text><xsl:value-of select="$name5"/><xsl:text>__uget_initialVariables(this));
            if jexc != 0 { return 0; }
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__init_4 :: proc(this: i64, p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__uset_jouter(this, p_jouter);
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            GDObject__init_4(this, l_width, l_height, l_name, jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()));
            if jexc != 0 { return 0; }
            </xsl:text><xsl:value-of select="$name5"/><xsl:text>__initFields(this);
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>__new_4 :: proc(p_jouter: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name5"/><xsl:text>, jsize_</xsl:text><xsl:value-of select="$name5"/><xsl:text>);
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>__init_4(this, p_jouter, p_width, p_height, p_name);
    if jexc != 0 { return 0; }
    return this;
}

// jclass </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory extends GDObjectFactory
// jfield </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory jouter
// jouter </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__sinit: i64 = 0;
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__clinit :: proc() -&gt; i64 {
    if </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__sinit != 0 { return 0; }
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__sinit = 1;
    GDObjectFactory__clinit();
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__init_1 :: proc(this: i64, p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__uset_jouter(this, p_jouter);
    GDObjectFactory__init_0(this);
    if jexc != 0 { return 0; }
    return </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__initFields(this);
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__new_1 :: proc(p_jouter: i64) -&gt; i64 {
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__clinit();
    this := jnew(jcid_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory, jsize_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory);
    </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__init_1(this, p_jouter);
    if jexc != 0 { return 0; }
    return this;
}
</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDObjectClassGDObjectFactory__m_get_3 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64) -&gt; i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
            { return </xsl:text><xsl:value-of select="$name5"/><xsl:text>__new_4(this, l_width, l_height, l_name); }
    return 0;
}

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
