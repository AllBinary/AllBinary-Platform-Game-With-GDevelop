<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="true()"><xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary * * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. * * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. * * Created By: Travis Berthelot * */
/* Generated Code Do Not Modify */
package org.allbinary.game;

import javax.microedition.lcdui.Command;
import org.allbinary.logic.string.StringUtil;

@groovy.transform.CompileStatic
public class GDGameCommandFactory {
    private static final GDGameCommandFactory instance = new GDGameCommandFactory();

    /**      * @return the instance      */
    public static GDGameCommandFactory getInstance() {
        return GDGameCommandFactory.instance;
    }

    public final Command PHASE1_GD_LAYOUT = new Command('</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>', StringUtil.getInstance().@EMPTY_STRING, Command.SCREEN, 1);

    public final Command TITLE_GD_LAYOUT = new Command('</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>', StringUtil.getInstance().@EMPTY_STRING, Command.SCREEN, 1);

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGameCommandFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
