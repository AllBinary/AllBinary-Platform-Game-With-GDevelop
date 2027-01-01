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
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.canvas

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/CommandListener.dart';
import 'package:allbinary/javax/microedition/lcdui/Font.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/init/GDGameStaticInitializerFactory.dart';
import 'package:allbinary/org/allbinary/input/accelerometer/AccelerometerSensorFactory.dart';
import 'package:allbinary/org/allbinary/input/gyro/AllBinaryOrientationSensor.dart';
import 'package:allbinary/org/allbinary/input/gyro/GyroSensorFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/GDGameSoundsFactory.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/ai/OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.dart';
import 'package:allbinary/org/allbinary/game/GameInfo.dart';
import 'package:allbinary/org/allbinary/game/GameTypeFactory.dart';
import 'package:allbinary/org/allbinary/game/IntermissionFactory.dart';
import 'package:allbinary/org/allbinary/game/collision/OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.dart';
import 'package:allbinary/org/allbinary/game/configuration/GameSpeed.dart';
import 'package:allbinary/org/allbinary/game/configuration/event/ChangedGameFeatureListener.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeature.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GameFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/TouchFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/AllBinaryGameCanvas.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/GamePerformanceInitUpdatePaintable.dart';
import 'package:allbinary/org/allbinary/game/displayable/canvas/StartIntermissionPaintable.dart';
import 'package:allbinary/org/allbinary/game/input/OptimizedGameInputLayerProcessorForCollidableLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/PlayerGameInputGameLayer.dart';
import 'package:allbinary/org/allbinary/game/layer/identification/GroupLayerManagerListener.dart';
import 'package:allbinary/org/allbinary/game/score/BasicHighScoresFactory.dart';
import 'package:allbinary/org/allbinary/game/state/GameState.dart';
import 'package:allbinary/org/allbinary/game/tick/OptimizedTickableLayerProcessor.dart';
import 'package:allbinary/org/allbinary/graphics/canvas/transition/progress/ProgressCanvas.dart';
import 'package:allbinary/org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorFactory.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/command/MyCommandsFactory.dart';
import 'package:allbinary/org/allbinary/input/motion/button/BaseTouchInput.dart';
import 'package:allbinary/org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder.dart';
import 'package:allbinary/org/allbinary/input/motion/button/GDGameTouchButtonsBuilder.dart';
import 'package:allbinary/org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.dart';
import 'package:allbinary/org/allbinary/media/AllBinaryVibration.dart';
import 'package:allbinary/org/allbinary/media/audio/AllBinaryMediaManager.dart';
import 'package:allbinary/org/allbinary/media/audio/PlayerQueue.dart';
import 'package:allbinary/org/allbinary/media/audio/PrimaryPlayerQueueFactory.dart';
import 'package:allbinary/org/allbinary/media/audio/SecondaryPlayerQueueFactory.dart';
import 'package:allbinary/org/allbinary/time/TimeDelayHelper.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGameSoftwareInfo.dart';

class GDGameGameCanvas extends AllBinaryGameCanvas {
    int WAIT = 0;
    int portion = 0;
    late AbeClientInformationInterface abeClientInformation;
    late GamePerformanceInitUpdatePaintable gamePerformanceInitUpdatePaintable;
    late AllBinaryOrientationSensor gyroOrientationSensor;
    late AllBinaryOrientationSensor accelerometerOrientationSensor;
    late TimeDelayHelper playerTimeDelayHelper;
    late PlayerQueue primaryPlayerQueue_jfield;
    late PlayerQueue secondaryPlayerQueue_jfield;
    late Features features;
    late GameFeature soundGameFeature;

    // Java field initializers run after the base constructor
    void initFieldsGDGameGameCanvas() {
    this.WAIT = GameSpeed.getInstance().getDelay();
    this.portion = 4;
    
    this.gamePerformanceInitUpdatePaintable = GamePerformanceInitUpdatePaintable();
    this.gyroOrientationSensor = GyroSensorFactory.getInstance();
    this.accelerometerOrientationSensor = AccelerometerSensorFactory.getInstance();
    this.playerTimeDelayHelper = TimeDelayHelper(2000);
    this.primaryPlayerQueue_jfield = PrimaryPlayerQueueFactory.getInstance();
    this.secondaryPlayerQueue_jfield = SecondaryPlayerQueueFactory.getInstance();
    this.features = Features.getInstance();
    this.soundGameFeature = GameFeatureFactory.getInstance().SOUND;
    }
    

