<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

import "../../../../../allbinary_java" for JObject, JException, JR

class GDResources is JObject {
  javaClassName { "org.allbinary.game.gd.resource.GDResources" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDResources.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  currentLayoutRequiredTotal { _currentLayoutRequiredTotal }
  currentLayoutRequiredTotal=(value) { _currentLayoutRequiredTotal = value }
  BLANK { _BLANK }
  BLANK=(value) { _BLANK = value }
</xsl:text><xsl:for-each select="resource[not(@icon='true') and not(starts-with(@prefix,'//'))]"><xsl:text>  </xsl:text><xsl:value-of select="@name"/><xsl:text> { _</xsl:text><xsl:value-of select="@name"/><xsl:text> }
  </xsl:text><xsl:value-of select="@name"/><xsl:text>=(value) { _</xsl:text><xsl:value-of select="@name"/><xsl:text> = value }
</xsl:text></xsl:for-each><xsl:text>  resourceStringArray { _resourceStringArray }
  resourceStringArray=(value) { _resourceStringArray = value }

  initZeroes_GDResources() {
    _currentLayoutRequiredTotal = 0
    _BLANK = null
</xsl:text><xsl:for-each select="resource[not(@icon='true') and not(starts-with(@prefix,'//'))]"><xsl:text>    _</xsl:text><xsl:value-of select="@name"/><xsl:text> = null
</xsl:text></xsl:for-each><xsl:text>    _resourceStringArray = null
  }
  initFields_GDResources() {
        
        _BLANK = "blank.png"
</xsl:text><xsl:for-each select="resource[not(@icon='true') and not(starts-with(@prefix,'//'))]"><xsl:text>        _</xsl:text><xsl:value-of select="@name"/><xsl:text> = "</xsl:text><xsl:value-of select="@value"/><xsl:text>"
</xsl:text></xsl:for-each><xsl:text>        _resourceStringArray = [_BLANK</xsl:text><xsl:for-each select="arrayResource[not(starts-with(@prefix,'//'))]"><xsl:text>, _</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each><xsl:text>]
  }

  construct new() {
    initZeroes_GDResources()
    super()
    initFields_GDResources()
  }
    

    static getInstance() {
        return GDResources.instance
    }
}


</xsl:text>
</xsl:template></xsl:stylesheet>
