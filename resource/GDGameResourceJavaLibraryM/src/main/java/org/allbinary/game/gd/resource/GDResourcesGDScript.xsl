<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource
class_name GDResources
extends JObject

const jinterfaces_GDResources = " "
const jclassname_GDResources = "org.allbinary.game.gd.resource.GDResources"
var currentLayoutRequiredTotal = 0
var BLANK = "blank.png"
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>var </xsl:text><xsl:value-of select="@name"/><xsl:text> = "</xsl:text><xsl:value-of select="@value"/><xsl:text>"
</xsl:text></xsl:for-each>
<xsl:text>var resourceStringArray = null
static var instance = null
static func jget_instance():
    jclinit_GDResources()
    return instance
static func jset_instance(value):
    jclinit_GDResources()
    instance = value
    return value

static var jclinitstate_GDResources = false
static func jclinit_GDResources():
    if jclinitstate_GDResources:
        return
    jclinitstate_GDResources = true
    instance = GDResources.new().jinit_GDResources_0()

func jfields_GDResources():
    self.resourceStringArray = [self.BLANK</xsl:text>
<xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text>, self.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>]
    return self

func jinit_GDResources_0():
    jclinit_GDResources()
    super.jinit_JObject_0()
    self.jfields_GDResources()
    return self

static func getInstance_0():
    jclinit_GDResources()
    return GDResources.instance

</xsl:text>
</xsl:template>
</xsl:stylesheet>
