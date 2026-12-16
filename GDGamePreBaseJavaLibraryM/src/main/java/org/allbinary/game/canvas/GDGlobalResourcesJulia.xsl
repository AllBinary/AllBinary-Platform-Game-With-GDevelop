<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>
# Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.special.SpecialAnimation

# extends SpecialAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGlobalSpecialAnimationResources &lt;: JObject
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME::Any
    </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME::Any
    </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME::Any
    </xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME::Any
</xsl:text></xsl:for-each>
<xsl:text>    GDGlobalSpecialAnimationResources() = new(</xsl:text>
<xsl:for-each select="objects"><xsl:text></xsl:text>
<xsl:if test="position()!=1"><xsl:text>, </xsl:text></xsl:if>
<xsl:text>nothing, nothing, nothing, nothing</xsl:text></xsl:for-each>
<xsl:text>)
end

const GDGlobalSpecialAnimationResources_instanceValue = Ref{Any}(nothing)
const GDGlobalSpecialAnimationResources_instanceSet = Ref(false)
function staticGet_instance(::Type{GDGlobalSpecialAnimationResources})
    if !GDGlobalSpecialAnimationResources_instanceSet[]
        GDGlobalSpecialAnimationResources_instanceSet[] = true
        GDGlobalSpecialAnimationResources_instanceValue[] = AllBinary.newGDGlobalSpecialAnimationResources()
    end
    GDGlobalSpecialAnimationResources_instanceValue[]
end
function staticSet_instance(::Type{GDGlobalSpecialAnimationResources}, value)
    GDGlobalSpecialAnimationResources_instanceSet[] = true
    GDGlobalSpecialAnimationResources_instanceValue[] = value
end

function initFieldsGDGlobalSpecialAnimationResources(this::GDGlobalSpecialAnimationResources)
</xsl:text>
<xsl:for-each select="objects"><xsl:text>    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_IMAGE_ARRAY_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_image_array"
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_animation"
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_PROCEDURAL_ANIMATION_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_procedural_animation"
    this.</xsl:text><xsl:call-template name="upper-case"><xsl:with-param name="text" select="name"/></xsl:call-template><xsl:text>_RECTANGLE_NAME = "</xsl:text><xsl:value-of select="name"/><xsl:text>_rectangle"
</xsl:text></xsl:for-each>
<xsl:text>    nothing
end


function getInstance(::Type{GDGlobalSpecialAnimationResources})
        return staticGet_instance(GDGlobalSpecialAnimationResources)
end


function initGDGlobalSpecialAnimationResources(this::GDGlobalSpecialAnimationResources)
        jInitBase(:SpecialAnimation, this, AllBinary.getInstance(AnimationBehavior))
</xsl:text>
<xsl:if test="objects"><xsl:text>        initFieldsGDGlobalSpecialAnimationResources(this)
</xsl:text></xsl:if>
<xsl:text>        nothing
end

function newGDGlobalSpecialAnimationResources()
    initializeJavaClass(GDGlobalSpecialAnimationResources)
    this = GDGlobalSpecialAnimationResources()
    initGDGlobalSpecialAnimationResources(this)
    this
end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
