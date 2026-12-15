<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />

    <xsl:output method="text" />

    <xsl:template name="canvas-name">
        <xsl:variable name="layoutName">
            <xsl:call-template name="camelcase">
                <xsl:with-param name="text" select="translate(name, '_', ' ')" />
            </xsl:call-template>
        </xsl:variable>
        <xsl:text>GDGame</xsl:text><xsl:value-of select="translate($layoutName, ' ', '')" /><xsl:text>Canvas</xsl:text>
    </xsl:template>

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

using System;
using System.Runtime.CompilerServices;
using Command = javax.microedition.lcdui.Command;
using Displayable = javax.microedition.lcdui.Displayable;
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="canvas"><xsl:call-template name="canvas-name" /></xsl:variable>
            <xsl:text>using </xsl:text><xsl:value-of select="$canvas" /><xsl:text> = org.allbinary.game.canvas.</xsl:text><xsl:value-of select="$canvas" /><xsl:text>;
using </xsl:text><xsl:value-of select="$canvas" /><xsl:text>Runnable = org.allbinary.game.midlet.</xsl:text><xsl:value-of select="$canvas" /><xsl:text>Runnable;
</xsl:text>
        </xsl:for-each>
<xsl:text>using RunnableCanvas = org.allbinary.canvas.RunnableCanvas;
using GDGameInputMappingHelpPaintable = org.allbinary.game.canvas.GDGameInputMappingHelpPaintable;
//using GDGameSoftwareInfo = org.allbinary.game.canvas.GDGameSoftwareInfo;
using GameCommandsFactory = org.allbinary.game.commands.GameCommandsFactory;
using GDGameLayerManager = org.allbinary.game.layer.GDGameLayerManager;
using GDGameSoundsFactory = org.allbinary.media.audio.GDGameSoundsFactory;
//using CommonStrings = org.allbinary.@string.CommonStrings;
//using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using PreLogUtil = org.allbinary.logic.communication.log.PreLogUtil;
using GameGlobalsFactory = org.allbinary.canvas.GameGlobalsFactory;
using GameInfo = org.allbinary.game.GameInfo;
using GameMode = org.allbinary.game.GameMode;
using GameTypeFactory = org.allbinary.game.GameTypeFactory;
using LicenseCheckRunnableFactory = org.allbinary.game.midlet.LicenseCheckRunnableFactory;
using LicensedDemoSetupFactory = org.allbinary.game.midlet.LicensedDemoSetupFactory;
using PlayerTypesFactory = org.allbinary.game.PlayerTypesFactory;
using HighScoresCanvasNoInputProcessorFactory = org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory;
using GameCanvasRunnableInterface = org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface;
using GroupFactory = org.allbinary.game.identification.GroupFactory;
using AllBinaryGameLayerManager = org.allbinary.game.layer.AllBinaryGameLayerManager;
using GroupLayerManagerListener = org.allbinary.game.layer.identification.GroupLayerManagerListener;
using LicenseLevelUtil = org.allbinary.game.midlet.LicenseLevelUtil;
using LicenseLoadingTypeFactory = org.allbinary.game.midlet.LicenseLoadingTypeFactory;
using SpecialDemoGameMidlet = org.allbinary.game.midlet.SpecialDemoGameMidlet;
using HelpPaintable = org.allbinary.game.paint.help.HelpPaintable;
//using BasicHighScoresFactory = org.allbinary.game.score.BasicHighScoresFactory;
using NoHighScoresFactory = org.allbinary.game.score.NoHighScoresFactory;
using HighScoresPaintable = org.allbinary.game.score.HighScoresPaintable;
using HighScoresCanvas = org.allbinary.game.score.displayable.HighScoresCanvas;
using ProgressCanvasFactory = org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
using BasicColor = org.allbinary.graphics.color.BasicColor;
using BasicColorFactory = org.allbinary.graphics.color.BasicColorFactory;
using OpenGLESImageExclusionUtil = org.allbinary.image.opengles.OpenGLESImageExclusionUtil;
using StdUtil = org.allbinary.logic.StdUtil;
using StringMaker = org.allbinary.logic.@string.StringMaker;
using ClientInformationFactory = org.allbinary.logic.system.security.licensing.ClientInformationFactory;
using AllBinaryMediaManagerShutdown = org.allbinary.media.audio.AllBinaryMediaManagerShutdown;
using EarlySoundsFactory = org.allbinary.media.audio.EarlySoundsFactory;
using MidletStrings = org.allbinary.midlet.MidletStrings;
using PrimaryThreadPool = org.allbinary.thread.PrimaryThreadPool;
using GameTickTimeDelayHelper = org.allbinary.time.GameTickTimeDelayHelper;
using GameTickTimeDelayHelperFactory = org.allbinary.time.GameTickTimeDelayHelperFactory;
using org.allbinary.util;

