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
// jimport javax.microedition.lcdui.Image
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
// jimport org.allbinary.game.gd.resource.GDResources
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.image.ImageCache
// jimport org.allbinary.image.ImageCacheFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.system.PlatformAssetManager
// jimport org.allbinary.media.image.ImageCopyUtil
// jimport org.allbinary.media.image.ImageScaleUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.util.ABHashtable
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.logic.NullUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources extends SpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources imageCopyUtil imageScaleUtil imageCache gdResources platformAssetManager animationInterfaceFactoryInterfaceFactory </xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sinit = 1;
    SpecialAnimation__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_imageCopyUtil(this, ImageCopyUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_imageScaleUtil(this, ImageScaleUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_imageCache(this, ImageCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_gdResources(this, GDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_platformAssetManager(this, PlatformAssetManager__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_animationInterfaceFactoryInterfaceFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit();
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_getEnemyWidth_1 :: proc(this: i64, p_createIndex: i64) -&gt; i64 {
    l_createIndex: i64 = p_createIndex;
        { return ji((jm_getWidth_0(jr_aget((jm_get_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList(this), l_createIndex)), 0)))); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_getEnemyHeight_1 :: proc(this: i64, p_createIndex: i64) -&gt; i64 {
    l_createIndex: i64 = p_createIndex;
        { return ji((jm_getHeight_0(jr_aget((jm_get_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList(this), l_createIndex)), 0)))); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name6"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name6"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name7"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name7"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name8"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name8"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name9"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name9"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name12"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name12"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name13"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name13"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name16"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name16"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__initFields(this);
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_logUtil(this), jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        l_pointFactory: i64 = PointFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_hashTable: i64 = jm_getHashtableP_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this));
        if jexc != 0 { return 0; }
        l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_scaleLayout: i64 = 1;
        l_scaleTouchButtons: i64 = jd(1.0);
        l_size: i64 = 0;
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_A18_25_SPACE_SHIPS_05(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_INVADER1_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_A18_25_SPACE_SHIPS_29(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_INVADER2_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_A18_25_SPACE_SHIPS_44(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_INVADER3_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_PLAYER_18_25_SPACE_SHIPS_46(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_SHIP_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_BG_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_BACKGROUND_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_LASER(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name6"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_BULLET_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_LEFT(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name7"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_LEFT_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_RIGHT(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name8"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_RIGHT_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_FIRE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name9"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_FIRE_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), 0, 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), 0, 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_SPACESTATION_002(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name12"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name12"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_BOMB(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name13"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_BOMB_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), 0, 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), 0, 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_BASE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name16"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_BASE_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name16"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>ImageArrayList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_validateSprites_3 :: proc(this: i64, p_name: i64, p_resourceArray: i64, p_imageArray: i64) -&gt; i64 {
    l_name: i64 = p_name;
    l_resourceArray: i64 = p_resourceArray;
    l_imageArray: i64 = p_imageArray;
        l_commonSeps: i64 = CommonSeps__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(l_imageArray);
        l_image: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N75767 := true;
            for {
                if !jfirst_N75767 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N75767 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_image = jr_aget(l_imageArray, l_index);
            if jexc != 0 { break; }
            if jt(jb(jt(jb(jm_getWidth_0(l_image) &gt; jm_getHeight_0(l_image))) &amp;&amp; jt(jb(jlrem(jm_getWidth_0(l_image), jm_getHeight_0(l_image)) != 0)))) {
                jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_logUtil(this), jm_toString_0(jm_appendint_1(jm_append_1(jm_appendint_1(jm_append_1(jm_appendint_1(StringMaker__new_0(), l_index), l_name), ji(jm_getWidth_0(l_image))), jgetf_COLON(l_commonSeps)), ji(jm_getHeight_0(l_image)))), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_commonStrings(this)), Exception__new_0());
                if jexc != 0 { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Image
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil
// jimport org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources
// jimport org.allbinary.game.gd.resource.GDResources
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.image.ImageCache
// jimport org.allbinary.image.ImageCacheFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.system.PlatformAssetManager
// jimport org.allbinary.media.image.ImageCopyUtil
// jimport org.allbinary.media.image.ImageScaleUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.util.ABHashtable
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.logic.NullUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources extends SpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources imageCopyUtil imageScaleUtil imageCache gdResources platformAssetManager animationInterfaceFactoryInterfaceFactory </xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray </xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray </xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle </xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sinit = 1;
    SpecialAnimation__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_imageCopyUtil(this, ImageCopyUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_imageScaleUtil(this, ImageScaleUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_imageCache(this, ImageCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_gdResources(this, GDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_platformAssetManager(this, PlatformAssetManager__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_animationInterfaceFactoryInterfaceFactory(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit();
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name1"/><xsl:text>Width_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_</xsl:text><xsl:value-of select="$name1"/><xsl:text>Height_1 :: proc(this: i64, p_index: i64) -&gt; i64 {
    l_index: i64 = p_index;
        { return jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this), l_index)); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__initFields(this);
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_logUtil(this), jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        l_pointFactory: i64 = PointFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_hashTable: i64 = jm_getHashtableP_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this));
        if jexc != 0 { return 0; }
        l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_scaleLayout: i64 = 1;
        l_scaleTouchButtons: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
        if jexc != 0 { return 0; }
        l_size: i64 = 0;
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray(this, jr_arrayOf([]i64{jgetf_BG_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_gdResources(this))}));
        if jexc != 0 { return 0; }
        l_</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0: i64 = jm_getWithKey_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_imageCache(this), jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ResourceArray(this), 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this, jr_arrayOf([]i64{l_</xsl:text><xsl:value-of select="$name1"/><xsl:text>Image0}));
        if jexc != 0 { return 0; }
        jm_put_2(l_hashTable, jgetf_BACKGROUND_IMAGE_ARRAY_NAME(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory(this)), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), jm_getWidth_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this), 0)), jm_getHeight_0(jr_aget(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>ImageArray(this), 0))));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), 0, 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), 0, 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), 0, 0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle(this, Rectangle__new_3(jgetf_ZERO_ZERO(l_pointFactory), 0, 0));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__m_validateSprites_3 :: proc(this: i64, p_name: i64, p_resourceArray: i64, p_imageArray: i64) -&gt; i64 {
    l_name: i64 = p_name;
    l_resourceArray: i64 = p_resourceArray;
    l_imageArray: i64 = p_imageArray;
        l_commonSeps: i64 = CommonSeps__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(l_imageArray);
        l_image: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N68469 := true;
            for {
                if !jfirst_N68469 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68469 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_image = jr_aget(l_imageArray, l_index);
            if jexc != 0 { break; }
            if jt(jb(jt(jb(jm_getWidth_0(l_image) &gt; jm_getHeight_0(l_image))) &amp;&amp; jt(jb(jlrem(jm_getWidth_0(l_image), jm_getHeight_0(l_image)) != 0)))) {
                jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_logUtil(this), jm_toString_0(jm_appendint_1(jm_append_1(jm_appendint_1(jm_append_1(jm_appendint_1(StringMaker__new_0(), l_index), l_name), ji(jm_getWidth_0(l_image))), jgetf_COLON(l_commonSeps)), ji(jm_getHeight_0(l_image)))), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationImageResources__uget_commonStrings(this)), Exception__new_0());
                if jexc != 0 { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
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
