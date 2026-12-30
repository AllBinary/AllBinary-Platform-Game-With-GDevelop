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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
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
package org.allbinary.game;

import javax.microedition.lcdui.Command;
import javax.microedition.lcdui.Displayable;
import org.allbinary.game.canvas.GDGamePhase1Canvas;
import org.allbinary.game.midlet.GDGamePhase1CanvasRunnable;
import org.allbinary.game.canvas.GDGameTitleCanvas;
import org.allbinary.game.midlet.GDGameTitleCanvasRunnable;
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

class GDGameMIDlet extends SpecialDemoGameMidlet {
    private final gameTickTimeDelayHelper : GameTickTimeDelayHelper;
    private final gameGlobalsFactory : GameGlobalsFactory;
    public function new(clientInformationFactory : ClientInformationFactory) {
        super(clientInformationFactory, LicenseLoadingTypeFactory.getIntance().OTHER, new LicensedDemoSetupFactory(), new LicenseCheckRunnableFactory());
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        final SIZE : Int = 26;
        final groupNames : haxe.ds.Vector&lt;String&gt; = haxe.ds.Vector.fromArrayCopy([for (index in 0...SIZE) null]);
        final GROUP_ : String = "Group ";
        final stringBuilder : StringMaker = new StringMaker();
        for (index in 0...SIZE) {
            stringBuilder.delete(0, stringBuilder.length());
            groupNames[index] = Std.string(stringBuilder.append(GROUP_).appendint(index));
        }
        GroupFactory.getInstance().init((((SIZE) &lt;&lt; 16) &gt;&gt; 16), groupNames);
        GroupLayerManagerListener.getInstance().init(SIZE);
        final openGLESImageExclusionUtil : OpenGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
    }

    // throws Exception
    public override function getHelpPaintable() : HelpPaintable {
        return GDGameInputMappingHelpPaintable.getInstance();
    }

    // throws Exception
    public override function createDemoGameCanvasRunnableInterface() : GameCanvasRunnableInterface {
        return this.createGDGamePhase1CanvasRunnableInterface();
    }

