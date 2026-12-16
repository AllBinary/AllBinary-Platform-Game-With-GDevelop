<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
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
module org_allbinary_game_GDGameMIDlet;

import jall;
static import javax_microedition_lcdui_Command;
static import javax_microedition_lcdui_Displayable;
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>static import org_allbinary_game_canvas_GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas;
static import org_allbinary_game_midlet_GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable;
</xsl:text>
</xsl:for-each>
<xsl:text>static import org_allbinary_canvas_RunnableCanvas;
static import org_allbinary_game_canvas_GDGameInputMappingHelpPaintable;
static import org_allbinary_game_commands_GameCommandsFactory;
static import org_allbinary_game_layer_GDGameLayerManager;
static import org_allbinary_media_audio_GDGameSoundsFactory;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_canvas_GameGlobalsFactory;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_GameMode;
static import org_allbinary_game_GameTypeFactory;
static import org_allbinary_game_midlet_LicenseCheckRunnableFactory;
static import org_allbinary_game_midlet_LicensedDemoSetupFactory;
static import org_allbinary_game_PlayerTypesFactory;
static import org_allbinary_game_score_HighScoresCanvasNoInputProcessorFactory;
static import org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface;
static import org_allbinary_game_identification_GroupFactory;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_identification_GroupLayerManagerListener;
static import org_allbinary_game_midlet_LicenseLevelUtil;
static import org_allbinary_game_midlet_LicenseLoadingTypeFactory;
static import org_allbinary_game_midlet_SpecialDemoGameMidlet;
static import org_allbinary_game_paint_help_HelpPaintable;
static import org_allbinary_game_score_NoHighScoresFactory;
static import org_allbinary_game_score_HighScoresPaintable;
static import org_allbinary_game_score_displayable_HighScoresCanvas;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import org_allbinary_graphics_color_BasicColor;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_image_opengles_OpenGLESImageExclusionUtil;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_system_security_licensing_ClientInformationFactory;
static import org_allbinary_media_audio_AllBinaryMediaManagerShutdown;
static import org_allbinary_media_audio_EarlySoundsFactory;
static import org_allbinary_midlet_MidletStrings;
static import org_allbinary_thread_PrimaryThreadPool;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_game_GDGameCommandFactory;

