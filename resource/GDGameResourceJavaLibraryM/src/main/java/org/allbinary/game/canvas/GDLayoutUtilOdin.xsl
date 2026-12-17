<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig

// jclass GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil extends Object
// jfield GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil scale
GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__clinit(); return GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__sv_instance; }
GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__clinit(); GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__sinit = 1;
    Object__clinit();
    GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__sv_instance = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__new_0();
    return 0;
}
GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__uset_scale(this, jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>), jd(</xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>)));
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__clinit();
        { return GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__initFields(this);
    return 0;
}
GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil, jsize_GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil);
    GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
