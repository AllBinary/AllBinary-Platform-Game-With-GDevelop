<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />

    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="className" select="concat('GD', count(preceding-sibling::layouts), 'LayoutUtil')" />
<xsl:text>// Generated Code Do Not Modify
using GDConfig = org.allbinary.game.layout.GDConfig;

namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$className" /><xsl:text>
{
    private static readonly </xsl:text><xsl:value-of select="$className" /><xsl:text> instance = new </xsl:text><xsl:value-of select="$className" /><xsl:text>();

    public static </xsl:text><xsl:value-of select="$className" /><xsl:text> getInstance()
    {
        return </xsl:text><xsl:value-of select="$className" /><xsl:text>.instance;
    }

    public readonly float scale = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android" /><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html" /><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se" /><xsl:text>);

    private </xsl:text><xsl:value-of select="$className" /><xsl:text>()
    {
    }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
