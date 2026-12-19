<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.gd.resource

// jclass GDLazyResources extends Object
// jfield GDLazyResources gdResources imageResourceWidthArray imageResourceHeightArray requiredResourcesBeforeLoadingArray
GDLazyResources__sinit: i64 = 0;
GDLazyResources__sv_instance: i64 = 0;
GDLazyResources__sget_instance :: proc() -&gt; i64 { GDLazyResources__clinit(); return GDLazyResources__sv_instance; }
GDLazyResources__sset_instance :: proc(v: i64) -&gt; i64 { GDLazyResources__clinit(); GDLazyResources__sv_instance = v; return v; }
GDLazyResources__clinit :: proc() -&gt; i64 {
    if GDLazyResources__sinit != 0 { return 0; }
    GDLazyResources__sinit = 1;
    Object__clinit();
    GDLazyResources__sv_instance = GDLazyResources__new_0();
    return 0;
}
GDLazyResources__initFields :: proc(this: i64) -&gt; i64 {
    GDLazyResources__uset_gdResources(this, GDResources__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDLazyResources__uset_imageResourceWidthArray(this, jr_arrayOf([]i64{32</xsl:text><xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>}));
    if jexc != 0 { return 0; }
    GDLazyResources__uset_imageResourceHeightArray(this, jr_arrayOf([]i64{32</xsl:text><xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>}));
    if jexc != 0 { return 0; }
    GDLazyResources__uset_requiredResourcesBeforeLoadingArray(this, </xsl:text><xsl:choose><xsl:when test="required"><xsl:text>jr_arrayOf([]i64{</xsl:text><xsl:for-each select="required"><xsl:text></xsl:text><xsl:choose><xsl:when test="position()!=1"><xsl:text>, </xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text>jgetf_</xsl:text><xsl:value-of select="@name"/><xsl:text>(GDLazyResources__uget_gdResources(this))</xsl:text></xsl:for-each><xsl:text>})</xsl:text></xsl:when><xsl:otherwise><xsl:text>jr_newArray(0)</xsl:text></xsl:otherwise></xsl:choose><xsl:text>);
    if jexc != 0 { return 0; }
    return 0;
}
GDLazyResources__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDLazyResources__initFields(this);
}
GDLazyResources__new_0 :: proc() -&gt; i64 {
    GDLazyResources__clinit();
    this := jnew(jcid_GDLazyResources, jsize_GDLazyResources);
    GDLazyResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDLazyResources__s_getInstance_0 :: proc() -&gt; i64 {
    GDLazyResources__clinit();
        { return GDLazyResources__sget_instance(); }
    return 0;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
