<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

mutable struct GDLazyResources &lt;: JObject
    gdResources::Any
    imageResourceWidthArray::Any
    imageResourceHeightArray::Any
    requiredResourcesBeforeLoadingArray::Any
    GDLazyResources() = new(nothing, nothing, nothing, nothing)
end

const GDLazyResources_instanceValue = Ref{Any}(nothing)
const GDLazyResources_instanceSet = Ref(false)
function staticGet_instance(::Type{GDLazyResources})
    if !GDLazyResources_instanceSet[]
        GDLazyResources_instanceSet[] = true
        GDLazyResources_instanceValue[] = AllBinary.newGDLazyResources()
    end
    GDLazyResources_instanceValue[]
end
function staticSet_instance(::Type{GDLazyResources}, value)
    GDLazyResources_instanceSet[] = true
    GDLazyResources_instanceValue[] = value
end

function initFieldsGDLazyResources(this::GDLazyResources)
    this.gdResources = AllBinary.getInstance(GDResources)
    this.imageResourceWidthArray = Int32[(32 % Int32)</xsl:text>
<xsl:for-each select="width"><xsl:text>, (</xsl:text><xsl:value-of select="@value"/><xsl:text> % Int32)</xsl:text></xsl:for-each>
<xsl:text>]
    this.imageResourceHeightArray = Int32[(32 % Int32)</xsl:text>
<xsl:for-each select="height"><xsl:text>, (</xsl:text><xsl:value-of select="@value"/><xsl:text> % Int32)</xsl:text></xsl:for-each>
<xsl:text>]
    this.requiredResourcesBeforeLoadingArray = Any[</xsl:text><xsl:for-each select="required"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>this.gdResources.</xsl:text><xsl:value-of select="@name"/></xsl:for-each><xsl:text>]
    nothing
end

function initGDLazyResources(this::GDLazyResources)
    initFieldsGDLazyResources(this)
end

function newGDLazyResources()
    this = GDLazyResources()
    initGDLazyResources(this)
    this
end


function getInstance(::Type{GDLazyResources})
        return staticGet_instance(GDLazyResources)
end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
