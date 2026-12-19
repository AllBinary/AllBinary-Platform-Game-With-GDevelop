<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *instancesAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Image
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GDGlobalSpecialAnimationResources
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
// jimport org.allbinary.util.ABHashtable
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.logic.NullUtil

// jclass GDGlobalSpecialAnimationImageResources extends SpecialAnimation
// jfield GDGlobalSpecialAnimationImageResources imageCopyUtil imageScaleUtil imageCache gdResources animationInterfaceFactoryInterfaceFactory platformAssetManager
GDGlobalSpecialAnimationImageResources__sinit: i64 = 0;
GDGlobalSpecialAnimationImageResources__sv_instance: i64 = 0;
GDGlobalSpecialAnimationImageResources__sget_instance :: proc() -&gt; i64 { GDGlobalSpecialAnimationImageResources__clinit(); return GDGlobalSpecialAnimationImageResources__sv_instance; }
GDGlobalSpecialAnimationImageResources__sset_instance :: proc(v: i64) -&gt; i64 { GDGlobalSpecialAnimationImageResources__clinit(); GDGlobalSpecialAnimationImageResources__sv_instance = v; return v; }
GDGlobalSpecialAnimationImageResources__clinit :: proc() -&gt; i64 {
    if GDGlobalSpecialAnimationImageResources__sinit != 0 { return 0; }
    GDGlobalSpecialAnimationImageResources__sinit = 1;
    SpecialAnimation__clinit();
    GDGlobalSpecialAnimationImageResources__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GDGlobalSpecialAnimationImageResources__initFields :: proc(this: i64) -&gt; i64 {
    GDGlobalSpecialAnimationImageResources__uset_imageCopyUtil(this, ImageCopyUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalSpecialAnimationImageResources__uset_imageScaleUtil(this, ImageScaleUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalSpecialAnimationImageResources__uset_imageCache(this, ImageCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalSpecialAnimationImageResources__uset_gdResources(this, GDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalSpecialAnimationImageResources__uset_animationInterfaceFactoryInterfaceFactory(this, GDGlobalSpecialAnimationResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGlobalSpecialAnimationImageResources__uset_platformAssetManager(this, PlatformAssetManager__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GDGlobalSpecialAnimationImageResources__clinit();
        if jt(jb(GDGlobalSpecialAnimationImageResources__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GDGlobalSpecialAnimationImageResources__sset_instance(GDGlobalSpecialAnimationImageResources__new_0());
            if jexc != 0 { return 0; }
        }
        { return GDGlobalSpecialAnimationImageResources__sget_instance(); }
    return 0;
}
GDGlobalSpecialAnimationImageResources__s_getInstance_0 :: proc() -&gt; i64 {
    GDGlobalSpecialAnimationImageResources__clinit();
        { return GDGlobalSpecialAnimationImageResources__sget_instance(); }
    return 0;
}
GDGlobalSpecialAnimationImageResources__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GDGlobalSpecialAnimationImageResources__initFields(this);
        jm_putF_3(GDGlobalSpecialAnimationImageResources__uget_logUtil(this), jgetf_CONSTRUCTOR(GDGlobalSpecialAnimationImageResources__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDGlobalSpecialAnimationImageResources__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        l_pointFactory: i64 = PointFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_hashTable: i64 = jm_getHashtableP_0(GDGlobalSpecialAnimationImageResources__uget_imageCache(this));
        if jexc != 0 { return 0; }
        l_scale: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
        if jexc != 0 { return 0; }
        l_size: i64 = 0;
    return 0;
}
GDGlobalSpecialAnimationImageResources__new_0 :: proc() -&gt; i64 {
    GDGlobalSpecialAnimationImageResources__clinit();
    this := jnew(jcid_GDGlobalSpecialAnimationImageResources, jsize_GDGlobalSpecialAnimationImageResources);
    GDGlobalSpecialAnimationImageResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGlobalSpecialAnimationImageResources__m_validateSprites_3 :: proc(this: i64, p_name: i64, p_resourceArray: i64, p_imageArray: i64) -&gt; i64 {
    l_name: i64 = p_name;
    l_resourceArray: i64 = p_resourceArray;
    l_imageArray: i64 = p_imageArray;
        l_commonSeps: i64 = CommonSeps__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(l_imageArray);
        l_image: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N67281 := true;
            for {
                if !jfirst_N67281 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N67281 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_image = jr_aget(l_imageArray, l_index);
            if jexc != 0 { break; }
            if jt(jb(jt(jb(jm_getWidth_0(l_image) &gt; jm_getHeight_0(l_image))) &amp;&amp; jt(jb(jlrem(jm_getWidth_0(l_image), jm_getHeight_0(l_image)) != 0)))) {
                jm_put_4(GDGlobalSpecialAnimationImageResources__uget_logUtil(this), jm_toString_0(jm_appendint_1(jm_append_1(jm_appendint_1(jm_append_1(jm_appendint_1(StringMaker__new_0(), l_index), l_name), ji(jm_getWidth_0(l_image))), jgetf_COLON(l_commonSeps)), ji(jm_getHeight_0(l_image)))), this, jgetf_PROCESS(GDGlobalSpecialAnimationImageResources__uget_commonStrings(this)), Exception__new_0());
                if jexc != 0 { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
