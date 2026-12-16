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
// package org.allbinary.game

class GDGameCommandFactory : JObjectBase
{
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    Command@ </xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT;
</xsl:text></xsl:for-each>
<xsl:text>    // Java field initializers run after the super constructor
    void jfields_GDGameCommandFactory()
    {
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    @this.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT = Command().jinit_Command("</xsl:text><xsl:value-of select="name"/><xsl:text>", StringUtil::getInstance().EMPTY_STRING, Command::SCREEN, 1);
</xsl:text></xsl:for-each>
<xsl:text>
    }

    GDGameCommandFactory@ jinit_GDGameCommandFactory()
    {
        this.jfields_GDGameCommandFactory();
        return this;
    }
}

namespace GDGameCommandFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDGameCommandFactory().jinit_GDGameCommandFactory();
    }

    GDGameCommandFactory@ jcell_instance;
    GDGameCommandFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDGameCommandFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDGameCommandFactory@ getInstance()
    {
        return GDGameCommandFactory::instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
