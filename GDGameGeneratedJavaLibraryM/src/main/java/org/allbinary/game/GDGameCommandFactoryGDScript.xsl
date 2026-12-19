<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game
class_name GDGameCommandFactory
extends JObject

const jinterfaces_GDGameCommandFactory = " "
const jclassname_GDGameCommandFactory = "org.allbinary.game.GDGameCommandFactory"
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>var </xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT = null
</xsl:text></xsl:for-each>
<xsl:text>static var instance = null
static func jget_instance():
    jclinit_GDGameCommandFactory()
    return instance
static func jset_instance(value):
    jclinit_GDGameCommandFactory()
    instance = value
    return value

static var jclinitstate_GDGameCommandFactory = false
static func jclinit_GDGameCommandFactory():
    if jclinitstate_GDGameCommandFactory:
        return
    jclinitstate_GDGameCommandFactory = true
    instance = GDGameCommandFactory.new().jinit_GDGameCommandFactory_0()

func jfields_GDGameCommandFactory():
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    self.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT = Command.new().jinit_Command_4("</xsl:text><xsl:value-of select="name"/><xsl:text>", StringUtil.getInstance_0().EMPTY_STRING, Command.jget_SCREEN(), 1)
</xsl:text></xsl:for-each>
<xsl:text>    return self

func jinit_GDGameCommandFactory_0():
    jclinit_GDGameCommandFactory()
    super.jinit_JObject_0()
    self.jfields_GDGameCommandFactory()
    return self

static func getInstance_0():
    jclinit_GDGameCommandFactory()
    return GDGameCommandFactory.instance

</xsl:text>
</xsl:template>
</xsl:stylesheet>
