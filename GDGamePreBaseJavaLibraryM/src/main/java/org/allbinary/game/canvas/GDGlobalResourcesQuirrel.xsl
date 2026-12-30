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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
::GDGlobalSpecialAnimationResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GDGlobalSpecialAnimationResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGlobalSpecialAnimationResources"];

    function initFields_GDGlobalSpecialAnimationResources() {
    }
    function staticGet_instance() {
        if (::GDGlobalSpecialAnimationResources.jclinitstate[0] != 3) {
            ::jclinit(::GDGlobalSpecialAnimationResources);
            if (!("GDGlobalSpecialAnimationResources.instance" in ::jstatic)) {
                ::jstatic["GDGlobalSpecialAnimationResources.instance"] &lt;- null;
                ::jstatic["GDGlobalSpecialAnimationResources.instance"] &lt;- ::GDGlobalSpecialAnimationResources().jinit_GDGlobalSpecialAnimationResources_0();
            }
        }
        return ::jstatic["GDGlobalSpecialAnimationResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGlobalSpecialAnimationResources.jclinitstate[0] != 3) ::jclinit(::GDGlobalSpecialAnimationResources);
        ::jstatic["GDGlobalSpecialAnimationResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGlobalSpecialAnimationResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDGlobalSpecialAnimationResources.staticGet_instance();
    }
    

    function jinit_GDGlobalSpecialAnimationResources_0() {
        if (::GDGlobalSpecialAnimationResources.jclinitstate[0] != 3) ::jclinit(::GDGlobalSpecialAnimationResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GDGlobalSpecialAnimationResources();
        return this;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
