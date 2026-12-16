<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

mutable struct GDResources &lt;: JObject
    currentLayoutRequiredTotal::Int32
    BLANK::Any
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    </xsl:text><xsl:value-of select="@name"/><xsl:text>::Any
</xsl:text></xsl:for-each>
<xsl:text>    resourceStringArray::Any
    GDResources() = new(Int32(0), nothing</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>, nothing</xsl:text></xsl:for-each>
<xsl:text>, nothing)
end

const GDResources_instanceValue = Ref{Any}(nothing)
const GDResources_instanceSet = Ref(false)
function staticGet_instance(::Type{GDResources})
    if !GDResources_instanceSet[]
        GDResources_instanceSet[] = true
        GDResources_instanceValue[] = AllBinary.newGDResources()
    end
    GDResources_instanceValue[]
end
function staticSet_instance(::Type{GDResources}, value)
    GDResources_instanceSet[] = true
    GDResources_instanceValue[] = value
end

function initFieldsGDResources(this::GDResources)
    
    this.BLANK = "blank.png"
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    this.</xsl:text><xsl:value-of select="@name"/><xsl:text> = "</xsl:text><xsl:value-of select="@value"/><xsl:text>"
</xsl:text></xsl:for-each>
<xsl:text>    this.resourceStringArray = Any[this.BLANK</xsl:text>
<xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text>, this.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>]
    nothing
end

function initGDResources(this::GDResources)
    initFieldsGDResources(this)
end

function newGDResources()
    this = GDResources()
    initGDResources(this)
    this
end


function getInstance(::Type{GDResources})
        return staticGet_instance(GDResources)
end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
