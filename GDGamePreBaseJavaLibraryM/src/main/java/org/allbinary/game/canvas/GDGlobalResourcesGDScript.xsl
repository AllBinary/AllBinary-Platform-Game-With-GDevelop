<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGlobalSpecialAnimationResources
extends SpecialAnimation

const jinterfaces_GDGlobalSpecialAnimationResources = " "
const jclassname_GDGlobalSpecialAnimationResources = "org.allbinary.game.canvas.GDGlobalSpecialAnimationResources"
</xsl:text>
<xsl:for-each select="objects"><xsl:text>var </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array"
var </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation"
var </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation"
var </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle"
</xsl:text></xsl:for-each>
<xsl:text>static var instance = null
static func jget_instance():
    jclinit_GDGlobalSpecialAnimationResources()
    return instance
static func jset_instance(value):
    jclinit_GDGlobalSpecialAnimationResources()
    instance = value
    return value

static var jclinitstate_GDGlobalSpecialAnimationResources = false
static func jclinit_GDGlobalSpecialAnimationResources():
    if jclinitstate_GDGlobalSpecialAnimationResources:
        return
    jclinitstate_GDGlobalSpecialAnimationResources = true
    instance = GDGlobalSpecialAnimationResources.new().jinit_GDGlobalSpecialAnimationResources_0()

func jfields_GDGlobalSpecialAnimationResources():
    return self

static func getInstance_0():
    jclinit_GDGlobalSpecialAnimationResources()
    return GDGlobalSpecialAnimationResources.instance

func jinit_GDGlobalSpecialAnimationResources_0():
    jclinit_GDGlobalSpecialAnimationResources()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GDGlobalSpecialAnimationResources()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

</xsl:text>
</xsl:template>
</xsl:stylesheet>
