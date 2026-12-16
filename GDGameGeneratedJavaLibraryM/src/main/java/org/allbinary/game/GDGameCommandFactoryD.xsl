<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>/*
 *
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
 * 
 */
// Generated Code Do Not Modify
module org_allbinary_game_GDGameCommandFactory;

import jall;
static import javax_microedition_lcdui_Command;
static import org_allbinary_logic_string_StringUtil;

class GDGameCommandFactory : JObjectBase
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    Command </xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT;
</xsl:text></xsl:for-each>
<xsl:text>    private static __gshared GDGameCommandFactory jcell_instance;
    private static ref GDGameCommandFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDGameCommandFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameCommandFactory()
{
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    this.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT = new Command("</xsl:text><xsl:value-of select="name"/><xsl:text>", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1);
</xsl:text></xsl:for-each>
<xsl:text>
}

this()
{
    this.jfields_GDGameCommandFactory();
}
    

    static GDGameCommandFactory getInstance()
    {
        return GDGameCommandFactory.instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
