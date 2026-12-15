<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:output method="text" />
    <xsl:param name="gameClassName" select="'GDGame'" />

    <xsl:template match="/game">
        <xsl:variable name="shortName">
            <xsl:choose>
                <xsl:when test="properties/shortName">
                    <xsl:value-of select="properties/shortName" />
                </xsl:when>
                <xsl:otherwise>
                    <xsl:call-template name="after-lastIndexOf">
                        <xsl:with-param name="string" select="properties/packageName" />
                        <xsl:with-param name="char" select="'.'" />
                    </xsl:call-template>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        <xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
            <xsl:message terminate="yes">The GDevelop short name or final package segment must contain 1 to 8 characters.</xsl:message>
        </xsl:if>
<xsl:text>// Generated Code Do Not Modify
using NullUtil = org.allbinary.logic.NullUtil;
using SoftwareInformation = org.allbinary.logic.system.SoftwareInformation;
using ClientInformation = org.allbinary.logic.system.security.licensing.ClientInformation;

namespace org.allbinary.game.canvas;

public class GDGameSoftwareInfo
{
    public static object TEMP_HACK_CLIENT_INFORMATION = NullUtil.getInstance().NULL_OBJECT;

    public static void setTempClientInformation(ClientInformation clientInformation)
    {
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = clientInformation;
    }

    private static readonly SoftwareInformation SINGLETON =
        new SoftwareInformation("</xsl:text><xsl:value-of select="properties/packageName" /><xsl:text>.</xsl:text><xsl:value-of select="$gameClassName" /><xsl:text>", "1.2.0", "</xsl:text><xsl:value-of select="$shortName" /><xsl:text>");

    public static SoftwareInformation getInstance()
    {
        return GDGameSoftwareInfo.SINGLETON;
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
