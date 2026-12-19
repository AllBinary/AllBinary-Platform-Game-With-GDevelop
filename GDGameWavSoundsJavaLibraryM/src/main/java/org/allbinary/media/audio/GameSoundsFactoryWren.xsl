<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/><xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/><xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/game">
<xsl:text></xsl:text><xsl:variable name="used" select="$scene//actions[type/value='PlaySound' or type/value='PlaySoundCanal' or type/value='PreloadSound' or type/value='PlaySoundOnChannel']/parameters"/><xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

import "../../../../allbinary_java" for JObject, JException, JR, Exception

//Layout name=</xsl:text><xsl:value-of select="$scene/name"/><xsl:text>
class GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory is JObject {
  javaClassName { "org.allbinary.media.audio.GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
  logUtil { _logUtil }
  logUtil=(value) { _logUtil = value }
  commonStrings { _commonStrings }
  commonStrings=(value) { _commonStrings = value }
  soundList { _soundList }
  soundList=(value) { _soundList = value }

  initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory() {
    _logUtil = null
    _commonStrings = null
    _soundList = null
  }
  initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory() {
        _logUtil = LogUtil.getInstance()
        _commonStrings = CommonStrings.getInstance()
        _soundList = BasicArrayListD.new()
  }
    

    static getInstance() {
        return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory.instance
    }
    
    construct new() {
    initZeroes_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory()
        super()
        initFields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameSoundsFactory()
        var jerror0 = Fiber.new {
            _logUtil.putF(_commonStrings.CONSTRUCTOR, this, _commonStrings.CONSTRUCTOR)
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
  <xsl:variable name="fileName">
    <xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="file"/>
      <xsl:with-param name="char" select="'/'"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="camel">
    <xsl:call-template name="camelcase">
      <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
  <xsl:if test="$sound != 'Select' and $sound != 'Error'"><xsl:text>            _soundList.add(GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound.getInstance())
</xsl:text></xsl:if></xsl:for-each><xsl:text>        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            _logUtil.put(_commonStrings.EXCEPTION, this, _commonStrings.CONSTRUCTOR, e)
        }
    }
}

import "../../../../org/allbinary/string/CommonStrings" for CommonStrings
import "../../../../org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "../../../../org/allbinary/util/BasicArrayListD" for BasicArrayListD
</xsl:text>
<xsl:for-each select="/game/resources/resources[file = $used and (contains(file, '.ogg') or contains(file, '.wav') or contains(file, '.mp3'))]">
  <xsl:variable name="fileName">
    <xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="file"/>
      <xsl:with-param name="char" select="'/'"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="camel">
    <xsl:call-template name="camelcase">
      <xsl:with-param name="text" select="translate(substring-before($fileName, '.'), '_', ' ')"/>
    </xsl:call-template>
  </xsl:variable>
  <xsl:variable name="sound" select="translate($camel, ' ', '')"/>
  <xsl:if test="$sound != 'Select' and $sound != 'Error'"><xsl:text>import "../../../../org/allbinary/game/gd/resource/GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound" for GD</xsl:text><xsl:value-of select="$sound"/><xsl:text>Sound
</xsl:text></xsl:if></xsl:for-each><xsl:text>
</xsl:text>
</xsl:template></xsl:stylesheet>
