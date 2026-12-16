<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>
# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.special.SpecialAnimation

# extends SpecialAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources &lt;: JObject
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME::Any
    </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME::Any
    </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME::Any
    </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME::Any
</xsl:text></xsl:for-each>
<xsl:text>    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources() = new(</xsl:text>
<xsl:for-each select="objects"><xsl:text></xsl:text>
<xsl:if test="position()!=1"><xsl:text>, </xsl:text></xsl:if>
<xsl:text>nothing, nothing, nothing, nothing</xsl:text></xsl:for-each>
<xsl:text>)
end

const GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instanceValue = Ref{Any}(nothing)
const GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instanceSet = Ref(false)
function staticGet_instance(::Type{GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources})
    if !GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instanceSet[]
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instanceSet[] = true
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instanceValue[] = AllBinary.newGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()
    end
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instanceValue[]
end
function staticSet_instance(::Type{GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources}, value)
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instanceSet[] = true
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources_instanceValue[] = value
end

function initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources(this::GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources)
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array"
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation"
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation"
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle"
</xsl:text></xsl:for-each>
<xsl:text>    nothing
end


function getInstance(::Type{GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources})
        return staticGet_instance(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources)
end


function initGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources(this::GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources)
        jInitBase(:SpecialAnimation, this, AllBinary.getInstance(AnimationBehavior))
</xsl:text>
<xsl:if test="objects"><xsl:text>        initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources(this)
</xsl:text></xsl:if>
<xsl:text>        nothing
end

function newGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()
    initializeJavaClass(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources)
    this = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources()
    initGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>SpecialAnimationResources(this)
    this
end

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
