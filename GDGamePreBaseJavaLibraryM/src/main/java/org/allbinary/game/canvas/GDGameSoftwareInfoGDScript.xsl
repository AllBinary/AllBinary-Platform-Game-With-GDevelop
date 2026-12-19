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
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGameSoftwareInfo
extends JObject

const jinterfaces_GDGameSoftwareInfo = " "
const jclassname_GDGameSoftwareInfo = "org.allbinary.game.canvas.GDGameSoftwareInfo"
static var TEMP_HACK_CLIENT_INFORMATION = null
static func jget_TEMP_HACK_CLIENT_INFORMATION():
    jclinit_GDGameSoftwareInfo()
    return TEMP_HACK_CLIENT_INFORMATION
static func jset_TEMP_HACK_CLIENT_INFORMATION(value):
    jclinit_GDGameSoftwareInfo()
    TEMP_HACK_CLIENT_INFORMATION = value
    return value
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_GDGameSoftwareInfo()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_GDGameSoftwareInfo()
    SINGLETON = value
    return value

static var jclinitstate_GDGameSoftwareInfo = false
static func jclinit_GDGameSoftwareInfo():
    if jclinitstate_GDGameSoftwareInfo:
        return
    jclinitstate_GDGameSoftwareInfo = true
    TEMP_HACK_CLIENT_INFORMATION = NullUtil.getInstance_0().NULL_OBJECT
    SINGLETON = SoftwareInformation.new().jinit_SoftwareInformation_3("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame", "1.2.0", "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>")

func jfields_GDGameSoftwareInfo():
    return self

func jinit_GDGameSoftwareInfo_0():
    jclinit_GDGameSoftwareInfo()
    super.jinit_JObject_0()
    self.jfields_GDGameSoftwareInfo()
    return self

static func setTempClientInformation_1(clientInformation):
    jclinit_GDGameSoftwareInfo()
    GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = clientInformation

static func getInstance_0():
    jclinit_GDGameSoftwareInfo()
    return GDGameSoftwareInfo.SINGLETON

</xsl:text>
</xsl:template>
</xsl:stylesheet>
