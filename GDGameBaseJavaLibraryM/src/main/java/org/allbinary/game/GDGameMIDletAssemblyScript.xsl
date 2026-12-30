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
// package org.allbinary.game
// import javax.microedition.lcdui.Command
// import javax.microedition.lcdui.Displayable
// import org.allbinary.game.canvas.GDGamePhase1Canvas
// import org.allbinary.game.midlet.GDGamePhase1CanvasRunnable
// import org.allbinary.game.canvas.GDGameTitleCanvas
// import org.allbinary.game.midlet.GDGameTitleCanvasRunnable
// import org.allbinary.canvas.RunnableCanvas
// import org.allbinary.game.canvas.GDGameInputMappingHelpPaintable
// import org.allbinary.game.canvas.GDGameSoftwareInfo
// import org.allbinary.game.commands.GameCommandsFactory
// import org.allbinary.game.layer.GDGameLayerManager
// import org.allbinary.media.audio.GDGameSoundsFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.communication.log.PreLogUtil
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.GameInfo
// import org.allbinary.game.GameMode
// import org.allbinary.game.GameTypeFactory
// import org.allbinary.game.midlet.LicenseCheckRunnableFactory
// import org.allbinary.game.midlet.LicensedDemoSetupFactory
// import org.allbinary.game.PlayerTypesFactory
// import org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory
// import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface
// import org.allbinary.game.identification.GroupFactory
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.midlet.LicenseLevelUtil
// import org.allbinary.game.midlet.LicenseLoadingTypeFactory
// import org.allbinary.game.midlet.SpecialDemoGameMidlet
// import org.allbinary.game.paint.help.HelpPaintable
// import org.allbinary.game.score.BasicHighScoresFactory
// import org.allbinary.game.score.NoHighScoresFactory
// import org.allbinary.game.score.HighScoresPaintable
// import org.allbinary.game.score.displayable.HighScoresCanvas
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.image.opengles.OpenGLESImageExclusionUtil
// import org.allbinary.logic.StdUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.system.security.licensing.ClientInformationFactory
// import org.allbinary.media.audio.AllBinaryMediaManagerShutdown
// import org.allbinary.media.audio.EarlySoundsFactory
// import org.allbinary.midlet.MidletStrings
// import org.allbinary.thread.PrimaryThreadPool
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.util.ABHashtable

@global export class GDGameMIDlet extends SpecialDemoGameMidlet {

    jclassName(): string {
        return "org.allbinary.game.GDGameMIDlet";
    }
    gameTickTimeDelayHelper: GameTickTimeDelayHelper | null = null;
    gameGlobalsFactory: GameGlobalsFactory | null = null;

    jfields_GDGameMIDlet(): void {
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
    this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
    }
    

