<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />

    <xsl:output method="text" />

    <xsl:template match="/game">
<xsl:text>/*
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
using Command = javax.microedition.lcdui.Command;
using StringUtil = org.allbinary.logic.@string.StringUtil;

namespace org.allbinary.game;

public class GDGameCommandFactory
{
    private static readonly GDGameCommandFactory instance = new GDGameCommandFactory();

    public static GDGameCommandFactory getInstance()
    {
        return GDGameCommandFactory.instance;
    }
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:text>    public readonly Command </xsl:text>
            <xsl:call-template name="upper-case">
                <xsl:with-param name="text" select="translate(name, ' ', '_')" />
            </xsl:call-template>
            <xsl:text>_GD_LAYOUT = new Command("</xsl:text><xsl:value-of select="name" /><xsl:text>", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
</xsl:text>
        </xsl:for-each>
        <xsl:text>}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
