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
    <xsl:output method="text" encoding="UTF-8" />

    <xsl:param name="GDNAME" />
    <xsl:param name="GD_FILE_NAME" />
    <xsl:param name="GD_DURATION" />

    <xsl:template match="/">
        <xsl:variable name="className" select="concat('GD', $GDNAME, 'Sound')" />
<xsl:text>// Generated Code Do Not Modify
using Sound = org.allbinary.media.audio.Sound;
using CompositeSound = org.allbinary.media.audio.CompositeSound;

namespace org.allbinary.game.gd.resource;

public class </xsl:text><xsl:value-of select="$className" /><xsl:text> : CompositeSound
{
    private static Sound soundInterface = new </xsl:text><xsl:value-of select="$className" /><xsl:text>();

    private </xsl:text><xsl:value-of select="$className" /><xsl:text>() : base("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME" /><xsl:text>.wav")
    {
    }

    public static Sound getInstance()
    {
        return </xsl:text><xsl:value-of select="$className" /><xsl:text>.soundInterface;
    }

    public override int getDuration()
    {
        return </xsl:text><xsl:value-of select="$GD_DURATION" /><xsl:text>;
    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
