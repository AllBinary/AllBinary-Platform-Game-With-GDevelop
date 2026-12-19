<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.gd.resource

// jclass GDResources extends Object
// jfield GDResources currentLayoutRequiredTotal BLANK</xsl:text><xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text> </xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each><xsl:text> resourceStringArray
GDResources__sinit: i64 = 0;
GDResources__sv_instance: i64 = 0;
GDResources__sget_instance :: proc() -&gt; i64 { GDResources__clinit(); return GDResources__sv_instance; }
GDResources__sset_instance :: proc(v: i64) -&gt; i64 { GDResources__clinit(); GDResources__sv_instance = v; return v; }
GDResources__clinit :: proc() -&gt; i64 {
    if GDResources__sinit != 0 { return 0; }
    GDResources__sinit = 1;
    Object__clinit();
    GDResources__sv_instance = GDResources__new_0();
    return 0;
}
GDResources__initFields :: proc(this: i64) -&gt; i64 {
    GDResources__uset_BLANK(this, jr_str("blank.png"));
    if jexc != 0 { return 0; }
</xsl:text><xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    GDResources__uset_</xsl:text><xsl:value-of select="@name"/><xsl:text>(this, jr_str("</xsl:text><xsl:value-of select="@value"/><xsl:text>"));
    if jexc != 0 { return 0; }
</xsl:text></xsl:for-each><xsl:text>    GDResources__uset_resourceStringArray(this, jr_arrayOf([]i64{GDResources__uget_BLANK(this)</xsl:text><xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text>, GDResources__uget_</xsl:text><xsl:value-of select="@name"/><xsl:text>(this)</xsl:text></xsl:for-each><xsl:text>}));
    if jexc != 0 { return 0; }
    return 0;
}
GDResources__init_0 :: proc(this: i64) -&gt; i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDResources__initFields(this);
}
GDResources__new_0 :: proc() -&gt; i64 {
    GDResources__clinit();
    this := jnew(jcid_GDResources, jsize_GDResources);
    GDResources__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDResources__s_getInstance_0 :: proc() -&gt; i64 {
    GDResources__clinit();
        { return GDResources__sget_instance(); }
    return 0;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
