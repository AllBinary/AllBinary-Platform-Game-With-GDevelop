<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource
class_name GDLazyResources
extends JObject

const jinterfaces_GDLazyResources = " "
const jclassname_GDLazyResources = "org.allbinary.game.gd.resource.GDLazyResources"
var gdResources = null
var imageResourceWidthArray = null
var imageResourceHeightArray = null
var requiredResourcesBeforeLoadingArray = null
static var instance = null
static func jget_instance():
    jclinit_GDLazyResources()
    return instance
static func jset_instance(value):
    jclinit_GDLazyResources()
    instance = value
    return value

static var jclinitstate_GDLazyResources = false
static func jclinit_GDLazyResources():
    if jclinitstate_GDLazyResources:
        return
    jclinitstate_GDLazyResources = true
    instance = GDLazyResources.new().jinit_GDLazyResources_0()

func jfields_GDLazyResources():
    self.gdResources = GDResources.getInstance_0()
    self.imageResourceWidthArray = [32</xsl:text>
<xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>]
    self.imageResourceHeightArray = [32</xsl:text>
<xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>]
    self.requiredResourcesBeforeLoadingArray = [</xsl:text><xsl:for-each select="required"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>self.gdResources.</xsl:text><xsl:value-of select="@name"/></xsl:for-each><xsl:text>]
    return self

func jinit_GDLazyResources_0():
    jclinit_GDLazyResources()
    super.jinit_JObject_0()
    self.jfields_GDLazyResources()
    return self

static func getInstance_0():
    jclinit_GDLazyResources()
    return GDLazyResources.instance

</xsl:text>
</xsl:template>
</xsl:stylesheet>