namespace org.allbinary.game;

public class GDGameMIDlet : SpecialDemoGameMidlet
{
    private readonly GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    private readonly GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();
    public GDGameMIDlet(ClientInformationFactory clientInformationFactory) : base(clientInformationFactory, LicenseLoadingTypeFactory.getIntance().OTHER, new LicensedDemoSetupFactory(), new LicenseCheckRunnableFactory())
    {
        // Constructor invocation emitted in the initializer.
        int SIZE = </xsl:text><xsl:value-of select="count(//objectsGroups) + count(//objects) + 1" /><xsl:text>;
        string[] groupNames = new string[SIZE];
        string GROUP_ = "Group ";
        StringMaker stringBuilder = new StringMaker();
        for (int index = 0; index &lt; SIZE; index++) {
            stringBuilder.delete(0, stringBuilder.length());
            groupNames[index] = stringBuilder.append(GROUP_).appendint(index).ToString();
        }
        GroupFactory.getInstance().init(unchecked(((short) SIZE)), groupNames);
        GroupLayerManagerListener.getInstance().init(SIZE);
        OpenGLESImageExclusionUtil openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
</xsl:text>
        <xsl:for-each select="properties/custom[custom_scale]">
            <xsl:text>        openGLESImageExclusionUtil.list.add("</xsl:text><xsl:value-of select="name" /><xsl:text>");
</xsl:text>
        </xsl:for-each>
<xsl:text>    }

    // throws Exception
    public override HelpPaintable getHelpPaintable()
    {
        return GDGameInputMappingHelpPaintable.getInstance();
    }

</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="canvas"><xsl:call-template name="canvas-name" /></xsl:variable>
            <xsl:if test="position() = 1">
<xsl:text>
    public override GameCanvasRunnableInterface createDemoGameCanvasRunnableInterface()
    {
        return this.create</xsl:text><xsl:value-of select="$canvas" /><xsl:text>RunnableInterface();
    }
</xsl:text>
            </xsl:if>
            <xsl:if test="position() = 2 or last() = 1">
<xsl:text>
    public override GameCanvasRunnableInterface createGameCanvasRunnable(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        return this.create</xsl:text><xsl:value-of select="$canvas" /><xsl:text>RunnableInterface(allBinaryGameLayerManager);
    }
</xsl:text>
            </xsl:if>
<xsl:text>
    public virtual GameCanvasRunnableInterface create</xsl:text><xsl:value-of select="$canvas" /><xsl:text>RunnableInterface()
    {
        return new </xsl:text><xsl:value-of select="$canvas" /><xsl:text>(this.abeClientInformation, this, this.createGameLayerManager());
    }

