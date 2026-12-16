<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_gd_resource_GDResources;

import jall;

class GDResources : JObjectBase
{
    int currentLayoutRequiredTotal;
    string BLANK = "blank.png";
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    string </xsl:text><xsl:value-of select="@name"/><xsl:text> = "</xsl:text><xsl:value-of select="@value"/><xsl:text>";
</xsl:text></xsl:for-each>
<xsl:text>    string[] resourceStringArray;
    private static __gshared GDResources jcell_instance;
    private static ref GDResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDResources();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDResources()
{
    this.resourceStringArray = jtyped(cast(string[])[this.BLANK</xsl:text>
<xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text>, this.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>]);
}

this()
{
    this.jfields_GDResources();
}
    

    static GDResources getInstance()
    {
        return GDResources.instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
