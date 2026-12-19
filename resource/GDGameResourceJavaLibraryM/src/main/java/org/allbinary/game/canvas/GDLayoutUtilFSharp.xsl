<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil =
    [&lt;DefaultValue(false)&gt;] val mutable scale : float32
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil
    static member instance with get() : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil = (GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.jclinit(); GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.jcell_instance) and set (jvalue: GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil) = (GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.jclinit(); GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.jclinitDone then
            GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.jcell_instance &lt;- (new GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil())
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil() : unit =
        this.scale &lt;- GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="/game/properties/scale/android"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se"/><xsl:text>)
        ()
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil =
        GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil.instance
    
    new () as this =
        {  }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="position() - 1"/><xsl:text>LayoutUtil()


</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