    GDGameGameCanvas(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager) : super(commandListener, allBinaryGameLayerManager, BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance()), GDGameStaticInitializerFactory(), false) {
        this.initFieldsGDGameGameCanvas();
        
        this.abeClientInformation = abeClientInformation;
    }
    

    @override
    void initSpecialPaint() {
        super.initSpecialPaint();
        // Java local class GDStartIntermissionPaintable: at the top level of the file

        this.setStartIntermissionPaintable(GDStartIntermissionPaintable(this));
    }
    

    @override
    void mediaInit() {
        this.logUtil.putF(this.commonStrings.START, this, "mediaInit");
        AllBinaryMediaManager.init(GDGameSoundsFactory.getInstance());
    }
    

    @override
    void updateTouch() {
        GameInfo gameInfo = this.gameLayerManager.getGameInfo();
        if (!identical(gameInfo.getGameType(), GameTypeFactory.getInstance().BOT)) {
            BaseTouchInput nextTouchInputFactory = GDGameTouchButtonsBuilder.getInstance1(this.getSensorGameUpdateProcessor());
            if (Features.getInstance().isFeature(TouchFeatureFactory.getInstance().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) {
                if (jint(gameInfo.getCurrentLevel() - (this.getStartLevel() as int)) >= 1) {
                    nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance1(this.getSensorGameUpdateProcessor());
                }
            }
            this.updateCurrentTouchInputFactory(nextTouchInputFactory);
        }
    }
    

    @override
    void initConfigurable(covariant AbeClientInformationInterface abeClientInformation) {
        try {
            final ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
            if (ChangedGameFeatureListener.getInstance().isChanged()) {
                super.initConfigurable(abeClientInformation);
                progressCanvas.addNormalPortion(this.portion, "Group Manager");
                GroupLayerManagerListener.getInstance().init(3);
                AllBinaryVibration.init();
                ChangedGameFeatureListener.getInstance().setChanged(false);
                if (!this.isRunning()) {
                    return;
                }
            } else {
                progressCanvas.addNormalPortion(4, "Skipping Configurable");
            }
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "initConfigurable", e);
            }
        }
    }
    

    @override
    void threadInit() {
        try {
            final int portion = 60;
            super.initApp(this.abeClientInformation);
            if (!this.isRunning()) {
                return;
            }
            if (!this.isInitialized()) {
                if (!this.isRunning()) {
                    return;
                }
                ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
                progressCanvas.addNormalPortion(this.portion, "Main Processors");
                this.setWait(this.WAIT);
                this.loadState();
                BasicArrayList list = BasicArrayListD();
                Features features = Features.getInstance();
                GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
                if (features.isFeature(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR)) {
                    list.add(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR)) {
                    list.add(OptimizedGameInputLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR)) {
                    list.add(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer());
                }
                if (features.isFeature(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR)) {
                    list.add(OptimizedTickableLayerProcessor());
                }
                this.gameLayerManager.setLayerProcessorList(list);
                progressCanvas.addNormalPortion(this.portion, "Initializing Game");
            }
            this.buildGameInit(false);
        } catch (jraw, jtrace) { final dynamic jcaught = jCaughtThrowable(jraw, jtrace);
            {
                final dynamic e = jcaught;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "_init", e);
            }
        }
    }
    

    @override
    void buildGameInit(bool isProgress) {
        this.loadResources(this.gameLayerManager.getGameInfo().getCurrentLevel());
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        int portion = 30;
        if (isProgress && this.isMainCanvas()) {
            progressCanvas.start();
            this.getCustomCommandListener().commandAction(MyCommandsFactory.getInstance().SET_DISPLAYABLE, progressCanvas);
            portion = 4;
        }
        PrimaryPlayerQueueFactory.getInstance().clear();
        SecondaryPlayerQueueFactory.getInstance().clear();
        this.gameLayerManager.cleanup();
        if (!this.isRunning()) {
            return;
        }
        progressCanvas.addNormalPortion(this.portion, "Building Game Level");
        progressCanvas.addNormalPortion(this.portion, "Set Background");
        if (!this.isRunning()) {
            return;
        }
        this.gameLayerManager.append(PlayerGameInputGameLayer(0));
        progressCanvas.addNormalPortion(this.portion, "Ending Custom Build");
        if (!identical(this.gameLayerManager.getGameInfo().getGameType(), GameTypeFactory.getInstance().BOT)) {
        }
        super.buildGame(this.portion);
        this.getStartIntermissionInterface().setEnabled(true);
        this.getEndLevelIntermissionInterface().setEnabled(false);
        this.setGameState(this.gameStateFactory.PLAYING_GAME_STATE);
    }
    

    @override
    void setGameState(covariant GameState gameState) {
        super.setGameState(gameState);
        IntermissionFactory intermissionFactory = IntermissionFactory.getInstance();
        if (identical(this.getGameState(), this.gameStateFactory.PLAYING_GAME_STATE)) {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        } else if (identical(this.getGameState(), intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) || identical(this.getGameState(), intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE) || identical(this.getGameState(), intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)) {
        } else {
            this.setMainStateProcessor(this.getProcessGameProcessor());
        }
    }
    

    @override
    void draw([dynamic p0 = jnone]) {
        if (!identical(p0, jnone) && jMatchesJavaReference<Graphics>(p0)) {
            this.draw$1$Graphics(p0);
            return;
        }
        if (!identical(p0, jnone)) {
            this.draw$1$GL(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'draw');
    }

    void draw$1$Graphics(dynamic graphics) {
        this.clear(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.gameLayerManager.getForegroundBasicColor());
        this.gameLayerManager.paint(graphics, 0, 0);
        this.nonBotPaintable.paint(graphics);
        this.gameSpecificPaintable.paint(graphics);
        this.gamePerformanceInitUpdatePaintable.paint(graphics);
        this.touchPaintable.paint(graphics);
        this.screenCapture.saveFrame();
        final int halfHeight = GameTickDisplayInfoSingleton.getInstance().getLastHalfHeight();
        graphics.drawString(jToString(this.gyroOrientationSensor), 0, jint(halfHeight + 30 + 60), 0);
        graphics.drawString(jToString(this.accelerometerOrientationSensor), 0, jint(halfHeight + 30 + 75), 0);
        this.getTouchPaintableP().paint(graphics);
    }
    

    @override
    void processGame() {
        if (this.playerTimeDelayHelper.isTimeTNT()) {
            if (this.features.isFeature(this.soundGameFeature)) {
            }
        }
        super.processGame();
        this.gamePerformanceInitUpdatePaintable.update();
    }
}

class GDStartIntermissionPaintable extends StartIntermissionPaintable {
            

            GDStartIntermissionPaintable(AllBinaryGameCanvas combatGameCanvas) : super(combatGameCanvas, <String?>[StringUtil.getInstance().EMPTY_STRING], BasicColorFactory.getInstance().RED, Font.getDefaultFont()) {
                
                this.lineYOffsetArray = jTagJavaArray('INT', <int>[0]);
            }
}

