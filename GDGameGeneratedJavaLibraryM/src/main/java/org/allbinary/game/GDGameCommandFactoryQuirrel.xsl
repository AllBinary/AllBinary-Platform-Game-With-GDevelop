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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameCommandFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
// package org.allbinary.game

::GDGameCommandFactory &lt;- class(::JObject) {
    static jclassname = "GDGameCommandFactory";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGameCommandFactory"];
    PHASE1_GD_LAYOUT = null;
    TITLE_GD_LAYOUT = null;

    function initFields_GDGameCommandFactory() {
        this.PHASE1_GD_LAYOUT = ::Command().jinit_Command_4("Phase1", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
        this.TITLE_GD_LAYOUT = ::Command().jinit_Command_4("Title", ::StringUtil.getInstance_0().EMPTY_STRING, ::Command.staticGet_SCREEN(), 1);
    }

    function jinit_GDGameCommandFactory_0() {
        if (::GDGameCommandFactory.jclinitstate[0] != 3) ::jclinit(::GDGameCommandFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameCommandFactory();
        return this;
    }
    function staticGet_instance() {
        if (::GDGameCommandFactory.jclinitstate[0] != 3) {
            ::jclinit(::GDGameCommandFactory);
            if (!("GDGameCommandFactory.instance" in ::jstatic)) {
                ::jstatic["GDGameCommandFactory.instance"] &lt;- null;
                ::jstatic["GDGameCommandFactory.instance"] &lt;- ::GDGameCommandFactory().jinit_GDGameCommandFactory_0();
            }
        }
        return ::jstatic["GDGameCommandFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGameCommandFactory.jclinitstate[0] != 3) ::jclinit(::GDGameCommandFactory);
        ::jstatic["GDGameCommandFactory.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGameCommandFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GDGameCommandFactory.staticGet_instance();
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
