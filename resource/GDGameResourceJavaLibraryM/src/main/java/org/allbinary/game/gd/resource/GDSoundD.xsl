<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_gd_resource_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound;

import jall;
static import org_allbinary_media_audio_Sound;
static import org_allbinary_media_audio_CompositeSound;

class GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound : org_allbinary_media_audio_CompositeSound.CompositeSound
{
    alias Sound = org_allbinary_media_audio_Sound.Sound;
    alias CompositeSound = org_allbinary_media_audio_CompositeSound.CompositeSound;
    private static __gshared Sound jcell_soundInterface;
    private static ref Sound soundInterface() { jclinit(); return jcell_soundInterface; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_soundInterface = new GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound();
}
    static if (__traits(hasMember, org_allbinary_media_audio_CompositeSound.CompositeSound, "getDuration") &amp;&amp; __traits(getOverloads, org_allbinary_media_audio_CompositeSound.CompositeSound, "getDuration").length &gt; 0) alias getDuration = org_allbinary_media_audio_CompositeSound.CompositeSound.getDuration;
    

    this()
    {
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
    }
    

    static Sound getInstance()
    {
        return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface;
    }
    

    override int getDuration()
    {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
