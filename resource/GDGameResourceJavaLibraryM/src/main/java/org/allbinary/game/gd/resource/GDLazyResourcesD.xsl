<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_gd_resource_GDLazyResources;

import jall;
static import org_allbinary_game_gd_resource_GDResources;

class GDLazyResources : JObjectBase
{
    alias GDResources = org_allbinary_game_gd_resource_GDResources.GDResources;
    GDResources gdResources;
    int[] imageResourceWidthArray;
    int[] imageResourceHeightArray;
    string[] requiredResourcesBeforeLoadingArray;
    private static __gshared GDLazyResources jcell_instance;
    private static ref GDLazyResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDLazyResources();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDLazyResources()
{
    this.gdResources = GDResources.getInstance();
    this.imageResourceWidthArray = jtyped(cast(int[])[32</xsl:text>
<xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>]);
    this.imageResourceHeightArray = jtyped(cast(int[])[32</xsl:text>
<xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>]);
    this.requiredResourcesBeforeLoadingArray = jtyped(cast(string[])[</xsl:text><xsl:for-each select="required"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>this.gdResources.</xsl:text><xsl:value-of select="@name"/></xsl:for-each><xsl:text>]);
}

this()
{
    this.jfields_GDLazyResources();
}
    

    static GDLazyResources getInstance()
    {
        return GDLazyResources.instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
