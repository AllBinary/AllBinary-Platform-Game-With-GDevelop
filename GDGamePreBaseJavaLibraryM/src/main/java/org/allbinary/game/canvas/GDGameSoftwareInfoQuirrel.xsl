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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

::GDGameSoftwareInfo &lt;- class(::JObject) {
    static jclassname = "GDGameSoftwareInfo";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameSoftwareInfo"];

    function initFields_GDGameSoftwareInfo() {
    }

    function jinit_GDGameSoftwareInfo_0() {
        if (::GDGameSoftwareInfo.jclinitstate[0] != 3) ::jclinit(::GDGameSoftwareInfo);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameSoftwareInfo();
        return this;
    }
    function staticGet_USES_RIGHT_MOUSE_BUTTON() {
        if (!("GDGameSoftwareInfo.USES_RIGHT_MOUSE_BUTTON" in ::jstatic)) ::jstatic["GDGameSoftwareInfo.USES_RIGHT_MOUSE_BUTTON"] &lt;- false;
        return ::jstatic["GDGameSoftwareInfo.USES_RIGHT_MOUSE_BUTTON"];
    }
    function staticSet_USES_RIGHT_MOUSE_BUTTON(value) {
        if (::GDGameSoftwareInfo.jclinitstate[0] != 3) ::jclinit(::GDGameSoftwareInfo);
        ::jstatic["GDGameSoftwareInfo.USES_RIGHT_MOUSE_BUTTON"] &lt;- value;
        return value;
    };
    function staticGet_TEMP_HACK_CLIENT_INFORMATION() {
        if (::GDGameSoftwareInfo.jclinitstate[0] != 3) {
            ::jclinit(::GDGameSoftwareInfo);
            if (!("GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION" in ::jstatic)) {
                ::jstatic["GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION"] &lt;- null;
                ::jstatic["GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION"];
    }
    function staticSet_TEMP_HACK_CLIENT_INFORMATION(value) {
        if (::GDGameSoftwareInfo.jclinitstate[0] != 3) ::jclinit(::GDGameSoftwareInfo);
        ::jstatic["GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION"] &lt;- value;
        return value;
    };
    function staticGet_SINGLETON() {
        if (::GDGameSoftwareInfo.jclinitstate[0] != 3) {
            ::jclinit(::GDGameSoftwareInfo);
            if (!("GDGameSoftwareInfo.SINGLETON" in ::jstatic)) {
                ::jstatic["GDGameSoftwareInfo.SINGLETON"] &lt;- null;
                ::jstatic["GDGameSoftwareInfo.SINGLETON"] &lt;- ::SoftwareInformation().jinit_SoftwareInformation_3("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame", "1.2.0", "invaders");
            }
        }
        return ::jstatic["GDGameSoftwareInfo.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::GDGameSoftwareInfo.jclinitstate[0] != 3) ::jclinit(::GDGameSoftwareInfo);
        ::jstatic["GDGameSoftwareInfo.SINGLETON"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameSoftwareInfo, ["USES_RIGHT_MOUSE_BUTTON", "TEMP_HACK_CLIENT_INFORMATION", "SINGLETON"]);
    }
    

    function setTempClientInformation_1(clientInformation) {
        if (::GDGameSoftwareInfo.jclinitstate[0] != 3) ::jclinit(::GDGameSoftwareInfo);
        ::GDGameSoftwareInfo.staticSet_TEMP_HACK_CLIENT_INFORMATION(clientInformation);
    }
    

    function getInstance_0() {
        return ::GDGameSoftwareInfo.staticGet_SINGLETON();
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
