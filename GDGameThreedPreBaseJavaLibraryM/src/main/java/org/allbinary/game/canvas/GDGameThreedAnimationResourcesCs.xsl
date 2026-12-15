<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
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
namespace org.allbinary.game.canvas;

public class GDGameThreedAnimationResources
{
    private static readonly GDGameThreedAnimationResources instance = new GDGameThreedAnimationResources();

    public static GDGameThreedAnimationResources getInstance()
    {
        return GDGameThreedAnimationResources.instance;
    }

    private GDGameThreedAnimationResources()
    {
    }
</xsl:text>
        <xsl:for-each select="properties/customTextures">
            <xsl:text>    public readonly string </xsl:text>
            <xsl:call-template name="upper-case">
                <xsl:with-param name="text" select="translate(texture, '.', '_')" />
            </xsl:call-template>
            <xsl:text> = "</xsl:text><xsl:value-of select="texture" /><xsl:text>";
</xsl:text>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
