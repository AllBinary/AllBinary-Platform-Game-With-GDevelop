<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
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
 *)

[&lt;AllowNullLiteral&gt;]
type GDGameCommandFactory =
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT : Command
</xsl:text></xsl:for-each>
<xsl:text>    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GDGameCommandFactory
    static member instance with get() : GDGameCommandFactory = (GDGameCommandFactory.jclinit(); GDGameCommandFactory.jcell_instance) and set (jvalue: GDGameCommandFactory) = (GDGameCommandFactory.jclinit(); GDGameCommandFactory.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameCommandFactory.jclinitDone then
            GDGameCommandFactory.jclinitDone &lt;- true
            GDGameCommandFactory.jclinitBody()
    static member private jclinitBody() : unit =
        GDGameCommandFactory.jcell_instance &lt;- (new GDGameCommandFactory())
        ()
    new () as this =
        {  }
        then
            this.jfields_GDGameCommandFactory()
    member this.jfields_GDGameCommandFactory() : unit =
</xsl:text>
<xsl:for-each select="layouts"><xsl:text>        this.</xsl:text><xsl:value-of select="translate(name, 'abcdefghijklmnopqrstuvwxyz ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_')"/><xsl:text>_GD_LAYOUT &lt;- (new Command("</xsl:text><xsl:value-of select="name"/><xsl:text>", StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 1))
</xsl:text></xsl:for-each>
<xsl:text>        ()
    
    static member getInstance() : GDGameCommandFactory =
        GDGameCommandFactory.instance


</xsl:text>
</xsl:template>
</xsl:stylesheet>
