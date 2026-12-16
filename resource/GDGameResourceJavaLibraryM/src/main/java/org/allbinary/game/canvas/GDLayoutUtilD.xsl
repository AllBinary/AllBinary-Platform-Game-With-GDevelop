<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil;

import jall;
static import org_allbinary_game_layout_GDConfig;

class GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil : JObjectBase
{
    alias GDConfig = org_allbinary_game_layout_GDConfig.GDConfig;
    float scale;
    private static __gshared GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil jcell_instance;
    private static ref GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
{
    this.scale = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se"/><xsl:text>);
}
    

    static GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil getInstance()
    {
        return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.instance;
    }
    

    this()
    {
        this.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil();
    }
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
