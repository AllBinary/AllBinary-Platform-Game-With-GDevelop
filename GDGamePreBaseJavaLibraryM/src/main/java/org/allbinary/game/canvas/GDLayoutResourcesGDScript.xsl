<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources
extends SpecialAnimation

const jinterfaces_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources = " "
const jclassname_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources = "org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources"
</xsl:text>
<xsl:for-each select="objects"><xsl:text>var </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array"
var </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation"
var </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation"
var </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle"
</xsl:text></xsl:for-each>
<xsl:text>static var instance = null
static func jget_instance():
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()
    return instance
static func jset_instance(value):
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()
    instance = value
    return value

static var jclinitstate_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources = false
static func jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources():
    if jclinitstate_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources:
        return
    jclinitstate_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources = true
    instance = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources.new().jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_0()

func jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources():
    return self

static func getInstance_0():
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()
    return GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources.instance

func jinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_0():
    jclinit_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()
    super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance_0())
    self.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
