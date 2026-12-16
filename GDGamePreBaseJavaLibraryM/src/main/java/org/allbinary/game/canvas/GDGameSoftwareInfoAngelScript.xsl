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
// package org.allbinary.game.canvas

class GDGameSoftwareInfo : JObjectBase
{

    GDGameSoftwareInfo@ jinit_GDGameSoftwareInfo()
    {
        return this;
    }
}

namespace GDGameSoftwareInfo
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_TEMP_HACK_CLIENT_INFORMATION = NullUtil::getInstance().NULL_OBJECT;
        @jcell_SINGLETON = SoftwareInformation().jinit_SoftwareInformation("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame", "1.2.0", "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>");
    }

    JObject@ jcell_TEMP_HACK_CLIENT_INFORMATION;
    JObject@ get_TEMP_HACK_CLIENT_INFORMATION() property { jclinit(); return jcell_TEMP_HACK_CLIENT_INFORMATION; }
    void set_TEMP_HACK_CLIENT_INFORMATION(JObject@ value) property { jclinit(); @jcell_TEMP_HACK_CLIENT_INFORMATION = value; }

    SoftwareInformation@ jcell_SINGLETON;
    SoftwareInformation@ get_SINGLETON() property { jclinit(); return jcell_SINGLETON; }
    void set_SINGLETON(SoftwareInformation@ value) property { jclinit(); @jcell_SINGLETON = value; }
    

    void setTempClientInformation(ClientInformation@ clientInformation)
    {
        @GDGameSoftwareInfo::TEMP_HACK_CLIENT_INFORMATION = clientInformation;
    }
    

    SoftwareInformation@ getInstance()
    {
        return GDGameSoftwareInfo::SINGLETON;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
