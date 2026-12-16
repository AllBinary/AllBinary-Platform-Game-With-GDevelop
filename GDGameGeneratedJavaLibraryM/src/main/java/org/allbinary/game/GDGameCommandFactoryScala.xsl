<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary * * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. * * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. * * Created By: Travis Berthelot * */
/* Generated Code Do Not Modify */
package org.allbinary.game

import _root_.javax.microedition.lcdui.Command
import _root_.org.allbinary.logic.string.StringUtil

class GDGameCommandFactory {
    import _root_.org.allbinary.game.GDGameCommandFactory.{*}

</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    val </xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT : Command = new Command("</xsl:text><xsl:value-of select="name"/><xsl:text>", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1)
</xsl:text></xsl:for-each>
<xsl:text>
}

object GDGameCommandFactory {
    private val instance : GDGameCommandFactory = new GDGameCommandFactory()

    /**      * @return the instance      */
    def getInstance() : GDGameCommandFactory = {
        return GDGameCommandFactory.instance
    }

}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
