<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil
extends JObject

const jinterfaces_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil = " "
const jclassname_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil"
var scale = 0.0
static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil = false
static func jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil():
    if jclinitstate_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil = true
    instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.new().jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_0()

func jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil():
    self.scale = GDConfig.getInstance_0().getGameScale_3(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)
    return self

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
    return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.instance

func jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_0():
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
    super.jinit_JObject_0()
    self.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
    pass
    return self

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
