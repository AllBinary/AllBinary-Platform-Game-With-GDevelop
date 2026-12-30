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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

::GDGlobalsGDObjectsFactory &lt;- class(::JObject) {
    static jclassname = "GDGlobalsGDObjectsFactory";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGlobalsGDObjectsFactory"];
    logUtil = null;
    stringUtil = null;
    gdBehaviorUtil = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;

    function initFields_GDGlobalsGDObjectsFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.gdBehaviorUtil = ::GDBehaviorUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
    }
    function staticGet_instance() {
        if (::GDGlobalsGDObjectsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDGlobalsGDObjectsFactory);
            if (!("GDGlobalsGDObjectsFactory.instance" in ::jstatic)) {
                ::jstatic["GDGlobalsGDObjectsFactory.instance"] &lt;- null;
                ::jstatic["GDGlobalsGDObjectsFactory.instance"] &lt;- ::GDGlobalsGDObjectsFactory().jinit_GDGlobalsGDObjectsFactory_0();
            }
        }
        return ::jstatic["GDGlobalsGDObjectsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGlobalsGDObjectsFactory.jclinitstate[0] != 3) ::jclinit(::GDGlobalsGDObjectsFactory);
        ::jstatic["GDGlobalsGDObjectsFactory.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGlobalsGDObjectsFactory, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        return ::GDGlobalsGDObjectsFactory.staticGet_instance();
    }
    

    function getInstance_0() {
        return ::GDGlobalsGDObjectsFactory.staticGet_instance();
    }
    

    function jinit_GDGlobalsGDObjectsFactory_0() {
        if (::GDGlobalsGDObjectsFactory.jclinitstate[0] != 3) ::jclinit(::GDGlobalsGDObjectsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGlobalsGDObjectsFactory();
        return this;
    }
}

//ObjectsGroups - GDObject
::GDGlobalsGDObjectsFactory_Enemy &lt;- class(::GDObject) {
    static jclassname = "GDGlobalsGDObjectsFactory_Enemy";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    jouter = null;
    stringUtil = null;
    tsUtil = null;

    function initFields_GDGlobalsGDObjectsFactory_Enemy() {
            ;
            this.stringUtil = ::StringUtil.getInstance_0();
            this.tsUtil = ::TsUtil.getInstance_0();
    }
        

        function jinit_GDGlobalsGDObjectsFactory_Enemy_5(jouter, width, height, name, type_) {
            ::GDObject.jinit_GDObject_4.call(this, width, height, name, type_);
            this.initFields_GDGlobalsGDObjectsFactory_Enemy();
            this.jouter = jouter;
            return this;
        }
        

        function reset_0() {
            this.initialVariables.reset_0();
        }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
