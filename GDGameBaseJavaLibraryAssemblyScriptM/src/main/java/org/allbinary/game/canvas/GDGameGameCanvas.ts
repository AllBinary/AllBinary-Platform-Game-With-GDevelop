/*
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
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.CommandListener
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.NullCommandListener
// import org.allbinary.game.init.GDGameStaticInitializerFactory
// import org.allbinary.game.state.GameStateFactory
// import org.allbinary.input.accelerometer.AccelerometerSensorFactory
// import org.allbinary.input.gyro.AllBinaryOrientationSensor
// import org.allbinary.input.gyro.GyroSensorFactory
// import org.allbinary.media.audio.GDGameSoundsFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.ai.OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer
// import org.allbinary.game.GameInfo
// import org.allbinary.game.GameTypeFactory
// import org.allbinary.game.IntermissionFactory
// import org.allbinary.game.collision.OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer
// import org.allbinary.game.combat.canvas.CombatGameCanvas
// import org.allbinary.game.configuration.GameSpeed
// import org.allbinary.game.configuration.event.ChangedGameFeatureListener
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.game.configuration.feature.GameFeature
// import org.allbinary.game.configuration.feature.GameFeatureFactory
// import org.allbinary.game.configuration.feature.TouchFeatureFactory
// import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// import org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable
// import org.allbinary.game.displayable.canvas.StartIntermissionPaintable
// import org.allbinary.game.input.OptimizedGameInputLayerProcessorForCollidableLayer
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.PlayerGameInputGameLayer
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.score.BasicHighScoresFactory
// import org.allbinary.game.state.GameState
// import org.allbinary.game.tick.OptimizedTickableLayerProcessor
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.command.MyCommandsFactory
// import org.allbinary.input.motion.button.BaseTouchInput
// import org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder
// import org.allbinary.input.motion.button.GDGameTouchButtonsBuilder
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.allbinary.media.AllBinaryVibration
// import org.allbinary.media.audio.AllBinaryMediaManager
// import org.allbinary.media.audio.PlayerQueue
// import org.allbinary.media.audio.PrimaryPlayerQueueFactory
// import org.allbinary.media.audio.SecondaryPlayerQueueFactory
// import org.allbinary.time.TimeDelayHelper

@global export class GDGameGameCanvas extends AllBinaryGameCanvas {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGameGameCanvas";
    }
    WAIT: i32 = 0;
    portion: i32 = 0;
    abeClientInformation: AbeClientInformationInterface | null = null;
    gamePerformanceInitUpdatePaintable: GamePerformanceInitUpdatePaintable | null = null;
    gyroOrientationSensor: AllBinaryOrientationSensor | null = null;
    accelerometerOrientationSensor: AllBinaryOrientationSensor | null = null;
    playerTimeDelayHelper: TimeDelayHelper | null = null;
    primaryPlayerQueue: PlayerQueue | null = null;
    secondaryPlayerQueue: PlayerQueue | null = null;
    features: Features | null = null;
    soundGameFeature: GameFeature | null = null;

    jfields_GDGameGameCanvas(): void {
    this.WAIT = jnp(GameSpeed.getInstance()).getDelay();
    this.portion = 4;
    
    this.gamePerformanceInitUpdatePaintable = new GamePerformanceInitUpdatePaintable().jinit_GamePerformanceInitUpdatePaintable_0();
    this.gyroOrientationSensor = GyroSensorFactory.getInstance();
    this.accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
    this.playerTimeDelayHelper = new TimeDelayHelper().jinit_TimeDelayHelper_1(2000);
    this.primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance();
    this.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
    this.features = Features.getInstance();
    this.soundGameFeature = jnp(GameFeatureFactory.getInstance()).SOUND;
    }
    

    jinit_GDGameGameCanvas_3(abeClientInformation: AbeClientInformationInterface | null, commandListener: CommandListener | null, allBinaryGameLayerManager: AllBinaryGameLayerManager | null): GDGameGameCanvas {
        if (JThrowable.pending !== null) return this;
        super.jinit_AllBinaryGameCanvas_5(commandListener, allBinaryGameLayerManager, new BasicHighScoresFactory().jinit_BasicHighScoresFactory_2(abeClientInformation, GDGameSoftwareInfo.getInstance()), new GDGameStaticInitializerFactory().jinit_GDGameStaticInitializerFactory_0(), false);
        this.jfields_GDGameGameCanvas(); if (JThrowable.pending !== null) return this;
        this.abeClientInformation = abeClientInformation;
        return this;
    }
    

    initSpecialPaint(): void {
        if (JThrowable.pending !== null) return;
        super.initSpecialPaint(); if (JThrowable.pending !== null) return;
        /* Java local class GDStartIntermissionPaintable: hoisted after its class */
        this.setStartIntermissionPaintable(new GDStartIntermissionPaintable().jwithOuter_GDStartIntermissionPaintable(this).jinit_GDStartIntermissionPaintable_1(this)); if (JThrowable.pending !== null) return;
    }
    

    mediaInit(): void {
        if (JThrowable.pending !== null) return;
        this.logUtil!.putF(this.commonStrings!.START, this, "mediaInit"); if (JThrowable.pending !== null) return;
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance()); if (JThrowable.pending !== null) return;
    }
    

    updateTouch(): void {
        if (JThrowable.pending !== null) return;
        let gameInfo: GameInfo | null = this.gameLayerManager!.getGameInfo(); if (JThrowable.pending !== null) return;
        if (gameInfo!.getGameType() != jnp(GameTypeFactory.getInstance()).BOT) { if (JThrowable.pending !== null) return;
            let nextTouchInputFactory: BaseTouchInput | null = GDGameTouchButtonsBuilder.getInstance1(this.getSensorGameUpdateProcessor()); if (JThrowable.pending !== null) return;
            if (jnp(Features.getInstance()).isFeature(jnp(TouchFeatureFactory.getInstance()).AUTO_HIDE_SHOW_SCREEN_BUTTONS)) { if (JThrowable.pending !== null) return;
                if (gameInfo!.getCurrentLevel() - this.getStartLevel() >= 1) { if (JThrowable.pending !== null) return;
                    { const jt = GDGameNeededTouchButtonsBuilder.getInstance1(this.getSensorGameUpdateProcessor()); if (JThrowable.pending !== null) return; nextTouchInputFactory = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.updateCurrentTouchInputFactory(nextTouchInputFactory); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    initConfigurable(abeClientInformation: AbeClientInformationInterface | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let progressCanvas: ProgressCanvas | null = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) break;
            if (jnn(ChangedGameFeatureListener.getInstance()).isChanged()) { if (JThrowable.pending !== null) break;
                super.initConfigurable(abeClientInformation); if (JThrowable.pending !== null) break;
                jnn(progressCanvas).addNormalPortion(this.portion, "Group Manager"); if (JThrowable.pending !== null) break;
                jnn(GroupLayerManagerListener.getInstance()).init(3); if (JThrowable.pending !== null) break;
                AllBinaryVibration.init(); if (JThrowable.pending !== null) break;
                jnn(ChangedGameFeatureListener.getInstance()).setChanged(false); if (JThrowable.pending !== null) break;
                if (!this.isRunning()) { if (JThrowable.pending !== null) break;
                    return;
                } if (JThrowable.pending !== null) break;
            } else { if (JThrowable.pending !== null) break;
                jnn(progressCanvas).addNormalPortion(4, "Skipping Configurable"); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "initConfigurable", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    threadInit(): void {
        if (JThrowable.pending !== null) return;
        do {
            let portion: i32 = 60;
            super.initApp(this.abeClientInformation); if (JThrowable.pending !== null) break;
            if (!this.isRunning()) { if (JThrowable.pending !== null) break;
                return;
            } if (JThrowable.pending !== null) break;
            if (!this.isInitialized()) { if (JThrowable.pending !== null) break;
                if (!this.isRunning()) { if (JThrowable.pending !== null) break;
                    return;
                } if (JThrowable.pending !== null) break;
                let progressCanvas: ProgressCanvas | null = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) break;
                jnn(progressCanvas).addNormalPortion(this.portion, "Main Processors"); if (JThrowable.pending !== null) break;
                this.setWait(this.WAIT); if (JThrowable.pending !== null) break;
                this.loadState(); if (JThrowable.pending !== null) break;
                let list: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) break;
                let features: Features | null = Features.getInstance(); if (JThrowable.pending !== null) break;
                let gameFeatureFactory: GameFeatureFactory | null = GameFeatureFactory.getInstance(); if (JThrowable.pending !== null) break;
                if (jnn(features).isFeature(jnn(gameFeatureFactory).ARTIFICIAL_INTELLEGENCE_PROCESSOR)) { if (JThrowable.pending !== null) break;
                    { const jarg1 = new OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer().jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0(); if (JThrowable.pending !== null) break; jnn(list).add(jarg1); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (jnn(features).isFeature(jnn(gameFeatureFactory).GAME_INPUT_LAYER_PROCESSOR)) { if (JThrowable.pending !== null) break;
                    { const jarg1 = new OptimizedGameInputLayerProcessorForCollidableLayer().jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0(); if (JThrowable.pending !== null) break; jnn(list).add(jarg1); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (jnn(features).isFeature(jnn(gameFeatureFactory).COLLIDABLE_INTERFACE_LAYER_PROCESSOR)) { if (JThrowable.pending !== null) break;
                    { const jarg1 = new OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer().jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_0(); if (JThrowable.pending !== null) break; jnn(list).add(jarg1); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                if (jnn(features).isFeature(jnn(gameFeatureFactory).TICKABLE_LAYER_PROCESSOR)) { if (JThrowable.pending !== null) break;
                    { const jarg1 = new OptimizedTickableLayerProcessor().jinit_OptimizedTickableLayerProcessor_0(); if (JThrowable.pending !== null) break; jnn(list).add(jarg1); } if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                jnn(this.gameLayerManager).setLayerProcessorList(list); if (JThrowable.pending !== null) break;
                jnn(progressCanvas).addNormalPortion(this.portion, "Initializing Game"); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            this.buildGameInit(false); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null && JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype<JException | null>(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, "_init", e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    buildGameInit(isProgress: bool): void {
        if (JThrowable.pending !== null) return;
        this.loadResources(jnp(this.gameLayerManager!.getGameInfo()).getCurrentLevel()); if (JThrowable.pending !== null) return;
        let progressCanvas: ProgressCanvas | null = ProgressCanvasFactory.getInstance(); if (JThrowable.pending !== null) return;
        let portion: i32 = 30;
        if (isProgress && this.isMainCanvas()) { if (JThrowable.pending !== null) return;
            progressCanvas!.start(); if (JThrowable.pending !== null) return;
            jnp(this.getCustomCommandListener()).commandAction(jnp(MyCommandsFactory.getInstance()).SET_DISPLAYABLE, progressCanvas); if (JThrowable.pending !== null) return;
            portion = 4;
        } if (JThrowable.pending !== null) return;
        jnp(PrimaryPlayerQueueFactory.getInstance()).clear(); if (JThrowable.pending !== null) return;
        jnp(SecondaryPlayerQueueFactory.getInstance()).clear(); if (JThrowable.pending !== null) return;
        this.gameLayerManager!.cleanup(); if (JThrowable.pending !== null) return;
        if (!this.isRunning()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(this.portion, "Building Game Level"); if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(this.portion, "Set Background"); if (JThrowable.pending !== null) return;
        if (!this.isRunning()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.gameLayerManager!.append(new PlayerGameInputGameLayer().jinit_PlayerGameInputGameLayer_1(0)); if (JThrowable.pending !== null) return;
        progressCanvas!.addNormalPortion(this.portion, "Ending Custom Build"); if (JThrowable.pending !== null) return;
        if (jnp(this.gameLayerManager!.getGameInfo()).getGameType() != jnp(GameTypeFactory.getInstance()).BOT) { if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        super.buildGame(this.portion); if (JThrowable.pending !== null) return;
        jnp(this.getStartIntermissionInterface()).setEnabled(true); if (JThrowable.pending !== null) return;
        jnp(this.getEndLevelIntermissionInterface()).setEnabled(false); if (JThrowable.pending !== null) return;
        this.setGameState(this.gameStateFactory!.PLAYING_GAME_STATE); if (JThrowable.pending !== null) return;
    }
    

    setGameState(gameState: GameState | null): void {
        if (JThrowable.pending !== null) return;
        super.setGameState(gameState); if (JThrowable.pending !== null) return;
        let intermissionFactory: IntermissionFactory | null = IntermissionFactory.getInstance(); if (JThrowable.pending !== null) return;
        if (this.getGameState() == this.gameStateFactory!.PLAYING_GAME_STATE) { if (JThrowable.pending !== null) return;
            this.setMainStateProcessor(this.getProcessGameProcessor()); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (this.getGameState() == intermissionFactory!.WAIT_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory!.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE || this.getGameState() == intermissionFactory!.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE) { if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.setMainStateProcessor(this.getProcessGameProcessor()); if (JThrowable.pending !== null) return;
        } } if (JThrowable.pending !== null) return;
    }
    

    draw(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        this.clear(graphics); if (JThrowable.pending !== null) return;
        this.basicSetColorUtil!.setBasicColorP(graphics, this.gameLayerManager!.getForegroundBasicColor()); if (JThrowable.pending !== null) return;
        this.gameLayerManager!.paint(graphics, 0, 0); if (JThrowable.pending !== null) return;
        this.nonBotPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.gameSpecificPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.gamePerformanceInitUpdatePaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.touchPaintable!.paint(graphics); if (JThrowable.pending !== null) return;
        this.screenCapture!.saveFrame(); if (JThrowable.pending !== null) return;
        let halfHeight: i32 = jnp(GameTickDisplayInfoSingleton.getInstance()).getLastHalfHeight(); if (JThrowable.pending !== null) return;
        graphics!.drawString(JObject.jtoString(this.gyroOrientationSensor), 0, halfHeight + 30 + 60, 0); if (JThrowable.pending !== null) return;
        graphics!.drawString(JObject.jtoString(this.accelerometerOrientationSensor), 0, halfHeight + 30 + 75, 0); if (JThrowable.pending !== null) return;
        jnp(this.getTouchPaintableP()).paint(graphics); if (JThrowable.pending !== null) return;
    }
    

    processGame(): void {
        if (JThrowable.pending !== null) return;
        if (this.playerTimeDelayHelper!.isTimeTNT()) { if (JThrowable.pending !== null) return;
            if (this.features!.isFeature(this.soundGameFeature)) { if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        super.processGame(); if (JThrowable.pending !== null) return;
        this.gamePerformanceInitUpdatePaintable!.update(); if (JThrowable.pending !== null) return;
    }
}

@global export class GDStartIntermissionPaintable extends StartIntermissionPaintable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDStartIntermissionPaintable";
    }
    jouter_GDStartIntermissionPaintable: GDGameGameCanvas | null = null;
    jwithOuter_GDStartIntermissionPaintable(outer: GDGameGameCanvas | null): GDStartIntermissionPaintable {
        this.jouter_GDStartIntermissionPaintable = outer;
        return this;
    }
            

            jinit_GDStartIntermissionPaintable_1(combatGameCanvas: AllBinaryGameCanvas | null): GDStartIntermissionPaintable {
                if (JThrowable.pending !== null) return this;
                super.jinit_StartIntermissionPaintable_4(combatGameCanvas, StaticArray.fromArray<string | null>([jnp(StringUtil.getInstance()).EMPTY_STRING]), jnp(BasicColorFactory.getInstance()).RED, Font.getDefaultFont()); if (JThrowable.pending !== null) return this;
                this.lineYOffsetArray = StaticArray.fromArray<i32>([0]);
                return this;
            }
}

