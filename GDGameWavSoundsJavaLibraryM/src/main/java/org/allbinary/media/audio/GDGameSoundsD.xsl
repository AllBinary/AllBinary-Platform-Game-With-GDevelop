<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
module org_allbinary_media_audio_GDGameSounds;

import jall;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_media_audio_BaseSoundsFactory;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_audio_SelectSound;
static import org_allbinary_media_audio_ErrorSound;
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>static import org_allbinary_media_audio_GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory;
static import org_allbinary_media_audio_GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory;
</xsl:text></xsl:for-each>
<xsl:text>
class GDGameSounds : org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory
{
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias BaseSoundsFactory = org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory;
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias SelectSound = org_allbinary_media_audio_SelectSound.SelectSound;
    alias ErrorSound = org_allbinary_media_audio_ErrorSound.ErrorSound;
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    alias GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory = org_allbinary_media_audio_GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameMusicFactory;
    alias GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory = org_allbinary_media_audio_GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>GameSoundsFactory;
</xsl:text></xsl:for-each>
<xsl:text>    private Sound[] soundInterfaceArray;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameSounds()
{
    this.soundInterfaceArray = new Sound[](0);
}

this()
{
    this.jfields_GDGameSounds();
}
    static if (__traits(hasMember, org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory, "init_") &amp;&amp; __traits(getOverloads, org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory, "init_").length &gt; 0) alias init_ = org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory.init_;
    static if (__traits(hasMember, org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory, "getSoundInterfaceArray") &amp;&amp; __traits(getOverloads, org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory, "getSoundInterfaceArray").length &gt; 0) alias getSoundInterfaceArray = org_allbinary_media_audio_BaseSoundsFactory.BaseSoundsFactory.getSoundInterfaceArray;
    

    override void init_()
    {
        int index = 0;
        BasicArrayList list = new BasicArrayListD();
        list.add(SelectSound.getInstance());
        list.add(ErrorSound.getInstance());
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.getInstance();
        list.addAllList(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameMusicFactory.soundList);
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory = GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.getInstance();
        list.addAllList(gd</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>GameSoundsFactory.soundList);
</xsl:text></xsl:for-each>
<xsl:text>        int size = list.size();
        this.soundInterfaceArray = new Sound[](size);
        for (int index2 = 0; index2 &lt; size; index2++) {
            this.soundInterfaceArray[index2] = jcast!(Sound)(list.get(index2));
        }
    }
    

    override Sound[] getSoundInterfaceArray()
    {
        return this.soundInterfaceArray;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
