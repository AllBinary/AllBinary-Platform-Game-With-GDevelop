<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

class GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound : CompositeSound
{
    

    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound@ jinit_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound()
    {
        this.jinit_CompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
        return this;
    }
    

    int getDuration()
    {
        return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>;
    }
}

namespace GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_soundInterface = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound().jinit_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound();
    }

    Sound@ jcell_soundInterface;
    Sound@ get_soundInterface() property { jclinit(); return jcell_soundInterface; }
    void set_soundInterface(Sound@ value) property { jclinit(); @jcell_soundInterface = value; }
    

    Sound@ getInstance()
    {
        return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound::soundInterface;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
