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
// package org.allbinary.game

class GDGameMIDlet : SpecialDemoGameMidlet
{
    GameTickTimeDelayHelper@ gameTickTimeDelayHelper_GDGameMIDlet;
    GameGlobalsFactory@ gameGlobalsFactory_GDGameMIDlet;

    // Java field initializers run after the super constructor
    void jfields_GDGameMIDlet()
    {
    @this.gameTickTimeDelayHelper_GDGameMIDlet = GameTickTimeDelayHelperFactory::getInstance();
    @this.gameGlobalsFactory_GDGameMIDlet = GameGlobalsFactory::getInstance();
    }
    

    GDGameMIDlet@ jinit_GDGameMIDlet(ClientInformationFactory@ clientInformationFactory)
    {
        this.jinit_SpecialDemoGameMidlet(clientInformationFactory, LicenseLoadingTypeFactory::getIntance().OTHER, LicensedDemoSetupFactory().jinit_LicensedDemoSetupFactory(), LicenseCheckRunnableFactory().jinit_LicenseCheckRunnableFactory());
        this.jfields_GDGameMIDlet();
        int SIZE = </xsl:text><xsl:value-of select="count(//objectsGroups) + count(//objects) + 1"/><xsl:text>;
        string[]@ groupNames = array&lt;string&gt;(SIZE);
        string GROUP_ = "Group ";
        StringMaker@ stringBuilder = StringMaker().jinit_StringMaker();
        for (int index = 0; index &lt; SIZE; index++) {
            stringBuilder.delete(0, stringBuilder.length());
            groupNames[index] = stringBuilder.append(GROUP_).appendint(index).toString();
        }
        GroupFactory::getInstance().init(int16(SIZE), groupNames);
        GroupLayerManagerListener::getInstance().init(SIZE);
        OpenGLESImageExclusionUtil@ openGLESImageExclusionUtil = OpenGLESImageExclusionUtil::getInstance();
</xsl:text>
<xsl:for-each select="properties/custom[custom_scale]"><xsl:text>        openGLESImageExclusionUtil.list.add("</xsl:text><xsl:value-of select="name"/><xsl:text>");
</xsl:text></xsl:for-each>
<xsl:text>        return this;
    }
    

    HelpPaintable@ getHelpPaintable()
    {
        return GDGameInputMappingHelpPaintable::getInstance();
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
<xsl:if test="position() = 1"><xsl:text>    GameCanvasRunnableInterface@ createDemoGameCanvasRunnableInterface()
    {
        return this.createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface();
    }
    

</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="position() = 2 or last() = 1"><xsl:text>    GameCanvasRunnableInterface@ createGameCanvasRunnable(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        return this.createGDGame</xsl:text><xsl:value-of select="$layoutName"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager);
    }
    

</xsl:text></xsl:if>
<xsl:text>    GameCanvasRunnableInterface@ createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface()
    {
        return GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas().jinit_GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, this.createGameLayerManager());
    }
    

    GameCanvasRunnableInterface@ createGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface(AllBinaryGameLayerManager@ allBinaryGameLayerManager)
    {
        return GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas().jinit_GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas(this.abeClientInformation, this, allBinaryGameLayerManager);
    }
    

    void setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnableInterface()
    {
        this.logUtil.putF(this.commonStrings.START, this, "setGDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>Canvas");
        ProgressCanvasFactory::getInstance().start();
        ABHashtable@ hashtable = this.getStartStateHashtable();
        this.setStartStateHashtable(StdUtil::getInstance().NULL_TABLE);
        PrimaryThreadPool::getInstance().runTask(GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable().jinit_GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')"/><xsl:text>CanvasRunnable(this, hashtable));
    }
    

</xsl:text>
</xsl:for-each>
<xsl:text>    HighScoresCanvas@ createHighScoresCanvas()
    {
        AllBinaryGameLayerManager@ layerManager = this.createGameLayerManager();
        return HighScoresCanvas().jinit_HighScoresCanvas(this, layerManager, layerManager.getGameInfo(), HighScoresPaintable().jinit_HighScoresPaintable(), NoHighScoresFactory::getInstance(), HighScoresCanvasNoInputProcessorFactory().jinit_HighScoresCanvasNoInputProcessorFactory());
    }
    

    int getHighestLevel()
    {
        PreLogUtil::put("******************Demo Level Limited To: 6", this, "getMaxLevel");
        return LicenseLevelUtil::getInstance().getMaxLevel(GDGameLayerManager::MAX_LEVEL, 6);
    }
    

    AllBinaryGameLayerManager@ createGameLayerManager()
    {
        GameInfo@ gameInfo = GameInfo().jinit_GameInfo(GameTypeFactory::getInstance().SINGLE_PLAYER, GameMode::SERVER, PlayerTypesFactory::getInstance().PLAYER_TYPE_ONE, this.getHighestLevel(), </xsl:text><xsl:choose><xsl:when test="//variables[name = 'level']">GDGameGlobals::getInstance().level</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>);
        BasicColorFactory@ basicColorFactory = BasicColorFactory::getInstance();
        BasicColor@ backgroundBasicColor = basicColorFactory.BLACK;
        BasicColor@ foregroundBasicColor = basicColorFactory.WHITE;
        return GDGameLayerManager().jinit_GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo);
    }
    

    void mediaShutdown()
    {
        this.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
        AllBinaryMediaManagerShutdown::shutdown(EarlySoundsFactory::getInstance());
        AllBinaryMediaManagerShutdown::shutdown(GDGameSoundsFactory::getInstance());
        this.logUtil.putF(this.commonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
    }
    

    void setDisplay(Displayable@ newDisplay)
    {
        this.gameGlobalsFactory_GDGameMIDlet.newDisplaybleTime = System::currentTimeMillis();
        SpecialDemoGameMidlet::setDisplay(newDisplay);
    }
    

    void startGameCanvasRunnableInterface()
    {
        this.gameGlobalsFactory_GDGameMIDlet.newCanvas = true;
        SpecialDemoGameMidlet::startGameCanvasRunnableInterface();
    }
    

    void commandAction(Command@ command, Displayable@ displayable2)
    {
        try {
            GDGameCommandFactory@ gdGameCommandFactory = GDGameCommandFactory::getInstance();
            Displayable@ displayable = this.getCurrentDisplayable();
            if ((cast&lt;RunnableCanvas&gt;(displayable) !is null)) {
                RunnableCanvas@ runnableCanvas = cast&lt;RunnableCanvas&gt;(displayable);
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
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings::getInstance().COMMAND_ACTION);
                }
            } else </xsl:text>
</xsl:for-each>
<xsl:text>{
                SpecialDemoGameMidlet::commandAction(command, displayable2);
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast&lt;Exception&gt;(jex0) !is null) {
                Exception@ e = cast&lt;Exception&gt;(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, MidletStrings::getInstance().COMMAND_ACTION, e);
            if (command !is GameCommandsFactory::getInstance().EXIT_COMMAND) {
                this.exitProgress(false);
            }
            }
            else { jthrow(jex0); }
        }
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
