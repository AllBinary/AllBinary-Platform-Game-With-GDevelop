<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil : JObjectBase
{
    float scale;

    // Java field initializers run after the super constructor
    void jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
    {
    this.scale = GDConfig::getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se"/><xsl:text>);
    }
    

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil@ jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
    {
        this.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil();
        return this;
    }
}

namespace GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil().jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil();
    }

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil@ jcell_instance;
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil@ getInstance()
    {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil::instance;
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
