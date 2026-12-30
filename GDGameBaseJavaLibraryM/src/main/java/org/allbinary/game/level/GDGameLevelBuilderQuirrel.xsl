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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
// package org.allbinary.game.level

::GDGamePhase1LevelBuilder &lt;- class(::JObject) {
    static jclassname = "GDGamePhase1LevelBuilder";
    static jpackage = "org.allbinary.game.level";
    static jinterfaces = " LayerInterfaceVisitor ";
    logUtil = null;
    commonStrings = null;
    commonSeps = null;
    COLORS = null;
    gdResources = null;
    layerManager = null;
    generatedWidth = 0;
    generatedHeight = 0;

    function initFields_GDGamePhase1LevelBuilder() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.COLORS = [::BasicColorFactory.getInstance_0().RED, ::BasicColorFactory.getInstance_0().GREEN];
        this.gdResources = ::GDResources.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_GDGamePhase1LevelBuilder_1(layerManager) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGamePhase1LevelBuilder();
        this.layerManager = layerManager;
        return this;
    }
    

    function init_0() {
        local scale = ::GD0LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::jtofloat(1.0);
        local layerInterfaceFactory = ::LayerInterfaceFactory.getInstance_0();
        layerInterfaceFactory.init_0();
        { let jso1 = ::TempMovementBehaviorFactory.getInstance_0(); jso1.movementBehavior = ::TempNoMapMovementBehavior.getInstance_0() };
        local artificialIntelligenceInterfaceFactoryInterfaceFactory = ::ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance_0();
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear_0();
    }
    

    function build_0() {
        this.init_0();
    }
    

    function visit_1(layerInterface) {
        layerInterface.setVisible_1(true);
        this.layerManager.append_1(layerInterface);
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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
// package org.allbinary.game.level

::GDGameTitleLevelBuilder &lt;- class(::JObject) {
    static jclassname = "GDGameTitleLevelBuilder";
    static jpackage = "org.allbinary.game.level";
    static jinterfaces = " LayerInterfaceVisitor ";
    logUtil = null;
    commonStrings = null;
    commonSeps = null;
    COLORS = null;
    gdResources = null;
    layerManager = null;
    generatedWidth = 0;
    generatedHeight = 0;

    function initFields_GDGameTitleLevelBuilder() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.COLORS = [::BasicColorFactory.getInstance_0().RED, ::BasicColorFactory.getInstance_0().GREEN];
        this.gdResources = ::GDResources.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_GDGameTitleLevelBuilder_1(layerManager) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDGameTitleLevelBuilder();
        this.layerManager = layerManager;
        return this;
    }
    

    function init_0() {
        local scale = ::GD1LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        local layerInterfaceFactory = ::LayerInterfaceFactory.getInstance_0();
        layerInterfaceFactory.init_0();
        { let jso1 = ::TempMovementBehaviorFactory.getInstance_0(); jso1.movementBehavior = ::TempNoMapMovementBehavior.getInstance_0() };
        local artificialIntelligenceInterfaceFactoryInterfaceFactory = ::ArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance_0();
        artificialIntelligenceInterfaceFactoryInterfaceFactory.clear_0();
    }
    

    function build_0() {
        this.init_0();
    }
    

    function visit_1(layerInterface) {
        layerInterface.setVisible_1(true);
        this.layerManager.append_1(layerInterface);
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
