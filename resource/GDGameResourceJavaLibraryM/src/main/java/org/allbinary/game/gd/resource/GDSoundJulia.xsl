<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource
# java-import org.allbinary.media.audio.Sound
# java-import org.allbinary.media.audio.CompositeSound

# extends CompositeSound: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound &lt;: JObject
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound() = new()
end

const GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterfaceValue = Ref{Any}(nothing)
const GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterfaceSet = Ref(false)
function staticGet_soundInterface(::Type{GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound})
    if !GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterfaceSet[]
        GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterfaceSet[] = true
        GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterfaceValue[] = AllBinary.newGD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()
    end
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterfaceValue[]
end
function staticSet_soundInterface(::Type{GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound}, value)
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterfaceSet[] = true
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound_soundInterfaceValue[] = value
end

function initFieldsGD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound(this::GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound)
    nothing
end


function initGD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound(this::GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound)
        jInitBase(:CompositeSound, this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
        nothing
end

function newGD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()
    initializeJavaClass(GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound)
    this = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()
    initGD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound(this)
    this
end


function getInstance(::Type{GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound})
        return staticGet_soundInterface(GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound)
end


function getDuration(this::GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound)
        return (</xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text> % Int32)
end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
