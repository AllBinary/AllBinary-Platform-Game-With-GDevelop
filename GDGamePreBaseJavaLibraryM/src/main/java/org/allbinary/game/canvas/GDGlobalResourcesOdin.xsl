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
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig

// jclass GDGlobalSpecialAnimationResources extends SpecialAnimation
GDGlobalSpecialAnimationResources__sinit: i64 = 0;
GDGlobalSpecialAnimationResources__sv_instance: i64 = 0;
GDGlobalSpecialAnimationResources__sget_instance :: proc() -&gt; i64 { GDGlobalSpecialAnimationResources__clinit(); return GDGlobalSpecialAnimationResources__sv_instance; }
GDGlobalSpecialAnimationResources__sset_instance :: proc(v: i64) -&gt; i64 { GDGlobalSpecialAnimationResources__clinit(); GDGlobalSpecialAnimationResources__sv_instance = v; return v; }
GDGlobalSpecialAnimationResources__clinit :: proc() -&gt; i64 {
    if GDGlobalSpecialAnimationResources__sinit != 0 { return 0; }
    GDGlobalSpecialAnimationResources__sinit = 1;
    SpecialAnimation__clinit();
    GDGlobalSpecialAnimationResources__sv_instance = GDGlobalSpecialAnimationResources__new_0();
    return 0;
}
GDGlobalSpecialAnimationResources__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
GDGlobalSpecialAnimationResources__s_getInstance_0 :: proc() -&gt; i64 {
    GDGlobalSpecialAnimationResources__clinit();
        { return GDGlobalSpecialAnimationResources__sget_instance(); }
    return 0;
}
GDGlobalSpecialAnimationResources__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GDGlobalSpecialAnimationResources__initFields(this);
    return 0;
}
GDGlobalSpecialAnimationResources__new_0 :: proc() -&gt; i64 {
    GDGlobalSpecialAnimationResources__clinit();
    this := jnew(jcid_GDGlobalSpecialAnimationResources, jsize_GDGlobalSpecialAnimationResources);
    GDGlobalSpecialAnimationResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
