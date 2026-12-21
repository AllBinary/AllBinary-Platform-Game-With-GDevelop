<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="true()"><xsl:text>/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary * * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. * * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. * * Created By: Travis Berthelot * */
/* Generated Code Do Not Modify */
package org.allbinary.game;

import javax.microedition.lcdui.Command;
import javax.microedition.lcdui.Displayable;
import org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>Canvas;
import org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>CanvasRunnable;
import org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Canvas;
import org.allbinary.game.midlet.GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CanvasRunnable;
import org.allbinary.canvas.RunnableCanvas;
import org.allbinary.game.canvas.GDGameInputMappingHelpPaintable;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.layer.GDGameLayerManager;
import org.allbinary.media.audio.GDGameSoundsFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.GameMode;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.game.midlet.LicenseCheckRunnableFactory;
import org.allbinary.game.midlet.LicensedDemoSetupFactory;
import org.allbinary.game.PlayerTypesFactory;
import org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory;
import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.midlet.LicenseLevelUtil;
import org.allbinary.game.midlet.LicenseLoadingTypeFactory;
import org.allbinary.game.midlet.SpecialDemoGameMidlet;
import org.allbinary.game.paint.help.HelpPaintable;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.NoHighScoresFactory;
import org.allbinary.game.score.HighScoresPaintable;
import org.allbinary.game.score.displayable.HighScoresCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.image.opengles.OpenGLESImageExclusionUtil;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.ClientInformationFactory;
import org.allbinary.media.audio.AllBinaryMediaManagerShutdown;
import org.allbinary.media.audio.EarlySoundsFactory;
import org.allbinary.midlet.MidletStrings;
import org.allbinary.thread.PrimaryThreadPool;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.ABHashtable;

/**  * @author user  */
@groovy.transform.CompileStatic
public class GDGameMIDlet extends SpecialDemoGameMidlet {
    //DemoGameMidlet
    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    public GDGameMIDlet(final ClientInformationFactory clientInformationFactory) {
        super(clientInformationFactory, LicenseLoadingTypeFactory.getIntance().@OTHER, new LicensedDemoSetupFactory(), new LicenseCheckRunnableFactory());
        //objectsGroups count=1 + //object count=24 + 1
        final int SIZE = 26;
        final String[] groupNames = new String[SIZE];
        final String GROUP_ = 'Group ';
        final StringMaker stringBuilder = new StringMaker();
        for (int index = 0; index &lt; SIZE; index++) {
            stringBuilder.delete(0, stringBuilder.length());
            groupNames[index] = stringBuilder.append(GROUP_).appendint(index).toString();
        }
        GroupFactory.getInstance().init(((short) SIZE), groupNames);
        GroupLayerManagerListener.getInstance().init(SIZE);
        final OpenGLESImageExclusionUtil openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
    }

    @Override
    protected HelpPaintable getHelpPaintable() throws Exception {
        //return GDGameHelpPaintable.getInstance();
        return GDGameInputMappingHelpPaintable.getInstance();
    }

    @Override
    public GameCanvasRunnableInterface createDemoGameCanvasRunnableInterface() throws Exception {
        return this.createGDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>CanvasRunnableInterface();
    }

    public GameCanvasRunnableInterface createGDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>CanvasRunnableInterface() throws Exception {
        return new GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>Canvas(this.@abeClientInformation, this, this.createGameLayerManager());
    }

    public GameCanvasRunnableInterface createGDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>CanvasRunnableInterface(final AllBinaryGameLayerManager allBinaryGameLayerManager) throws Exception {
        return new GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>Canvas(this.@abeClientInformation, this, allBinaryGameLayerManager);
    }

    public synchronized void setGDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>CanvasRunnableInterface() throws Exception {
        this.@logUtil.putF(this.@commonStrings.START, this, 'setGDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>Canvas');
        ////TWB - Loading Feature Change - Can remove remark after testing
        ProgressCanvasFactory.getInstance().start();
        final ABHashtable&lt;Object, Object&gt; hashtable = this.getStartStateHashtable();
        this.setStartStateHashtable(StdUtil.getInstance().@NULL_TABLE);
        PrimaryThreadPool.getInstance().runTask(new GDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>CanvasRunnable(this, hashtable));
    }

    @Override
    public GameCanvasRunnableInterface createGameCanvasRunnable(final AllBinaryGameLayerManager allBinaryGameLayerManager) throws Exception {
        return this.createGDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CanvasRunnableInterface(allBinaryGameLayerManager);
    }

