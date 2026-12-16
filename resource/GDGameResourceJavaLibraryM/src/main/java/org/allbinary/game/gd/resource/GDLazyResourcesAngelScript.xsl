<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/template">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

class GDLazyResources : JObjectBase
{
    GDResources@ gdResources;
    int[]@ imageResourceWidthArray;
    int[]@ imageResourceHeightArray;
    string[]@ requiredResourcesBeforeLoadingArray;

    // Java field initializers run after the super constructor
    void jfields_GDLazyResources()
    {
    @this.gdResources = GDResources::getInstance();
    @this.imageResourceWidthArray = array&lt;int&gt; = {32</xsl:text>
<xsl:for-each select="width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>};
    @this.imageResourceHeightArray = array&lt;int&gt; = {32</xsl:text>
<xsl:for-each select="height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text>};
    @this.requiredResourcesBeforeLoadingArray = array&lt;string&gt; = {</xsl:text><xsl:for-each select="required"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>this.gdResources.</xsl:text><xsl:value-of select="@name"/></xsl:for-each><xsl:text>};
    }

    GDLazyResources@ jinit_GDLazyResources()
    {
        this.jfields_GDLazyResources();
        return this;
    }
}

namespace GDLazyResources
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDLazyResources().jinit_GDLazyResources();
    }

    GDLazyResources@ jcell_instance;
    GDLazyResources@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDLazyResources@ value) property { jclinit(); @jcell_instance = value; }
    

    GDLazyResources@ getInstance()
    {
        return GDLazyResources::instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