    public function createGDGamePhase1CanvasRunnableInterface(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.createGDGamePhase1CanvasRunnableInterface_();
        }
        if (args.length == 1) {
            return this.createGDGamePhase1CanvasRunnableInterface_AllBinaryGameLayerManager(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: createGDGamePhase1CanvasRunnableInterface");
    }

    // throws Exception
    public function createGDGamePhase1CanvasRunnableInterface_() : GameCanvasRunnableInterface {
        return new GDGamePhase1Canvas(this.abeClientInformation, this, this.createGameLayerManager());
    }

    // throws Exception
    public function createGDGamePhase1CanvasRunnableInterface_AllBinaryGameLayerManager(allBinaryGameLayerManager : AllBinaryGameLayerManager) : GameCanvasRunnableInterface {
        return new GDGamePhase1Canvas(this.abeClientInformation, this, allBinaryGameLayerManager);
    }

    // throws Exception
    // synchronized
    public function setGDGamePhase1CanvasRunnableInterface() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "setGDGamePhase1Canvas");
        ProgressCanvasFactory.getInstance().start();
        final hashtable : ABHashtable&lt;Any, Any&gt; = this.getStartStateHashtable();
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE);
        PrimaryThreadPool.getInstance().runTask(new GDGamePhase1CanvasRunnable(this, hashtable));
    }

    // throws Exception
    public override function createGameCanvasRunnable(allBinaryGameLayerManager : AllBinaryGameLayerManager) : GameCanvasRunnableInterface {
        return this.createGDGameTitleCanvasRunnableInterface_AllBinaryGameLayerManager(allBinaryGameLayerManager);
    }

    public function createGDGameTitleCanvasRunnableInterface(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.createGDGameTitleCanvasRunnableInterface_();
        }
        if (args.length == 1) {
            return this.createGDGameTitleCanvasRunnableInterface_AllBinaryGameLayerManager(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: createGDGameTitleCanvasRunnableInterface");
    }

    // throws Exception
    public function createGDGameTitleCanvasRunnableInterface_() : GameCanvasRunnableInterface {
        return new GDGameTitleCanvas(this.abeClientInformation, this, this.createGameLayerManager());
    }

    // throws Exception
    public function createGDGameTitleCanvasRunnableInterface_AllBinaryGameLayerManager(allBinaryGameLayerManager : AllBinaryGameLayerManager) : GameCanvasRunnableInterface {
        return new GDGameTitleCanvas(this.abeClientInformation, this, allBinaryGameLayerManager);
    }

    // throws Exception
    // synchronized
    public function setGDGameTitleCanvasRunnableInterface() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "setGDGameTitleCanvas");
        ProgressCanvasFactory.getInstance().start();
        final hashtable : ABHashtable&lt;Any, Any&gt; = this.getStartStateHashtable();
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE);
        PrimaryThreadPool.getInstance().runTask(new GDGameTitleCanvasRunnable(this, hashtable));
    }

    // throws Exception
    public override function createHighScoresCanvas() : HighScoresCanvas {
        final layerManager : AllBinaryGameLayerManager = this.createGameLayerManager();
        return new HighScoresCanvas(this, layerManager, layerManager.getGameInfo(), new HighScoresPaintable(), NoHighScoresFactory.getInstance(), new HighScoresCanvasNoInputProcessorFactory());
    }

    public override function getHighestLevel() : Int {
        PreLogUtil.put("******************Demo Level Limited To: 6", this, "getMaxLevel");
        return LicenseLevelUtil.getInstance().getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6);
    }

    public override function createGameLayerManager() : AllBinaryGameLayerManager {
        final gameInfo : GameInfo = new GameInfo(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, this.getHighestLevel(), 1);
        final basicColorFactory : BasicColorFactory = BasicColorFactory.getInstance();
        final backgroundBasicColor : BasicColor = basicColorFactory.BLACK;
        final foregroundBasicColor : BasicColor = basicColorFactory.WHITE;
        return new GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo);
    }

    // throws Exception
    public override function mediaShutdown() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance());
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance());
        this.logUtil.putF(this.commonStrings.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface");
    }

    public override function setDisplay(newDisplay : Displayable) : Void {
        this.gameGlobalsFactory.newDisplaybleTime = haxe.Int64.fromFloat(Date.now().getTime());
        super.setDisplay(newDisplay);
    }

    // throws Exception
    public override function startGameCanvasRunnableInterface() : Void {
        this.gameGlobalsFactory.newCanvas = true;
        super.startGameCanvasRunnableInterface();
    }

    // synchronized
    public override function commandAction(command : Command, displayable2 : Displayable) : Void {
        try {
            final gdGameCommandFactory : GDGameCommandFactory = GDGameCommandFactory.getInstance();
            final displayable : Displayable = this.getCurrentDisplayable();
            if (Std.isOfType(displayable, RunnableCanvas)) {
                final runnableCanvas : RunnableCanvas = (cast displayable : RunnableCanvas);
                runnableCanvas.end2();
            }
            if (jre.lang.JavaObject.equals(command, gdGameCommandFactory.PHASE1_GD_LAYOUT)) {
                if (this.gameStartTimeHelper.isTimeTNT()) {
                    this.setGDGamePhase1CanvasRunnableInterface();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                } else {
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings.getInstance().COMMAND_ACTION);
                }
            } else if (jre.lang.JavaObject.equals(command, gdGameCommandFactory.TITLE_GD_LAYOUT)) {
                if (this.gameStartTimeHelper.isTimeTNT()) {
                    this.setGDGameTitleCanvasRunnableInterface();
                } else {
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings.getInstance().COMMAND_ACTION);
                }
            } else {
                super.commandAction(command, displayable2);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e);
            if (command != GameCommandsFactory.getInstance().EXIT_COMMAND) {
                this.exitProgress(false);
            }
        }
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
