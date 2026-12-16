<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="shortName">
    <xsl:choose>
        <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
        <xsl:otherwise>
            <xsl:call-template name="after-lastIndexOf">
                <xsl:with-param name="string" select="properties/packageName"/>
                <xsl:with-param name="char" select="'.'"/>
            </xsl:call-template>
        </xsl:otherwise>
    </xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
    <xsl:message terminate="yes">Expected a short name of 1 to 8 characters.</xsl:message>
</xsl:if>
<xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_canvas_GDGameSoftwareInfo;

import jall;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_logic_system_SoftwareInformation;
static import org_allbinary_logic_system_security_licensing_ClientInformation;

class GDGameSoftwareInfo : JObjectBase
{
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias SoftwareInformation = org_allbinary_logic_system_SoftwareInformation.SoftwareInformation;
    alias ClientInformation = org_allbinary_logic_system_security_licensing_ClientInformation.ClientInformation;
    private static __gshared JObject jcell_TEMP_HACK_CLIENT_INFORMATION;
    static ref JObject TEMP_HACK_CLIENT_INFORMATION() { jclinit(); return jcell_TEMP_HACK_CLIENT_INFORMATION; }
    private static __gshared SoftwareInformation jcell_SINGLETON;
    private static ref SoftwareInformation SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_TEMP_HACK_CLIENT_INFORMATION = jboxAny(NullUtil.getInstance().NULL_OBJECT);
    jcell_SINGLETON = new SoftwareInformation("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame", "1.2.0", "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>");
}
    

    static void setTempClientInformation(ClientInformation clientInformation)
    {
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = clientInformation;
    }
    

    static SoftwareInformation getInstance()
    {
        return GDGameSoftwareInfo.SINGLETON;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
