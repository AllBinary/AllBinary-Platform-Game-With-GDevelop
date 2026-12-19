<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;AllowNullLiteral&gt;]
type GDResources =
    [&lt;DefaultValue(false)&gt;] val mutable currentLayoutRequiredTotal : int
    [&lt;DefaultValue(false)&gt;] val mutable BLANK : string
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="@name"/><xsl:text> : string
</xsl:text></xsl:for-each>
<xsl:text>    [&lt;DefaultValue(false)&gt;] val mutable resourceStringArray : string[]
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GDResources
    static member instance with get() : GDResources = (GDResources.jclinit(); GDResources.jcell_instance) and set (jvalue: GDResources) = (GDResources.jclinit(); GDResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDResources.jclinitDone then
            GDResources.jclinitDone &lt;- true
            GDResources.jclinitBody()
    static member private jclinitBody() : unit =
        GDResources.jcell_instance &lt;- (new GDResources())
        ()
    new () as this =
        {  }
        then
            this.jfields_GDResources()
    member this.jfields_GDResources() : unit =
        this.BLANK &lt;- "blank.png"
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>        this.</xsl:text><xsl:value-of select="@name"/><xsl:text> &lt;- "</xsl:text><xsl:value-of select="@value"/><xsl:text>"
</xsl:text></xsl:for-each>
<xsl:text>        this.resourceStringArray &lt;- ([| this.BLANK</xsl:text>
<xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text>; this.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text> |] : string[])
        ()
    
    static member getInstance() : GDResources =
        GDResources.instance


</xsl:text>
</xsl:template>
</xsl:stylesheet>
