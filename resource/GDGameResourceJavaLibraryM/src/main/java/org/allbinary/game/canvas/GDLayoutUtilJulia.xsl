<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.game.layout.GDConfig

mutable struct GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil &lt;: JObject
    scale::Float32
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil() = new(0.0f0)
end

const GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instanceValue = Ref{Any}(nothing)
const GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil})
    if !GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instanceSet[]
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instanceSet[] = true
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instanceValue[] = AllBinary.newGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
    end
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instanceValue[]
end
function staticSet_instance(::Type{GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil}, value)
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instanceSet[] = true
    GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil_instanceValue[] = value
end

function initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil(this::GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil)
    this.scale = AllBinary.getGameScale(AllBinary.getInstance(GDConfig), </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>f0, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>f0, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>f0)
    nothing
end


function getInstance(::Type{GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil})
        return staticGet_instance(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil)
end


function initGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil(this::GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil)
        initFieldsGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil(this)
        nothing
        nothing
end

function newGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
    initializeJavaClass(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil)
    this = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()
    initGD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil(this)
    this
end

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
