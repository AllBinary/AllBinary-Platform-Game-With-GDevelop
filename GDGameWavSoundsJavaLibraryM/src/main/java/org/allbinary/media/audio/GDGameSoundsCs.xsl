<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />

    <xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;

namespace org.allbinary.media.audio;

public class GDGameSounds : BaseSoundsFactory
{
    private Sound[] soundInterfaceArray = new Sound[0];

    public override void init()
    {
        BasicArrayList list = new BasicArrayListD();
        list.add(SelectSound.getInstance());
        list.add(ErrorSound.getInstance());
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="index" select="position() - 1" />
            <xsl:text>        list.addAllList(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GameMusicFactory.getInstance().soundList);
        list.addAllList(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GameSoundsFactory.getInstance().soundList);
</xsl:text>
        </xsl:for-each>
<xsl:text>        int size = list.size();
        this.soundInterfaceArray = new Sound[size];
        for (int index = 0; index &lt; size; index++)
        {
            this.soundInterfaceArray[index] = (Sound) list.get(index);
        }
    }

    public override Sound[] getSoundInterfaceArray()
    {
        return this.soundInterfaceArray;
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
