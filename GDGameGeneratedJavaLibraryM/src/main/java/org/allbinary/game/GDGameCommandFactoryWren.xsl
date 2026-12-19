<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/><xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/><xsl:output method="text"/><xsl:param name="GD_CURRENT_INDEX" select="0"/><xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/><xsl:variable name="scene" select="/game/layouts[position()=$index+1]"/><xsl:template match="/game">
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
// package org.allbinary.game

import "../../../allbinary_java" for JObject, JException, JR

class GDGameCommandFactory is JObject {
  javaClassName { "org.allbinary.game.GDGameCommandFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDGameCommandFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
</xsl:text><xsl:for-each select="layouts"><xsl:text>  </xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT { _</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT }
  </xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT=(value) { _</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT = value }
</xsl:text></xsl:for-each><xsl:text>
  initZeroes_GDGameCommandFactory() {
</xsl:text><xsl:for-each select="layouts"><xsl:text>    _</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT = null
</xsl:text></xsl:for-each><xsl:text>  }
  initFields_GDGameCommandFactory() {
</xsl:text><xsl:for-each select="layouts"><xsl:text>        _</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT = Command.new("</xsl:text><xsl:value-of select="name"/><xsl:text>", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
</xsl:text></xsl:for-each><xsl:text>  }

  construct new() {
    initZeroes_GDGameCommandFactory()
    super()
    initFields_GDGameCommandFactory()
  }
    

    static getInstance() {
        return GDGameCommandFactory.instance
    }
}

import "../../../javax/microedition/lcdui/Command" for Command
import "../../../org/allbinary/logic/string/StringUtil" for StringUtil
</xsl:text>
</xsl:template></xsl:stylesheet>
