<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

class GDGameSounds : BaseSoundsFactory
{
    Sound@[]@ soundInterfaceArray_GDGameSounds;

    // Java field initializers run after the super constructor
    void jfields_GDGameSounds()
    {
    @this.soundInterfaceArray_GDGameSounds = array&lt;Sound@&gt;(0);
    }

    GDGameSounds@ jinit_GDGameSounds()
    {
        this.jinit_BaseSoundsFactory();
        this.jfields_GDGameSounds();
        return this;
    }
    

    void init()
    {
        int index = 0;
        BasicArrayList@ list = BasicArrayListD().jinit_BasicArrayListD();
        list.add(SelectSound::getInstance());
        list.add(ErrorSound::getInstance());
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory@ gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory::getInstance();
        list.addAllList(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.soundList);
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory@ gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory::getInstance();
        list.addAllList(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.soundList);
</xsl:text></xsl:for-each>
<xsl:text>        int size = list.size();
        @this.soundInterfaceArray_GDGameSounds = array&lt;Sound@&gt;(size);
        for (int index2 = 0; index2 &lt; size; index2++) {
            @this.soundInterfaceArray_GDGameSounds[index2] = cast&lt;Sound&gt;(list.get(index2));
        }
    }
    

    Sound@[]@ getSoundInterfaceArray()
    {
        return this.soundInterfaceArray_GDGameSounds;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
