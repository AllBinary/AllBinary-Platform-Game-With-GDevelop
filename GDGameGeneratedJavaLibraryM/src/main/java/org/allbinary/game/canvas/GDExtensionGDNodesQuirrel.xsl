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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
::GDExtensionGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GDExtensionGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDExtensionGDNodes"];
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdNodeStatsFactory = null;

    function initFields_GDExtensionGDNodes() {
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GDExtensionGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GDExtensionGDNodes);
            if (!("GDExtensionGDNodes.instance" in ::jstatic)) {
                ::jstatic["GDExtensionGDNodes.instance"] &lt;- null;
                ::jstatic["GDExtensionGDNodes.instance"] &lt;- ::GDExtensionGDNodes().jinit_GDExtensionGDNodes_0();
            }
        }
        return ::jstatic["GDExtensionGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GDExtensionGDNodes.jclinitstate[0] != 3) ::jclinit(::GDExtensionGDNodes);
        ::jstatic["GDExtensionGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDExtensionGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDExtensionGDNodes.staticGet_instance();
    }
    

    function jinit_GDExtensionGDNodes_0() {
        if (::GDExtensionGDNodes.jclinitstate[0] != 3) ::jclinit(::GDExtensionGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GDExtensionGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function mod_2(value, mod) {
        return (value % mod);
    }
    

    // jquirrel overload: int
    function round_1_jo1(value) {
        return value;
    }
    

    // jquirrel overload: long
    // Quirrel: round_1 (value) left out: Java overloads with the same arity and the same body as the round_1 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: float
    function round_1_jo2(value) {
        return ::jtofloat(::Math.round_1(value));
    }

    // Quirrel: Java overloads of round_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function round_1(jarg0) {
        if (::jquirreloverload([jarg0], "int")) return this.round_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "long")) return this.round_1_jo1(jarg0);
        return this.round_1_jo2(jarg0);
    }
    

    function GetArgumentAsNumber_1(value) {
        return value;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
