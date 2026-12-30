<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLazyResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

::GDLazyResources &lt;- class(::JObject) {
    static jclassname = "GDLazyResources";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDLazyResources"];
    gdResources = null;
    imageResourceWidthArray = null;
    imageResourceHeightArray = null;
    requiredResourcesBeforeLoadingArray = null;

    function initFields_GDLazyResources() {
        this.gdResources = ::GDResources.getInstance_0();
        this.imageResourceWidthArray = [32</xsl:text><xsl:for-each select="/template/width"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>];
        this.imageResourceHeightArray = [32</xsl:text><xsl:for-each select="/template/height"><xsl:text>, </xsl:text><xsl:value-of select="@value"/><xsl:text></xsl:text></xsl:for-each><xsl:text>];
        this.requiredResourcesBeforeLoadingArray = [</xsl:text><xsl:for-each select="/template/required"><xsl:text></xsl:text><xsl:if test="position() &gt; 1">, </xsl:if><xsl:text>this.gdResources.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each><xsl:text>];
    }

    function jinit_GDLazyResources_0() {
        if (::GDLazyResources.jclinitstate[0] != 3) ::jclinit(::GDLazyResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDLazyResources();
        return this;
    }
    function staticGet_instance() {
        if (::GDLazyResources.jclinitstate[0] != 3) {
            ::jclinit(::GDLazyResources);
            if (!("GDLazyResources.instance" in ::jstatic)) {
                ::jstatic["GDLazyResources.instance"] &lt;- null;
                ::jstatic["GDLazyResources.instance"] &lt;- ::GDLazyResources().jinit_GDLazyResources_0();
            }
        }
        return ::jstatic["GDLazyResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GDLazyResources.jclinitstate[0] != 3) ::jclinit(::GDLazyResources);
        ::jstatic["GDLazyResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDLazyResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDLazyResources.staticGet_instance();
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