    jinit_GDGameMIDlet_1(clientInformationFactory: ClientInformationFactory | null): GDGameMIDlet {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialDemoGameMidlet_4(clientInformationFactory, jnp(LicenseLoadingTypeFactory.getIntance()).OTHER, new LicensedDemoSetupFactory().jinit_LicensedDemoSetupFactory_0(), new LicenseCheckRunnableFactory().jinit_LicenseCheckRunnableFactory_0());
        this.jfields_GDGameMIDlet(); if (JThrowable.pending !== null) return this;
        let SIZE: i32 = 26;
        let groupNames: StaticArray&lt;string | null&gt; | null = new StaticArray&lt;string | null&gt;(SIZE);
        let GROUP_: string | null = "Group ";
        let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) return this;
        for (let index: i32 = 0; index &lt; SIZE; index++) {
            stringBuilder!.delete_(0, stringBuilder!.length()); if (JThrowable.pending !== null) return this;
            JArrays.put(groupNames, index, JObject.jtoString(jnp(stringBuilder!.append(GROUP_)).appendint(index))); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        jnp(GroupFactory.getInstance()).init((&lt;i16&gt;(SIZE)), groupNames); if (JThrowable.pending !== null) return this;
        jnp(GroupLayerManagerListener.getInstance()).init(SIZE); if (JThrowable.pending !== null) return this;
        let openGLESImageExclusionUtil: OpenGLESImageExclusionUtil | null = OpenGLESImageExclusionUtil.getInstance(); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    getHelpPaintable(): HelpPaintable | null {
        if (JThrowable.pending !== null) return null;
        return GDGameInputMappingHelpPaintable.getInstance();
    }
    

    createDemoGameCanvasRunnableInterface(): GameCanvasRunnableInterface | null {
        if (JThrowable.pending !== null) return null;
        return this.createGDGamePhase1CanvasRunnableInterface_0();
    }
    

    createGDGamePhase1CanvasRunnableInterface_0(): GameCanvasRunnableInterface | null {
        if (JThrowable.pending !== null) return null;
        return new GDGamePhase1Canvas().jinit_GDGamePhase1Canvas_3(this.abeClientInformation, this, this.createGameLayerManager());
    }
    

    createGDGamePhase1CanvasRunnableInterface_1(allBinaryGameLayerManager: AllBinaryGameLayerManager | null): GameCanvasRunnableInterface | null {
        if (JThrowable.pending !== null) return null;
        return new GDGamePhase1Canvas().jinit_GDGamePhase1Canvas_3(this.abeClientInformation, this, allBinaryGameLayerManager);
    }
    

    setGDGamePhase1CanvasRunnableInterface(): void {
        if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.START, this, "setGDGamePhase1Canvas"); if (JThrowable.pending !== null) return;
        jnp(ProgressCanvasFactory.getInstance()).start(); if (JThrowable.pending !== null) return;
        let hashtable: ABHashtable | null = this.getStartStateHashtable(); if (JThrowable.pending !== null) return;
        this.setStartStateHashtable(jnp(StdUtil.getInstance()).NULL_TABLE); if (JThrowable.pending !== null) return;
        jnp(PrimaryThreadPool.getInstance()).runTask(new GDGamePhase1CanvasRunnable().jinit_GDGamePhase1CanvasRunnable_2(this, hashtable)); if (JThrowable.pending !== null) return;
    }
    

    createGameCanvasRunnable(allBinaryGameLayerManager: AllBinaryGameLayerManager | null): GameCanvasRunnableInterface | null {
        if (JThrowable.pending !== null) return null;
        return this.createGDGameTitleCanvasRunnableInterface_1(allBinaryGameLayerManager);
    }
    

    createGDGameTitleCanvasRunnableInterface_0(): GameCanvasRunnableInterface | null {
        if (JThrowable.pending !== null) return null;
        return new GDGameTitleCanvas().jinit_GDGameTitleCanvas_3(this.abeClientInformation, this, this.createGameLayerManager());
    }
    

    createGDGameTitleCanvasRunnableInterface_1(allBinaryGameLayerManager: AllBinaryGameLayerManager | null): GameCanvasRunnableInterface | null {
        if (JThrowable.pending !== null) return null;
        return new GDGameTitleCanvas().jinit_GDGameTitleCanvas_3(this.abeClientInformation, this, allBinaryGameLayerManager);
    }
    