    public virtual GameCanvasRunnableInterface create</xsl:text><xsl:value-of select="$canvas" /><xsl:text>RunnableInterface(AllBinaryGameLayerManager allBinaryGameLayerManager)
    {
        return new </xsl:text><xsl:value-of select="$canvas" /><xsl:text>(this.abeClientInformation, this, allBinaryGameLayerManager);
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public virtual void set</xsl:text><xsl:value-of select="$canvas" /><xsl:text>RunnableInterface()
    {
        this.logUtil.putF(this.commonStrings.START, this, "set</xsl:text><xsl:value-of select="$canvas" /><xsl:text>");
        ProgressCanvasFactory.getInstance().start();
        ABHashtable&lt;object, object&gt; hashtable = this.getStartStateHashtable();
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE);
        PrimaryThreadPool.getInstance().runTask(new </xsl:text><xsl:value-of select="$canvas" /><xsl:text>Runnable(this, hashtable));
    }
</xsl:text>
        </xsl:for-each>
<xsl:text>    // throws Exception
    public override HighScoresCanvas createHighScoresCanvas()
    {
        AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
        return new HighScoresCanvas(this, layerManager, layerManager.getGameInfo(), new HighScoresPaintable(), NoHighScoresFactory.getInstance(), new HighScoresCanvasNoInputProcessorFactory());
    }

    public override int getHighestLevel()
    {
        PreLogUtil.put("******************Demo Level Limited To: 6", this, "getMaxLevel");
        return LicenseLevelUtil.getInstance().getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6);
    }

    public override AllBinaryGameLayerManager createGameLayerManager()
    {
        GameInfo gameInfo = new GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, this.getHighestLevel(), </xsl:text><xsl:choose><xsl:when test="//variables[name = 'level']"><xsl:text>global::org.allbinary.game.canvas.GDGameGlobals.getInstance().level</xsl:text></xsl:when><xsl:otherwise><xsl:text>1</xsl:text></xsl:otherwise></xsl:choose><xsl:text>);
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        BasicColor backgroundBasicColor = basicColorFactory.BLACK;
        BasicColor foregroundBasicColor = basicColorFactory.WHITE;
        return new GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo);
    }

    // throws Exception
    public override void mediaShutdown()
    {
        this.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance());
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance());
        this.logUtil.putF(this.commonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
    }

    public override void setDisplay(Displayable newDisplay)
    {
        this.gameGlobalsFactory.newDisplaybleTime = DateTimeOffset.Now.ToUnixTimeMilliseconds();
        base.setDisplay(newDisplay);
    }

    // throws Exception
    public override void startGameCanvasRunnableInterface()
    {
        this.gameGlobalsFactory.newCanvas = true;
        base.startGameCanvasRunnableInterface();
    }

    [MethodImpl(MethodImplOptions.Synchronized)]
    public override void commandAction(Command command, Displayable displayable2)
    {
        try {
            GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();
            Displayable displayable = this.getCurrentDisplayable();
            if (displayable is RunnableCanvas) {
                RunnableCanvas runnableCanvas = ((RunnableCanvas) displayable);
                runnableCanvas.end2();
            }
</xsl:text>
        <xsl:for-each select="layouts">
            <xsl:variable name="canvas"><xsl:call-template name="canvas-name" /></xsl:variable>
            <xsl:text>            </xsl:text>
            <xsl:if test="position() != 1"><xsl:text>else </xsl:text></xsl:if>
            <xsl:text>if (command.Equals(gdGameCommandFactory.</xsl:text>
            <xsl:call-template name="upper-case">
                <xsl:with-param name="text" select="translate(name, ' ', '_')" />
            </xsl:call-template>
            <xsl:text>_GD_LAYOUT)) {
                if (this.gameStartTimeHelper.isTimeTNT()) {
                    this.set</xsl:text><xsl:value-of select="$canvas" /><xsl:text>RunnableInterface();
                } else {
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings.getInstance().COMMAND_ACTION);
                }
            }
</xsl:text>
        </xsl:for-each>
        <xsl:choose>
            <xsl:when test="layouts">
                <xsl:text>            else {
                base.commandAction(command, displayable2);
            }
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>            base.commandAction(command, displayable2);
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
<xsl:text>        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e);
            if (command != GameCommandsFactory.getInstance().EXIT_COMMAND) {
                this.exitProgress(false);
            }
        }
    }

}

</xsl:text></xsl:template></xsl:stylesheet>
