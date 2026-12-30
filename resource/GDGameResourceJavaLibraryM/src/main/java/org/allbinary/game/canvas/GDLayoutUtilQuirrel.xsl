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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutUtil</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

::GD0LayoutUtil &lt;- class(::JObject) {
    static jclassname = "GD0LayoutUtil";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0LayoutUtil"];
    scale = 0.0;

    function initFields_GD0LayoutUtil() {
        this.scale = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
    }
    function staticGet_instance() {
        if (::GD0LayoutUtil.jclinitstate[0] != 3) {
            ::jclinit(::GD0LayoutUtil);
            if (!("GD0LayoutUtil.instance" in ::jstatic)) {
                ::jstatic["GD0LayoutUtil.instance"] &lt;- null;
                ::jstatic["GD0LayoutUtil.instance"] &lt;- ::GD0LayoutUtil().jinit_GD0LayoutUtil_0();
            }
        }
        return ::jstatic["GD0LayoutUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0LayoutUtil.jclinitstate[0] != 3) ::jclinit(::GD0LayoutUtil);
        ::jstatic["GD0LayoutUtil.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0LayoutUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GD0LayoutUtil.staticGet_instance();
    }
    

    function jinit_GD0LayoutUtil_0() {
        if (::GD0LayoutUtil.jclinitstate[0] != 3) ::jclinit(::GD0LayoutUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0LayoutUtil();
        return this;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

::GD1LayoutUtil &lt;- class(::JObject) {
    static jclassname = "GD1LayoutUtil";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1LayoutUtil"];
    scale = 0.0;

    function initFields_GD1LayoutUtil() {
        this.scale = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
    }
    function staticGet_instance() {
        if (::GD1LayoutUtil.jclinitstate[0] != 3) {
            ::jclinit(::GD1LayoutUtil);
            if (!("GD1LayoutUtil.instance" in ::jstatic)) {
                ::jstatic["GD1LayoutUtil.instance"] &lt;- null;
                ::jstatic["GD1LayoutUtil.instance"] &lt;- ::GD1LayoutUtil().jinit_GD1LayoutUtil_0();
            }
        }
        return ::jstatic["GD1LayoutUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1LayoutUtil.jclinitstate[0] != 3) ::jclinit(::GD1LayoutUtil);
        ::jstatic["GD1LayoutUtil.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1LayoutUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GD1LayoutUtil.staticGet_instance();
    }
    

    function jinit_GD1LayoutUtil_0() {
        if (::GD1LayoutUtil.jclinitstate[0] != 3) ::jclinit(::GD1LayoutUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1LayoutUtil();
        return this;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
