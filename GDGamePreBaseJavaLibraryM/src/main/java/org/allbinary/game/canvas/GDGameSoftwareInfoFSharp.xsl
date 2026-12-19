<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/indexof.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:variable name="shortName">
    <xsl:choose>
        <xsl:when test="properties/shortName"><xsl:value-of select="properties/shortName"/></xsl:when>
        <xsl:otherwise>
            <xsl:call-template name="after-lastIndexOf">
                <xsl:with-param name="string" select="properties/packageName"/>
                <xsl:with-param name="char" select="'.'"/>
            </xsl:call-template>
        </xsl:otherwise>
    </xsl:choose>
</xsl:variable>
<xsl:if test="string-length($shortName) = 0 or string-length($shortName) &gt; 8">
    <xsl:message terminate="yes">Expected a short name of 1 to 8 characters.</xsl:message>
</xsl:if>
<xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify

[&lt;AllowNullLiteral&gt;]
type GDGameSoftwareInfo =
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_TEMP_HACK_CLIENT_INFORMATION : obj
    static member TEMP_HACK_CLIENT_INFORMATION with get() : obj = (GDGameSoftwareInfo.jclinit(); GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION) and set (jvalue: obj) = (GDGameSoftwareInfo.jclinit(); GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_SINGLETON : SoftwareInformation
    static member SINGLETON with get() : SoftwareInformation = (GDGameSoftwareInfo.jclinit(); GDGameSoftwareInfo.jcell_SINGLETON) and set (jvalue: SoftwareInformation) = (GDGameSoftwareInfo.jclinit(); GDGameSoftwareInfo.jcell_SINGLETON &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDGameSoftwareInfo.jclinitDone then
            GDGameSoftwareInfo.jclinitDone &lt;- true
            GDGameSoftwareInfo.jclinitBody()
    static member private jclinitBody() : unit =
        GDGameSoftwareInfo.jcell_TEMP_HACK_CLIENT_INFORMATION &lt;- NullUtil.getInstance().NULL_OBJECT
        GDGameSoftwareInfo.jcell_SINGLETON &lt;- (new SoftwareInformation("</xsl:text><xsl:value-of select="properties/packageName"/><xsl:text>.GDGame", "1.2.0", "</xsl:text><xsl:value-of select="$shortName"/><xsl:text>"))
        ()
    new () =
        {  }
    
    static member setTempClientInformation(clientInformation: ClientInformation) : unit =
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION &lt;- clientInformation
    
    static member getInstance() : SoftwareInformation =
        GDGameSoftwareInfo.SINGLETON


</xsl:text>
</xsl:template>
</xsl:stylesheet>
