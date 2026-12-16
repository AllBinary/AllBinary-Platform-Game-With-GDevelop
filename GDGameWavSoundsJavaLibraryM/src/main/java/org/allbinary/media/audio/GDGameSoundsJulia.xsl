<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>#=
 game
=#
# Generated Code Do Not Modify
# package org.allbinary.media.audio
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends BaseSoundsFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameSounds &lt;: JObject
    soundInterfaceArray_pGDGameSounds::Any
    GDGameSounds() = new(nothing)
end


function initFieldsGDGameSounds(this::GDGameSounds)
    this.soundInterfaceArray_pGDGameSounds = jNewArray(Any, (0 % Int32), nothing)
    nothing
end

function initGDGameSounds(this::GDGameSounds)
    jInitBase(:BaseSoundsFactory, this)
    initFieldsGDGameSounds(this)
end

function newGDGameSounds()
    this = GDGameSounds()
    initGDGameSounds(this)
    this
end


function init(this::GDGameSounds)
        local index::Int32 = (0 % Int32)
        local list = AllBinary.newBasicArrayListD()
        AllBinary.add(list, AllBinary.getInstance(SelectSound))
        AllBinary.add(list, AllBinary.getInstance(ErrorSound))
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>        local gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = AllBinary.getInstance(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory)
        AllBinary.addAllList(list, gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.soundList)
        local gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = AllBinary.getInstance(GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory)
        AllBinary.addAllList(list, gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.soundList)
</xsl:text></xsl:for-each>
<xsl:text>        local size::Int32 = AllBinary.size(list)
        this.soundInterfaceArray_pGDGameSounds = jNewArray(Any, size, nothing)
        let
            local index2::Int32 = (0 % Int32)
            while index2 &lt; size
            try
            this.soundInterfaceArray_pGDGameSounds[index2 + 1] = (AllBinary.get(list, index2))
            finally
                index2 += Int32(1)
            end
            end
        end
        nothing
end


function getSoundInterfaceArray(this::GDGameSounds)
        return this.soundInterfaceArray_pGDGameSounds
end

</xsl:text>
</xsl:template>
</xsl:stylesheet>
