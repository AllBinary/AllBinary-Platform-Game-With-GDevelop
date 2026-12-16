<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" encoding="UTF-8" />

    <xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
namespace org.allbinary.game.gd.resource;

public class GDResources
{
    private static readonly GDResources instance = new GDResources();

    public static GDResources getInstance()
    {
        return GDResources.instance;
    }

    public int currentLayoutRequiredTotal = 0;
    public readonly string BLANK = "blank.png";
</xsl:text>
        <xsl:for-each select="resource[@icon != 'true' and not(starts-with(@prefix, '//'))]">
            <xsl:text>    public readonly string </xsl:text><xsl:value-of select="@name" /><xsl:text> = "</xsl:text><xsl:value-of select="@value" /><xsl:text>";
</xsl:text>
        </xsl:for-each>
<xsl:text>
    public readonly string[] resourceStringArray;

    public GDResources()
    {
        this.resourceStringArray = new string[]
        {
            this.BLANK</xsl:text>
        <xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]">
            <xsl:text>,
            this.</xsl:text><xsl:value-of select="@name" />
        </xsl:for-each>
<xsl:text>
        };
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
