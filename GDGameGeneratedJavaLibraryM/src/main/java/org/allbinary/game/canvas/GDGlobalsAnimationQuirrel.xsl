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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
::GDGlobalsSpecialAnimation &lt;- class(::GDSpecialAnimation) {
    static jclassname = "GDGlobalsSpecialAnimation";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGlobalsSpecialAnimation"];
    nullUtil = null;
    arrayUtil = null;
    pointFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;

    function initFields_GDGlobalsSpecialAnimation() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
    }
    function staticGet_instance() {
        if (::GDGlobalsSpecialAnimation.jclinitstate[0] != 3) {
            ::jclinit(::GDGlobalsSpecialAnimation);
            if (!("GDGlobalsSpecialAnimation.instance" in ::jstatic)) {
                ::jstatic["GDGlobalsSpecialAnimation.instance"] &lt;- null;
                ::jstatic["GDGlobalsSpecialAnimation.instance"] &lt;- ::GDGlobalsSpecialAnimation().jinit_GDGlobalsSpecialAnimation_0();
            }
        }
        return ::jstatic["GDGlobalsSpecialAnimation.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGlobalsSpecialAnimation.jclinitstate[0] != 3) ::jclinit(::GDGlobalsSpecialAnimation);
        ::jstatic["GDGlobalsSpecialAnimation.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGlobalsSpecialAnimation, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDGlobalsSpecialAnimation.staticGet_instance();
    }
    

    function jinit_GDGlobalsSpecialAnimation_0() {
        if (::GDGlobalsSpecialAnimation.jclinitstate[0] != 3) ::jclinit(::GDGlobalsSpecialAnimation);
        ::GDSpecialAnimation.jinit_GDSpecialAnimation_0.call(this);
        this.initFields_GDGlobalsSpecialAnimation();
        this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function process_1(timeDelta) {
        try {
            local size = 0;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function paint_3(graphics, x, y) {
        local basicColorUtil = ::BasicColorSetUtil.getInstance_0();
        basicColorUtil.setBasicColorP3_3(graphics, ::BasicColorFactory.getInstance_0().RED, ::jcall(::BasicColorFactory.getInstance_0().RED, "intValue_0"));
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
