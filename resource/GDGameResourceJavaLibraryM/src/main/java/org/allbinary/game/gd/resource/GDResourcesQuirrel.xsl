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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

::GDResources &lt;- class(::JObject) {
    static jclassname = "GDResources";
    static jpackage = "org.allbinary.game.gd.resource";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDResources"];
    currentLayoutRequiredTotal = 0;
    BLANK = null;
</xsl:text><xsl:for-each select="/template/resource[not(@icon='true') and not(starts-with(@prefix,'//'))]"><xsl:text>    </xsl:text><xsl:value-of select="@name"/><xsl:text> = null;
</xsl:text></xsl:for-each><xsl:text>    resourceStringArray = null;

    function initFields_GDResources() {
        ;
        this.BLANK = "blank.png";
</xsl:text><xsl:for-each select="/template/resource[not(@icon='true') and not(starts-with(@prefix,'//'))]"><xsl:text>        this.</xsl:text><xsl:value-of select="@name"/><xsl:text> = "</xsl:text><xsl:value-of select="@value"/><xsl:text>";
</xsl:text></xsl:for-each><xsl:text>        this.resourceStringArray = [this.BLANK</xsl:text><xsl:for-each select="/template/arrayResource[not(starts-with(@prefix,'//'))]"><xsl:text>, this.</xsl:text><xsl:value-of select="@name"/><xsl:text></xsl:text></xsl:for-each><xsl:text>];
    }

    function jinit_GDResources_0() {
        if (::GDResources.jclinitstate[0] != 3) ::jclinit(::GDResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDResources();
        return this;
    }
    function staticGet_instance() {
        if (::GDResources.jclinitstate[0] != 3) {
            ::jclinit(::GDResources);
            if (!("GDResources.instance" in ::jstatic)) {
                ::jstatic["GDResources.instance"] &lt;- null;
                ::jstatic["GDResources.instance"] &lt;- ::GDResources().jinit_GDResources_0();
            }
        }
        return ::jstatic["GDResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GDResources.jclinitstate[0] != 3) ::jclinit(::GDResources);
        ::jstatic["GDResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDResources.staticGet_instance();
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
