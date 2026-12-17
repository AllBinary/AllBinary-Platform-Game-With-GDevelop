<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:param name="GDNAME"/><xsl:param name="GD_FILE_NAME"/><xsl:param name="GD_DURATION"/>
<xsl:output method="text"/>
<xsl:template match="/">
<xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.gd.resource
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.media.audio.CompositeSound

// jclass GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound extends CompositeSound
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__sv_soundInterface: i64 = 0;
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__sget_soundInterface :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__clinit(); return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__sv_soundInterface; }
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__sset_soundInterface :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__clinit(); GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__sv_soundInterface = v; return v; }
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__sinit = 1;
    CompositeSound__clinit();
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__sv_soundInterface = GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__new_0();
    return 0;
}
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__init_0 :: proc(this: i64) -&gt; i64 {
        CompositeSound__init_1(this, jr_str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__initFields(this);
    return 0;
}
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound, jsize_GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound);
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__clinit();
        { return GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__sget_soundInterface(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$GDNAME"/><xsl:text>Sound__m_getDuration_0 :: proc(this: i64) -&gt; i64 {
        { return </xsl:text><xsl:value-of select="$GD_DURATION"/><xsl:text>; }
    return 0;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
