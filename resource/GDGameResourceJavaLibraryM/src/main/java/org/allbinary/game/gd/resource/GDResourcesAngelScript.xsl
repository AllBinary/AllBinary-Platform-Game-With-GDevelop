<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

class GDResources : JObjectBase
{
    int currentLayoutRequiredTotal;
    string BLANK;
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    string </xsl:text><xsl:value-of select="@name"/><xsl:text>;
</xsl:text></xsl:for-each>
<xsl:text>    string[]@ resourceStringArray;

    // Java field initializers run after the super constructor
    void jfields_GDResources()
    {
    
    this.BLANK = "blank.png";
</xsl:text>
<xsl:for-each select="resource[not(@icon = 'true') and not(starts-with(@prefix, '//'))]"><xsl:text>    this.</xsl:text><xsl:value-of select="@name"/><xsl:text> = "</xsl:text><xsl:value-of select="@value"/><xsl:text>";
</xsl:text></xsl:for-each>
<xsl:text>    @this.resourceStringArray = array&lt;string&gt; = {this.BLANK</xsl:text>
<xsl:for-each select="arrayResource[not(starts-with(@prefix, '//'))]"><xsl:text>, this.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>};
    }

    GDResources@ jinit_GDResources()
    {
        this.jfields_GDResources();
        return this;
    }
}

namespace GDResources
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDResources().jinit_GDResources();
    }

    GDResources@ jcell_instance;
    GDResources@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDResources@ value) property { jclinit(); @jcell_instance = value; }
    

    GDResources@ getInstance()
    {
        return GDResources::instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
