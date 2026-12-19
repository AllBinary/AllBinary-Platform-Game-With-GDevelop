<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

import "../../../../allbinary_java" for JObject, JException, JR

class GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil is JObject {
  javaClassName { "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  scale { _scale }
  scale=(value) { _scale = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil() {
    _scale = 0.0
  }
  initFields_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil() {
        _scale = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)
  }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil()
    }
}

import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
