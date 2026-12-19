<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;AllowNullLiteral&gt;]
type GDLazyResources =
    [&lt;DefaultValue(false)&gt;] val mutable gdResources : GDResources
    [&lt;DefaultValue(false)&gt;] val mutable imageResourceWidthArray : int[]
    [&lt;DefaultValue(false)&gt;] val mutable imageResourceHeightArray : int[]
    [&lt;DefaultValue(false)&gt;] val mutable requiredResourcesBeforeLoadingArray : string[]
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : GDLazyResources
    static member instance with get() : GDLazyResources = (GDLazyResources.jclinit(); GDLazyResources.jcell_instance) and set (jvalue: GDLazyResources) = (GDLazyResources.jclinit(); GDLazyResources.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDLazyResources.jclinitDone then
            GDLazyResources.jclinitDone &lt;- true
            GDLazyResources.jclinitBody()
    static member private jclinitBody() : unit =
        GDLazyResources.jcell_instance &lt;- (new GDLazyResources())
        ()
    new () as this =
        {  }
        then
            this.jfields_GDLazyResources()
    member this.jfields_GDLazyResources() : unit =
        this.gdResources &lt;- GDResources.getInstance()
        this.imageResourceWidthArray &lt;- ([| 32</xsl:text>
<xsl:for-each select="width"><xsl:text>; </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text> |] : int[])
        this.imageResourceHeightArray &lt;- ([| 32</xsl:text>
<xsl:for-each select="height"><xsl:text>; </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text> |] : int[])
        this.requiredResourcesBeforeLoadingArray &lt;- ([| </xsl:text><xsl:for-each select="required"><xsl:if test="position() &gt; 1">; </xsl:if><xsl:text>this.gdResources.</xsl:text><xsl:value-of select="@name"/></xsl:for-each><xsl:text> |] : string[])
        ()
    
    static member getInstance() : GDLazyResources =
        GDLazyResources.instance


</xsl:text>
</xsl:template>
</xsl:stylesheet>