    setGDGameTitleCanvasRunnableInterface(): void {
        if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.START, this, "setGDGameTitleCanvas"); if (JThrowable.pending !== null) return;
        jnp(ProgressCanvasFactory.getInstance()).start(); if (JThrowable.pending !== null) return;
        let hashtable: ABHashtable | null = this.getStartStateHashtable(); if (JThrowable.pending !== null) return;
        this.setStartStateHashtable(jnp(StdUtil.getInstance()).NULL_TABLE); if (JThrowable.pending !== null) return;
        jnp(PrimaryThreadPool.getInstance()).runTask(new GDGameTitleCanvasRunnable().jinit_GDGameTitleCanvasRunnable_2(this, hashtable)); if (JThrowable.pending !== null) return;
    }
    

    createHighScoresCanvas(): HighScoresCanvas | null {
        if (JThrowable.pending !== null) return null;
        let layerManager: AllBinaryGameLayerManager | null = this.createGameLayerManager(); if (JThrowable.pending !== null) return null;
        return new HighScoresCanvas().jinit_HighScoresCanvas_6(this, layerManager, layerManager!.getGameInfo(), new HighScoresPaintable().jinit_HighScoresPaintable_0(), NoHighScoresFactory.getInstance(), new HighScoresCanvasNoInputProcessorFactory().jinit_HighScoresCanvasNoInputProcessorFactory_0());
    }
    

    getHighestLevel(): i32 {
        if (JThrowable.pending !== null) return 0;
        PreLogUtil.put("******************Demo Level Limited To: 6", this, "getMaxLevel"); if (JThrowable.pending !== null) return 0;
        return jnp(LicenseLevelUtil.getInstance()).getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6);
    }
    

    createGameLayerManager(): AllBinaryGameLayerManager | null {
        if (JThrowable.pending !== null) return null;
        let gameInfo: GameInfo | null = new GameInfo().jinit_GameInfo_5(jnp(GameTypeFactory.getInstance()).SINGLE_PLAYER, GameMode.SERVER, jnp(PlayerTypesFactory.getInstance()).PLAYER_TYPE_ONE, this.getHighestLevel(), 1); if (JThrowable.pending !== null) return null;
        let basicColorFactory: BasicColorFactory | null = BasicColorFactory.getInstance(); if (JThrowable.pending !== null) return null;
        let backgroundBasicColor: BasicColor | null = basicColorFactory!.BLACK;
        let foregroundBasicColor: BasicColor | null = basicColorFactory!.WHITE;
        return new GDGameLayerManager().jinit_GDGameLayerManager_3(backgroundBasicColor, foregroundBasicColor, gameInfo);
    }
    

    mediaShutdown(): void {
        if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface"); if (JThrowable.pending !== null) return;
        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance()); if (JThrowable.pending !== null) return;
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance()); if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.END, this, "mediaShutdown - postStopGameCanvasRunnableInterface"); if (JThrowable.pending !== null) return;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    }
    

    setDisplay(newDisplay: Displayable | null): void {
        if (JThrowable.pending !== null) return;
        { const jo = this.gameGlobalsFactory; const jt = JSystem.currentTimeMillis(); if (JThrowable.pending !== null) return; jo!.newDisplaybleTime = jt; }; if (JThrowable.pending !== null) return;
        super.setDisplay(newDisplay); if (JThrowable.pending !== null) return;
    }
    

    startGameCanvasRunnableInterface(): void {
        if (JThrowable.pending !== null) return;
        this.gameGlobalsFactory!.newCanvas = true;
        super.startGameCanvasRunnableInterface(); if (JThrowable.pending !== null) return;
    }
    

    commandAction(command: Command | null, displayable2: Displayable | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let gdGameCommandFactory: GDGameCommandFactory | null = GDGameCommandFactory.getInstance(); if (JThrowable.pending !== null) break;
            let displayable: Displayable | null = this.getCurrentDisplayable(); if (JThrowable.pending !== null) break;
            if ((displayable instanceof RunnableCanvas)) {
                let runnableCanvas: RunnableCanvas | null = changetype&lt;RunnableCanvas | null&gt;(displayable);
                jnn(runnableCanvas).end2(); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            if (JObject.jequals(command, jnn(gdGameCommandFactory).PHASE1_GD_LAYOUT)) { if (JThrowable.pending !== null) break;
                if (jnn(this.gameStartTimeHelper).isTimeTNT()) { if (JThrowable.pending !== null) break;
                    this.setGDGamePhase1CanvasRunnableInterface(); if (JThrowable.pending !== null) break;
                } else { if (JThrowable.pending !== null) break;
                    { const jarg1 = this; const jarg2 = jnn(MidletStrings.getInstance()).COMMAND_ACTION; if (JThrowable.pending !== null) break; jnn(this.logUtil).putF("Starting Game Too Often", jarg1, jarg2); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break; if (JObject.jequals(command, jnn(gdGameCommandFactory).TITLE_GD_LAYOUT)) { if (JThrowable.pending !== null) break;
                if (jnn(this.gameStartTimeHelper).isTimeTNT()) { if (JThrowable.pending !== null) break;
                    this.setGDGameTitleCanvasRunnableInterface(); if (JThrowable.pending !== null) break;
                } else { if (JThrowable.pending !== null) break;
                    { const jarg1 = this; const jarg2 = jnn(MidletStrings.getInstance()).COMMAND_ACTION; if (JThrowable.pending !== null) break; jnn(this.logUtil).putF("Starting Game Too Often", jarg1, jarg2); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break;
                super.commandAction(command, displayable2); if (JThrowable.pending !== null) break;
            } } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, jnp(MidletStrings.getInstance()).COMMAND_ACTION, e); if (JThrowable.pending !== null) return;
            if (command != jnp(GameCommandsFactory.getInstance()).EXIT_COMMAND) { if (JThrowable.pending !== null) return;
                this.exitProgress(false); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