    public GameCanvasRunnableInterface createGDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CanvasRunnableInterface() throws Exception {
        return new GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Canvas(this.@abeClientInformation, this, this.createGameLayerManager());
    }

    public GameCanvasRunnableInterface createGDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CanvasRunnableInterface(final AllBinaryGameLayerManager allBinaryGameLayerManager) throws Exception {
        return new GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Canvas(this.@abeClientInformation, this, allBinaryGameLayerManager);
    }

    public synchronized void setGDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CanvasRunnableInterface() throws Exception {
        this.@logUtil.putF(this.@commonStrings.START, this, 'setGDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Canvas');
        ////TWB - Loading Feature Change - Can remove remark after testing
        ProgressCanvasFactory.getInstance().start();
        final ABHashtable&lt;Object, Object&gt; hashtable = this.getStartStateHashtable();
        this.setStartStateHashtable(StdUtil.getInstance().@NULL_TABLE);
        PrimaryThreadPool.getInstance().runTask(new GDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CanvasRunnable(this, hashtable));
    }

    @Override
    protected HighScoresCanvas createHighScoresCanvas() throws Exception {
        final AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
        return new HighScoresCanvas(this, layerManager, layerManager.getGameInfo(), new HighScoresPaintable(), NoHighScoresFactory.getInstance(), new HighScoresCanvasNoInputProcessorFactory());
    }

    @Override
    public int getHighestLevel() {
        PreLogUtil.put('******************Demo Level Limited To: 6', this, 'getMaxLevel');
        return LicenseLevelUtil.getInstance().getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6);
    }

    @Override
    protected AllBinaryGameLayerManager createGameLayerManager() {
        final GameInfo gameInfo = new GameInfo(GameTypeFactory.getInstance().@SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().@PLAYER_TYPE_ONE, this.getHighestLevel(), 1);
        final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        final BasicColor backgroundBasicColor = basicColorFactory.@BLACK;
        final BasicColor foregroundBasicColor = basicColorFactory.@WHITE;
        return new GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo);
    }

    /*    protected void mediaInit() throws Exception    {    }    */
    @Override
    protected void mediaShutdown() throws Exception {
        //Prethis.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
        this.@logUtil.putF(this.@commonStrings.START, this, 'mediaShutdown - postStopGameCanvasRunnableInterface');
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance());
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance());
        this.@logUtil.putF(this.@commonStrings.END, this, 'mediaShutdown - postStopGameCanvasRunnableInterface');
    }

    //    }
    @Override
    protected void setDisplay(final Displayable newDisplay) {
        this.gameGlobalsFactory.@newDisplaybleTime = System.currentTimeMillis();
        //this.logUtil.putF("newDisplaybleTime: " + gameGlobalsFactory.newDisplaybleTime, this, "setDisplay");
        super.setDisplay(newDisplay);
    }

    //private final String NEW_CANVAS = this.commonStrings.START + "newCanvas";
    @Override
    public void startGameCanvasRunnableInterface() throws Exception {
        //this.logUtil.putF(NEW_CANVAS, this, "startGameCanvasRunnableInterface");
        this.gameGlobalsFactory.@newCanvas = true;
        super.startGameCanvasRunnableInterface();
    }

    @Override
    public synchronized void commandAction(final Command command, final Displayable displayable2) {
        try {
            //PreLogUtil.put(command.getLabel(), this, "commandAction");
            final GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();
            final Displayable displayable = this.getCurrentDisplayable();
            if (displayable instanceof RunnableCanvas) {
                final RunnableCanvas runnableCanvas = ((RunnableCanvas) displayable);
                runnableCanvas.end2();
            }
            if (command.equals(gdGameCommandFactory.@PHASE1_GD_LAYOUT)) {
                if (this.@gameStartTimeHelper.isTimeTNT()) {
                    this.setGDGame</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>CanvasRunnableInterface();
                } else {
                    this.@logUtil.putF('Starting Game Too Often', this, MidletStrings.getInstance().@COMMAND_ACTION);
                }
            } else if (command.equals(gdGameCommandFactory.@TITLE_GD_LAYOUT)) {
                if (this.@gameStartTimeHelper.isTimeTNT()) {
                    this.setGDGame</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>CanvasRunnableInterface();
                } else {
                    this.@logUtil.putF('Starting Game Too Often', this, MidletStrings.getInstance().@COMMAND_ACTION);
                }
            } else {
                super.commandAction(command, displayable2);
            }
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, MidletStrings.getInstance().@COMMAND_ACTION, e);
            if (command !== GameCommandsFactory.getInstance().@EXIT_COMMAND) {
                this.exitProgress(false);
            }
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