class GDGameMIDlet : org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet
{
    alias Command = javax_microedition_lcdui_Command.Command;
    alias Displayable = javax_microedition_lcdui_Displayable.Displayable;
</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>    alias GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas = org_allbinary_game_canvas_GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas.GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas;
    alias GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable = org_allbinary_game_midlet_GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable.GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable;
</xsl:text>
</xsl:for-each>
<xsl:text>    alias RunnableCanvas = org_allbinary_canvas_RunnableCanvas.RunnableCanvas;
    alias GDGameInputMappingHelpPaintable = org_allbinary_game_canvas_GDGameInputMappingHelpPaintable.GDGameInputMappingHelpPaintable;
    alias GameCommandsFactory = org_allbinary_game_commands_GameCommandsFactory.GameCommandsFactory;
    alias GDGameLayerManager = org_allbinary_game_layer_GDGameLayerManager.GDGameLayerManager;
    alias GDGameSoundsFactory = org_allbinary_media_audio_GDGameSoundsFactory.GDGameSoundsFactory;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias GameGlobalsFactory = org_allbinary_canvas_GameGlobalsFactory.GameGlobalsFactory;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias GameMode = org_allbinary_game_GameMode.GameMode;
    alias GameTypeFactory = org_allbinary_game_GameTypeFactory.GameTypeFactory;
    alias LicenseCheckRunnableFactory = org_allbinary_game_midlet_LicenseCheckRunnableFactory.LicenseCheckRunnableFactory;
    alias LicensedDemoSetupFactory = org_allbinary_game_midlet_LicensedDemoSetupFactory.LicensedDemoSetupFactory;
    alias PlayerTypesFactory = org_allbinary_game_PlayerTypesFactory.PlayerTypesFactory;
    alias HighScoresCanvasNoInputProcessorFactory = org_allbinary_game_score_HighScoresCanvasNoInputProcessorFactory.HighScoresCanvasNoInputProcessorFactory;
    alias GameCanvasRunnableInterface = org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface;
    alias GroupFactory = org_allbinary_game_identification_GroupFactory.GroupFactory;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias GroupLayerManagerListener = org_allbinary_game_layer_identification_GroupLayerManagerListener.GroupLayerManagerListener;
    alias LicenseLevelUtil = org_allbinary_game_midlet_LicenseLevelUtil.LicenseLevelUtil;
    alias LicenseLoadingTypeFactory = org_allbinary_game_midlet_LicenseLoadingTypeFactory.LicenseLoadingTypeFactory;
    alias SpecialDemoGameMidlet = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet;
    alias HelpPaintable = org_allbinary_game_paint_help_HelpPaintable.HelpPaintable;
    alias NoHighScoresFactory = org_allbinary_game_score_NoHighScoresFactory.NoHighScoresFactory;
    alias HighScoresPaintable = org_allbinary_game_score_HighScoresPaintable.HighScoresPaintable;
    alias HighScoresCanvas = org_allbinary_game_score_displayable_HighScoresCanvas.HighScoresCanvas;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias BasicColor = org_allbinary_graphics_color_BasicColor.BasicColor;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias OpenGLESImageExclusionUtil = org_allbinary_image_opengles_OpenGLESImageExclusionUtil.OpenGLESImageExclusionUtil;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias ClientInformationFactory = org_allbinary_logic_system_security_licensing_ClientInformationFactory.ClientInformationFactory;
    alias AllBinaryMediaManagerShutdown = org_allbinary_media_audio_AllBinaryMediaManagerShutdown.AllBinaryMediaManagerShutdown;
    alias EarlySoundsFactory = org_allbinary_media_audio_EarlySoundsFactory.EarlySoundsFactory;
    alias MidletStrings = org_allbinary_midlet_MidletStrings.MidletStrings;
    alias PrimaryThreadPool = org_allbinary_thread_PrimaryThreadPool.PrimaryThreadPool;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias GDGameCommandFactory = org_allbinary_game_GDGameCommandFactory.GDGameCommandFactory;
    private GameTickTimeDelayHelper gameTickTimeDelayHelper;
    private GameGlobalsFactory gameGlobalsFactory;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameMIDlet()
{
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
}
    static if (__traits(hasMember, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "getHelpPaintable") &amp;&amp; __traits(getOverloads, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "getHelpPaintable").length &gt; 0) alias getHelpPaintable = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet.getHelpPaintable;
    static if (__traits(hasMember, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "createDemoGameCanvasRunnableInterface") &amp;&amp; __traits(getOverloads, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "createDemoGameCanvasRunnableInterface").length &gt; 0) alias createDemoGameCanvasRunnableInterface = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet.createDemoGameCanvasRunnableInterface;
    static if (__traits(hasMember, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "createGameCanvasRunnable") &amp;&amp; __traits(getOverloads, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "createGameCanvasRunnable").length &gt; 0) alias createGameCanvasRunnable = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet.createGameCanvasRunnable;
    static if (__traits(hasMember, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "createHighScoresCanvas") &amp;&amp; __traits(getOverloads, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "createHighScoresCanvas").length &gt; 0) alias createHighScoresCanvas = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet.createHighScoresCanvas;
    static if (__traits(hasMember, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "getHighestLevel") &amp;&amp; __traits(getOverloads, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "getHighestLevel").length &gt; 0) alias getHighestLevel = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet.getHighestLevel;
    static if (__traits(hasMember, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "createGameLayerManager") &amp;&amp; __traits(getOverloads, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "createGameLayerManager").length &gt; 0) alias createGameLayerManager = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet.createGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "mediaShutdown") &amp;&amp; __traits(getOverloads, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "mediaShutdown").length &gt; 0) alias mediaShutdown = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet.mediaShutdown;
    static if (__traits(hasMember, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "setDisplay") &amp;&amp; __traits(getOverloads, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "setDisplay").length &gt; 0) alias setDisplay = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet.setDisplay;
    static if (__traits(hasMember, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "startGameCanvasRunnableInterface") &amp;&amp; __traits(getOverloads, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "startGameCanvasRunnableInterface").length &gt; 0) alias startGameCanvasRunnableInterface = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet.startGameCanvasRunnableInterface;
    static if (__traits(hasMember, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "commandAction") &amp;&amp; __traits(getOverloads, org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet, "commandAction").length &gt; 0) alias commandAction = org_allbinary_game_midlet_SpecialDemoGameMidlet.SpecialDemoGameMidlet.commandAction;
    

    this(ClientInformationFactory clientInformationFactory)
    {
        super(clientInformationFactory, LicenseLoadingTypeFactory.getIntance().OTHER, new LicensedDemoSetupFactory(), new LicenseCheckRunnableFactory());
        this.jfields_GDGameMIDlet();
        int SIZE = </xsl:text><xsl:value-of select="count(//objectsGroups) + count(//objects) + 1"/><xsl:text>;
        string[] groupNames = new string[](SIZE);
        string GROUP_ = "Group ";
        StringMaker stringBuilder = new StringMaker();
        for (int index = 0; index &lt; SIZE; index++) {
            stringBuilder.delete_(0, stringBuilder.length());
            groupNames[index] = jstr(stringBuilder.append(GROUP_).appendint(index));
        }
        GroupFactory.getInstance().init_(cast(short) (SIZE), groupNames);
        GroupLayerManagerListener.getInstance().init_(SIZE);
        OpenGLESImageExclusionUtil openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
</xsl:text>
<xsl:for-each select="properties/custom[custom_scale]"><xsl:text>        openGLESImageExclusionUtil.list.add("</xsl:text><xsl:value-of select="name"/><xsl:text>");
</xsl:text></xsl:for-each>
<xsl:text>    }
    

    override HelpPaintable getHelpPaintable()
    {
        return GDGameInputMappingHelpPaintable.getInstance();
    }
    

</xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text></xsl:text>
<xsl:if test="position() = 1"><xsl:text>    override GameCanvasRunnableInterface createDemoGameCanvasRunnableInterface()
    {
        return this.createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface();
    }
    

</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="position() = 2 or last() = 1"><xsl:text>    override GameCanvasRunnableInterface createGameCanvasRunnable(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        return this.createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager);
    }
    

</xsl:text></xsl:if>
<xsl:text>    GameCanvasRunnableInterface createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface()
    {
        return new GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, this.createGameLayerManager());
    }
    

    GameCanvasRunnableInterface createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        return new GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, allBinaryGameLayerManager);
    }
    

    void setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface()
    {
        this.logUtil.putF(this.commonStrings.START, this, "setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas");
        ProgressCanvasFactory.getInstance().start();
        ABHashtable hashtable = this.getStartStateHashtable();
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE);
        PrimaryThreadPool.getInstance().runTask(new GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable(this, hashtable));
    }
    

</xsl:text>
</xsl:for-each>
<xsl:text>    override HighScoresCanvas createHighScoresCanvas()
    {
        AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
        return new HighScoresCanvas(this, layerManager, layerManager.getGameInfo(), new HighScoresPaintable(), NoHighScoresFactory.getInstance(), new HighScoresCanvasNoInputProcessorFactory());
    }
    

    override int getHighestLevel()
    {
        PreLogUtil.put("******************Demo Level Limited To: 6", this, "getMaxLevel");
        return LicenseLevelUtil.getInstance().getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6);
    }
    

    override AllBinaryGameLayerManager createGameLayerManager()
    {
        GameInfo gameInfo = new GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, this.getHighestLevel(), </xsl:text><xsl:choose><xsl:when test="//variables[name = 'level']">GDGameGlobals.getInstance().level</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>);
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        BasicColor backgroundBasicColor = basicColorFactory.BLACK;
        BasicColor foregroundBasicColor = basicColorFactory.WHITE;
        return new GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo);
    }
    

    override void mediaShutdown()
    {
        this.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance());
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance());
        this.logUtil.putF(this.commonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
    }
    

    override void setDisplay(Displayable newDisplay)
    {
        this.gameGlobalsFactory.newDisplaybleTime = System.currentTimeMillis();
        super.setDisplay(newDisplay);
    }
    

    override void startGameCanvasRunnableInterface()
    {
        this.gameGlobalsFactory.newCanvas = true;
        super.startGameCanvasRunnableInterface();
    }
    

    override void commandAction(Command command, Displayable displayable2)
    {
        try {
            GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();
            Displayable displayable = this.getCurrentDisplayable();
            if ((jcast!(RunnableCanvas)(displayable) !is null)) {
                RunnableCanvas runnableCanvas = jcast!(RunnableCanvas)(displayable);
                runnableCanvas.end2();
            }
            </xsl:text>
<xsl:for-each select="layouts">
    <xsl:variable name="layoutName">
        <xsl:call-template name="camelcase">
            <xsl:with-param name="text" select="translate(name, '_', ' ')"/>
        </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="commandName">
        <xsl:call-template name="upper-case">
            <xsl:with-param name="text" select="translate(name, ' ', '_')"/>
        </xsl:call-template>
    </xsl:variable>
<xsl:text>if (command.equals(gdGameCommandFactory.</xsl:text><xsl:value-of select="$commandName"/><xsl:text>_GD_LAYOUT)) {
                if (this.gameStartTimeHelper.isTimeTNT()) {
                    this.setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface();
                } else {
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings.getInstance().COMMAND_ACTION);
                }
            } else </xsl:text>
</xsl:for-each>
<xsl:text>{
                super.commandAction(command, displayable2);
            }
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e);
            if (command !is GameCommandsFactory.getInstance().EXIT_COMMAND) {
                this.exitProgress(false);
            }
        }
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
