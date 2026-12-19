<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="shortName">
  <xsl:choose>
    <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
    <xsl:otherwise><xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="properties/packageName"/>
      <xsl:with-param name="char" select="'.'"/>
    </xsl:call-template></xsl:otherwise>
  </xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
  <xsl:message terminate="yes">Expected a short name of 1 to 8 characters.</xsl:message>
</xsl:if>
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

class GDGameSoftwareInfo is JObject {
  javaClassName { "org.allbinary.game.canvas.GDGameSoftwareInfo" }

    static TEMP_HACK_CLIENT_INFORMATION {
    if (__TEMP_HACK_CLIENT_INFORMATION_set == null) {
      __TEMP_HACK_CLIENT_INFORMATION_set = true
      __TEMP_HACK_CLIENT_INFORMATION = NullUtil.getInstance().NULL_OBJECT
    }
    return __TEMP_HACK_CLIENT_INFORMATION
  }
  static TEMP_HACK_CLIENT_INFORMATION=(value) {
    __TEMP_HACK_CLIENT_INFORMATION_set = true
    __TEMP_HACK_CLIENT_INFORMATION = value
  }
    static SINGLETON {
    if (__SINGLETON_set == null) {
      __SINGLETON_set = true
      __SINGLETON = SoftwareInformation.new("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame", "1.2.0", "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>")
    }
    return __SINGLETON
  }
  static SINGLETON=(value) {
    __SINGLETON_set = true
    __SINGLETON = value
  }

  initZeroes_GDGameSoftwareInfo() {
  }
  initFields_GDGameSoftwareInfo() {
  }

  construct new() {
    initZeroes_GDGameSoftwareInfo()
    super()
    initFields_GDGameSoftwareInfo()
  }
    

    static setTempClientInformation(clientInformation) {
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = clientInformation
    }
    

    static getInstance() {
        return GDGameSoftwareInfo.SINGLETON
    }
}

import "../../../../org/allbinary/logic/NullUtil" for NullUtil
import "../../../../org/allbinary/logic/system/SoftwareInformation" for SoftwareInformation

</xsl:text>
</xsl:template>
</xsl:stylesheet>
