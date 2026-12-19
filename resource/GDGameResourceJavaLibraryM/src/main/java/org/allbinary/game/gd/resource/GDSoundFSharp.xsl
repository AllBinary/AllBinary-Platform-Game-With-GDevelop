<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound =
    inherit CompositeSound
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_soundInterface : Sound
    static member soundInterface with get() : Sound = (GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.jclinit(); GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.jcell_soundInterface) and set (jvalue: Sound) = (GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.jclinit(); GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.jcell_soundInterface &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.jclinitDone then
            GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.jcell_soundInterface &lt;- (new GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound())
        ()
    
    new () =
        { inherit CompositeSound("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav") }
    
    static member getInstance() : Sound =
        GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound.soundInterface
    
    override this.getDuration() : int =
        </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>


</xsl:text>
</xsl:template>
</xsl:stylesheet>
