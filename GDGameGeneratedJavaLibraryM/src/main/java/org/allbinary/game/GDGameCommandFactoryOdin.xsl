<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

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
package allbinary
// jpackage org.allbinary.game
// jimport javax.microedition.lcdui.Command
// jimport org.allbinary.logic.string.StringUtil

// jclass GDGameCommandFactory extends Object
// jfield GDGameCommandFactory</xsl:text><xsl:for-each select="layouts"><xsl:text> </xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT</xsl:text></xsl:for-each><xsl:text>
GDGameCommandFactory__sinit: i64 = 0;
GDGameCommandFactory__sv_instance: i64 = 0;
GDGameCommandFactory__sget_instance :: proc() -&gt; i64 { GDGameCommandFactory__clinit(); return GDGameCommandFactory__sv_instance; }
GDGameCommandFactory__sset_instance :: proc(v: i64) -&gt; i64 { GDGameCommandFactory__clinit(); GDGameCommandFactory__sv_instance = v; return v; }
GDGameCommandFactory__clinit :: proc() -&gt; i64 {
    if GDGameCommandFactory__sinit != 0 { return 0; }
    GDGameCommandFactory__sinit = 1;
    Object__clinit();
    GDGameCommandFactory__sv_instance = GDGameCommandFactory__new_0();
    return 0;
}
GDGameCommandFactory__initFields :: proc(this: i64) -&gt; i64 {
</xsl:text><xsl:for-each select="layouts"><xsl:text>    GDGameCommandFactory__uset_</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz ','ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT(this, Command__new_4(jr_str("</xsl:text><xsl:value-of select="name"/><xsl:text>"), jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), Command__sget_SCREEN(), 1));
    if jexc != 0 { return 0; }
</xsl:text></xsl:for-each><xsl:text>    return 0;
}
GDGameCommandFactory__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameCommandFactory__initFields(this);
}
GDGameCommandFactory__new_0 :: proc() -&gt; i64 {
    GDGameCommandFactory__clinit();
    this := jnew(jcid_GDGameCommandFactory, jsize_GDGameCommandFactory);
    GDGameCommandFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameCommandFactory__s_getInstance_0 :: proc() -&gt; i64 {
    GDGameCommandFactory__clinit();
        { return GDGameCommandFactory__sget_instance(); }
    return 0;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
