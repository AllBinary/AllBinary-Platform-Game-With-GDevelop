<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

import "../../../../../allbinary_java" for JObject, JException, JR

class GDLazyResources is JObject {
  javaClassName { "org.allbinary.game.gd.resource.GDLazyResources" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDLazyResources.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  gdResources { _gdResources }
  gdResources=(value) { _gdResources = value }
  imageResourceWidthArray { _imageResourceWidthArray }
  imageResourceWidthArray=(value) { _imageResourceWidthArray = value }
  imageResourceHeightArray { _imageResourceHeightArray }
  imageResourceHeightArray=(value) { _imageResourceHeightArray = value }
  requiredResourcesBeforeLoadingArray { _requiredResourcesBeforeLoadingArray }
  requiredResourcesBeforeLoadingArray=(value) { _requiredResourcesBeforeLoadingArray = value }

  initZeroes_GDLazyResources() {
    _gdResources = null
    _imageResourceWidthArray = null
    _imageResourceHeightArray = null
    _requiredResourcesBeforeLoadingArray = null
  }
  initFields_GDLazyResources() {
        _gdResources = GDResources.getInstance()
        _imageResourceWidthArray = [32</xsl:text><xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>]
        _imageResourceHeightArray = [32</xsl:text><xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>]
        _requiredResourcesBeforeLoadingArray = [</xsl:text><xsl:for-each select="required"><xsl:text></xsl:text><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>_gdResources.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each><xsl:text>]
  }

  construct new() {
    initZeroes_GDLazyResources()
    super()
    initFields_GDLazyResources()
  }
    

    static getInstance() {
        return GDLazyResources.instance
    }
}

import "./GDResources" for GDResources

</xsl:text>
</xsl:template></xsl:stylesheet>
