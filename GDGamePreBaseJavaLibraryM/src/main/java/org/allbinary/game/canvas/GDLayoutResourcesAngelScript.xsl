<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources : SpecialAnimation
{
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    string </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME;
    string </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME;
    string </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME;
    string </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME;
</xsl:text></xsl:for-each>
<xsl:text></xsl:text>
<xsl:if test="objects"><xsl:text>    // Java field initializers run after the super constructor
    void jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()
    {
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array";
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation";
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation";
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle";
</xsl:text></xsl:for-each>
<xsl:text>
    }
    

</xsl:text></xsl:if>
<xsl:text>    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources@ jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()
    {
        this.jinit_SpecialAnimation(AnimationBehavior::getInstance());
</xsl:text>
<xsl:if test="objects"><xsl:text>        this.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources();</xsl:text></xsl:if>
<xsl:text>
        return this;
    }
}

namespace GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources().jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources();
    }

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources@ jcell_instance;
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources@ value) property { jclinit(); @jcell_instance = value; }
    

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources@ getInstance()
    {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources::instance;
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
