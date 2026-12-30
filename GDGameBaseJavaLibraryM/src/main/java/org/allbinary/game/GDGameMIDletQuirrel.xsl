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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

::GDGameBaseMIDlet &lt;- class(::SpecialDemoGameMidlet) {
    static joriginalname_GDGameBaseMIDlet = "org.allbinary.game.GDGameMIDlet";
    static jclassname = "GDGameBaseMIDlet";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " ";
    gameTickTimeDelayHelper = null;
    gameGlobalsFactory = null;

    function initFields_GDGameBaseMIDlet() {
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
    }
    

    function jinit_GDGameBaseMIDlet_1(clientInformationFactory) {
        ::SpecialDemoGameMidlet.jinit_SpecialDemoGameMidlet_4.call(this, clientInformationFactory, ::LicenseLoadingTypeFactory.getIntance_0().OTHER, ::LicensedDemoSetupFactory().jinit_LicensedDemoSetupFactory_0(), ::LicenseCheckRunnableFactory().jinit_LicenseCheckRunnableFactory_0());
        this.initFields_GDGameBaseMIDlet();
        local SIZE = 26;
        local groupNames = ::jnewarray(SIZE, null);
        local GROUP_ = "Group ";
        local stringBuilder = ::StringMaker().jinit_StringMaker_0();
        for (local index = 0; (index &lt; SIZE); index++) {
            stringBuilder.delete_2(0, ::jcall(stringBuilder, "length_0"));
            groupNames[index] = ::jcall(stringBuilder.append_1(GROUP_).appendint_1(index), "toString_0");
        }
        ::GroupFactory.getInstance_0().init_2(::jshort(SIZE), groupNames);
        ::GroupLayerManagerListener.getInstance_0().init_1(SIZE);
        local openGLESImageExclusionUtil = ::OpenGLESImageExclusionUtil.getInstance_0();
        return this;
    }
    

    function getHelpPaintable_0() {
        return ::GDGameInputMappingHelpPaintable.getInstance_0();
    }
    

    function createDemoGameCanvasRunnableInterface_0() {
        return this.createGDGamePhase1CanvasRunnableInterface_0();
    }
    

    function createGDGamePhase1CanvasRunnableInterface_0() {
        return ::GDGamePhase1Canvas().jinit_GDGamePhase1Canvas_3(this.abeClientInformation, this, this.createGameLayerManager_0());
    }
    

    function createGDGamePhase1CanvasRunnableInterface_1(allBinaryGameLayerManager) {
        return ::GDGamePhase1Canvas().jinit_GDGamePhase1Canvas_3(this.abeClientInformation, this, allBinaryGameLayerManager);
    }
    

    function setGDGamePhase1CanvasRunnableInterface_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "setGDGamePhase1Canvas");
        ::ProgressCanvasFactory.getInstance_0().start_0();
        local hashtable = this.getStartStateHashtable_0();
        this.setStartStateHashtable_1(::StdUtil.getInstance_0().NULL_TABLE);
        ::PrimaryThreadPool.getInstance_0().runTask_1(::GDGamePhase1CanvasRunnable().jinit_GDGamePhase1CanvasRunnable_2(this, hashtable));
    }
    

    function createGameCanvasRunnable_1(allBinaryGameLayerManager) {
        return this.createGDGameTitleCanvasRunnableInterface_1(allBinaryGameLayerManager);
    }
    

    function createGDGameTitleCanvasRunnableInterface_0() {
        return ::GDGameTitleCanvas().jinit_GDGameTitleCanvas_3(this.abeClientInformation, this, this.createGameLayerManager_0());
    }
    

    function createGDGameTitleCanvasRunnableInterface_1(allBinaryGameLayerManager) {
        return ::GDGameTitleCanvas().jinit_GDGameTitleCanvas_3(this.abeClientInformation, this, allBinaryGameLayerManager);
    }
    

    function setGDGameTitleCanvasRunnableInterface_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "setGDGameTitleCanvas");
        ::ProgressCanvasFactory.getInstance_0().start_0();
        local hashtable = this.getStartStateHashtable_0();
        this.setStartStateHashtable_1(::StdUtil.getInstance_0().NULL_TABLE);
        ::PrimaryThreadPool.getInstance_0().runTask_1(::GDGameTitleCanvasRunnable().jinit_GDGameTitleCanvasRunnable_2(this, hashtable));
    }
    

    function createHighScoresCanvas_0() {
        local layerManager = this.createGameLayerManager_0();
        return ::HighScoresCanvas().jinit_HighScoresCanvas_6(this, layerManager, layerManager.getGameInfo_0(), ::HighScoresPaintable().jinit_HighScoresPaintable_0(), ::NoHighScoresFactory.getInstance_0(), ::HighScoresCanvasNoInputProcessorFactory().jinit_HighScoresCanvasNoInputProcessorFactory_0());
    }
    

    function getHighestLevel_0() {
        ::PreLogUtil.put_3("******************Demo Level Limited To: 6", this, "getMaxLevel");
        return ::LicenseLevelUtil.getInstance_0().getMaxLevel_2(::GDGameLayerManager.staticGet_MAX_LEVEL(), 6);
    }
    

    function createGameLayerManager_0() {
        local gameInfo = ::GameInfo().jinit_GameInfo_5(::GameTypeFactory.getInstance_0().SINGLE_PLAYER, ::GameMode.staticGet_SERVER(), ::PlayerTypesFactory.getInstance_0().PLAYER_TYPE_ONE, this.getHighestLevel_0(), 1);
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        local backgroundBasicColor = basicColorFactory.BLACK;
        local foregroundBasicColor = basicColorFactory.WHITE;
        return ::GDGameLayerManager().jinit_GDGameLayerManager_3(backgroundBasicColor, foregroundBasicColor, gameInfo);
    }
    

    function mediaShutdown_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
        ::AllBinaryMediaManagerShutdown.shutdown_1(::EarlySoundsFactory.getInstance_0());
        ::AllBinaryMediaManagerShutdown.shutdown_1(::GDGameSoundsFactory.getInstance_0());
        this.logUtil.putF_3(this.commonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
    }
    

    function setDisplay_1(newDisplay) {
        { let jso1 = this.gameGlobalsFactory; jso1.newDisplaybleTime = ::System.currentTimeMillis_0() };
        ::SpecialDemoGameMidlet.setDisplay_1.call(this, newDisplay);
    }
    

    function startGameCanvasRunnableInterface_0() {
        this.gameGlobalsFactory.newCanvas = true;
        ::SpecialDemoGameMidlet.startGameCanvasRunnableInterface_0.call(this);
    }
    

    function commandAction_2(command, displayable2) {
        try {
            local gdGameCommandFactory = ::GDGameCommandFactory.getInstance_0();
            local displayable = this.getCurrentDisplayable_0();
            if (::jinstanceof(displayable, "RunnableCanvas")) {
                local runnableCanvas = displayable;
                runnableCanvas.end2_0();
            }
            if (::jcall(command, "equals_1", gdGameCommandFactory.PHASE1_GD_LAYOUT)) {
                if (this.gameStartTimeHelper.isTimeTNT_0()) {
                    this.setGDGamePhase1CanvasRunnableInterface_0();
                } else {
                    this.logUtil.putF_3("Starting Game Too Often", this, ::MidletStrings.getInstance_0().COMMAND_ACTION);
                }
            } else if (::jcall(command, "equals_1", gdGameCommandFactory.TITLE_GD_LAYOUT)) {
                if (this.gameStartTimeHelper.isTimeTNT_0()) {
                    this.setGDGameTitleCanvasRunnableInterface_0();
                } else {
                    this.logUtil.putF_3("Starting Game Too Often", this, ::MidletStrings.getInstance_0().COMMAND_ACTION);
                }
            } else {
                ::SpecialDemoGameMidlet.commandAction_2.call(this, command, displayable2);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, ::MidletStrings.getInstance_0().COMMAND_ACTION, e);
            if ((command != ::GameCommandsFactory.getInstance_0().EXIT_COMMAND)) {
                this.exitProgress_1(false);
            }
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
