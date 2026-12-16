<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>
// Generated Code Do Not Modify
module org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources;

import jall;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_special_SpecialAnimation;

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources : org_allbinary_animation_special_SpecialAnimation.SpecialAnimation
{
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias SpecialAnimation = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation;
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    string </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array";
    string </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation";
    string </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation";
    string </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle";
</xsl:text></xsl:for-each>
<xsl:text>    private static __gshared GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources jcell_instance;
    private static ref GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources();
}
    static if (__traits(hasMember, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "getInstance") &amp;&amp; __traits(getOverloads, org_allbinary_animation_special_SpecialAnimation.SpecialAnimation, "getInstance").length &gt; 0) alias getInstance = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation.getInstance;
    

    static GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources getInstance()
    {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources.instance;
    }
    

    this()
    {
        super(AnimationBehavior.getInstance());
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
