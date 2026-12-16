<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" encoding="UTF-8" />

    <xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
namespace org.allbinary.game.gd.resource;

public class GDLazyResources
{
    private static readonly GDLazyResources instance = new GDLazyResources();

    public static GDLazyResources getInstance()
    {
        return GDLazyResources.instance;
    }

    public readonly GDResources gdResources = GDResources.getInstance();
    public readonly int[] imageResourceWidthArray = new int[] { 32</xsl:text>
        <xsl:for-each select="width">
            <xsl:text>, </xsl:text><xsl:value-of select="@value" />
        </xsl:for-each>
        <xsl:text> };
    public readonly int[] imageResourceHeightArray = new int[] { 32</xsl:text>
        <xsl:for-each select="height">
            <xsl:text>, </xsl:text><xsl:value-of select="@value" />
        </xsl:for-each>
<xsl:text> };
    public readonly string[] requiredResourcesBeforeLoadingArray;

    public GDLazyResources()
    {
        this.requiredResourcesBeforeLoadingArray = new string[]
        {
</xsl:text>
        <xsl:for-each select="required">
            <xsl:text>            this.gdResources.</xsl:text><xsl:value-of select="@name" /><xsl:text>,
</xsl:text>
        </xsl:for-each>
<xsl:text>        };
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
