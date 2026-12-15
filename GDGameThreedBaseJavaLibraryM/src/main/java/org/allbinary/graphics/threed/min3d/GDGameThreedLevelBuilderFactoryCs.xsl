<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />

    <xsl:template match="/game">
<xsl:text>/*
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 */
// Generated Code Do Not Modify
using BasicArrayList = org.allbinary.util.BasicArrayList;
using BasicArrayListD = org.allbinary.util.BasicArrayListD;
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="builder" select="concat('GD', position() - 1, 'GameThreedLevelBuilder')" />
            <xsl:text>using </xsl:text><xsl:value-of select="$builder" /><xsl:text> = org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$builder" /><xsl:text>;
</xsl:text>
        </xsl:for-each>
<xsl:text>
namespace org.allbinary.graphics.threed.min3d;

public class GDGameThreedLevelBuilderFactory
{
    private static readonly GDGameThreedLevelBuilderFactory instance = new GDGameThreedLevelBuilderFactory();

    public static GDGameThreedLevelBuilderFactory getInstance()
    {
        return GDGameThreedLevelBuilderFactory.instance;
    }

    public readonly BasicArrayList list = new BasicArrayListD();
    public readonly BasicArrayList cameraList = new BasicArrayListD();

    private GDGameThreedLevelBuilderFactory()
    {
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="index" select="position() - 1" />
            <xsl:text>        this.list.add(new GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GameThreedLevelBuilder());
        this.cameraList.add(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GameCameraSetup.getInstance());
</xsl:text>
        </xsl:for-each>
<xsl:text>    }
}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
