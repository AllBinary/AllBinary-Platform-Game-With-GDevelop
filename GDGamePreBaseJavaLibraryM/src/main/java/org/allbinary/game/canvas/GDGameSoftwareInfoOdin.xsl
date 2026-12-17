<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="shortName">
  <xsl:choose>
    <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
    <xsl:otherwise><xsl:call-template name="after-lastIndexOf">
      <xsl:with-param name="string" select="properties/packageName"/>
      <xsl:with-param name="char" select="'.'"/>
    </xsl:call-template></xsl:otherwise>
  </xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
  <xsl:message terminate="yes">Expected a short name of 1 to 8 characters.</xsl:message>
</xsl:if>
<xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.logic.system.SoftwareInformation
// jimport org.allbinary.logic.system.security.licensing.ClientInformation

// jclass GDGameSoftwareInfo extends Object
GDGameSoftwareInfo__sinit: i64 = 0;
GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION: i64 = 0;
GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION :: proc() -&gt; i64 { GDGameSoftwareInfo__clinit(); return GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION; }
GDGameSoftwareInfo__sset_TEMP_HACK_CLIENT_INFORMATION :: proc(v: i64) -&gt; i64 { GDGameSoftwareInfo__clinit(); GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION = v; return v; }
GDGameSoftwareInfo__sv_SINGLETON: i64 = 0;
GDGameSoftwareInfo__sget_SINGLETON :: proc() -&gt; i64 { GDGameSoftwareInfo__clinit(); return GDGameSoftwareInfo__sv_SINGLETON; }
GDGameSoftwareInfo__sset_SINGLETON :: proc(v: i64) -&gt; i64 { GDGameSoftwareInfo__clinit(); GDGameSoftwareInfo__sv_SINGLETON = v; return v; }
GDGameSoftwareInfo__clinit :: proc() -&gt; i64 {
    if GDGameSoftwareInfo__sinit != 0 { return 0; }
    GDGameSoftwareInfo__sinit = 1;
    Object__clinit();
    GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    GDGameSoftwareInfo__sv_SINGLETON = SoftwareInformation__new_3(jr_str("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame"), jr_str("1.2.0"), jr_str("</xsl:text><xsl:value-of select="$shortName"/><xsl:text>"));
    return 0;
}
GDGameSoftwareInfo__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
GDGameSoftwareInfo__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDGameSoftwareInfo__initFields(this);
}
GDGameSoftwareInfo__new_0 :: proc() -&gt; i64 {
    GDGameSoftwareInfo__clinit();
    this := jnew(jcid_GDGameSoftwareInfo, jsize_GDGameSoftwareInfo);
    GDGameSoftwareInfo__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameSoftwareInfo__s_setTempClientInformation_1 :: proc(p_clientInformation: i64) -&gt; i64 {
    GDGameSoftwareInfo__clinit();
    l_clientInformation: i64 = p_clientInformation;
        GDGameSoftwareInfo__sset_TEMP_HACK_CLIENT_INFORMATION(l_clientInformation);
    return 0;
}
GDGameSoftwareInfo__s_getInstance_0 :: proc() -&gt; i64 {
    GDGameSoftwareInfo__clinit();
        { return GDGameSoftwareInfo__sget_SINGLETON(); }
    return 0;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
