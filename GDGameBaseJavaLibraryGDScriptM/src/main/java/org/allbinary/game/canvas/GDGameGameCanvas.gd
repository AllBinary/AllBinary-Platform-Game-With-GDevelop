# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGameGameCanvas
extends AllBinaryGameCanvas

const jinterfaces_GDGameGameCanvas = " "
const jclassname_GDGameGameCanvas = "org.allbinary.game.canvas.GDGameGameCanvas"
var WAIT_pGDGameGameCanvas = 0
var portion_pGDGameGameCanvas = 4
var abeClientInformation_pGDGameGameCanvas = null
var gamePerformanceInitUpdatePaintable_pGDGameGameCanvas = null
var gyroOrientationSensor_pGDGameGameCanvas = null
var accelerometerOrientationSensor_pGDGameGameCanvas = null
var playerTimeDelayHelper_pGDGameGameCanvas = null
var primaryPlayerQueue_pGDGameGameCanvas = null
var secondaryPlayerQueue_pGDGameGameCanvas = null
var features_pGDGameGameCanvas = null
var soundGameFeature_pGDGameGameCanvas = null

func jfields_GDGameGameCanvas():
    self.WAIT_pGDGameGameCanvas = GameSpeed.getInstance_0().getDelay_0()
    self.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas = GamePerformanceInitUpdatePaintable.new().jinit_GamePerformanceInitUpdatePaintable_0()
    self.gyroOrientationSensor_pGDGameGameCanvas = GyroSensorFactory.getInstance_0()
    self.accelerometerOrientationSensor_pGDGameGameCanvas = AccelerometerSensorFactory.getInstance_0()
    self.playerTimeDelayHelper_pGDGameGameCanvas = TimeDelayHelper.new().jinit_TimeDelayHelper_1(2000)
    self.primaryPlayerQueue_pGDGameGameCanvas = PrimaryPlayerQueueFactory.getInstance_0()
    self.secondaryPlayerQueue_pGDGameGameCanvas = SecondaryPlayerQueueFactory.getInstance_0()
    self.features_pGDGameGameCanvas = Features.getInstance_0()
    self.soundGameFeature_pGDGameGameCanvas = GameFeatureFactory.getInstance_0().SOUND
    return self

func jinit_GDGameGameCanvas_3(abeClientInformation, commandListener, allBinaryGameLayerManager):
    super.jinit_AllBinaryGameCanvas_5(commandListener, allBinaryGameLayerManager, BasicHighScoresFactory.new().jinit_BasicHighScoresFactory_2(abeClientInformation, GDGameSoftwareInfo.getInstance_0()), GDGameStaticInitializerFactory.new().jinit_GDGameStaticInitializerFactory_0(), false)
    self.jfields_GDGameGameCanvas()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abeClientInformation_pGDGameGameCanvas = abeClientInformation
    return self

func initSpecialPaint_0():
    super.initSpecialPaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    pass
    setStartIntermissionPaintable_1(GDStartIntermissionPaintable.jnew(self).jinit_GDStartIntermissionPaintable_1(self))
    if JThrowable.any_pending and JThrowable.pending != null: return

func mediaInit_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "mediaInit")
    if JThrowable.any_pending and JThrowable.pending != null: return
    AllBinaryMediaManager.init_1(GDGameSoundsFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateTouch_0():
    var gameInfo = self.gameLayerManager.getGameInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(gameInfo.getGameType_0(), GameTypeFactory.getInstance_0().BOT):
        var nextTouchInputFactory = GDGameTouchButtonsBuilder.getInstance_1(getSensorGameUpdateProcessor_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        if Features.getInstance_0().isFeature_1(TouchFeatureFactory.getInstance_0().AUTO_HIDE_SHOW_SCREEN_BUTTONS):
            if ((((int(gameInfo.getCurrentLevel_0() - getStartLevel_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= 1):
                nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance_1(getSensorGameUpdateProcessor_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateCurrentTouchInputFactory_1(nextTouchInputFactory)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initConfigurable_1(abeClientInformation):
    while true:
        var progressCanvas = ProgressCanvasFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ChangedGameFeatureListener.getInstance_0().isChanged_0():
            super.initConfigurable_1(abeClientInformation)
            if JThrowable.any_pending and JThrowable.pending != null: break
            progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Group Manager")
            if JThrowable.any_pending and JThrowable.pending != null: break
            GroupLayerManagerListener.getInstance_0().init_1(3)
            if JThrowable.any_pending and JThrowable.pending != null: break
            AllBinaryVibration.init_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            ChangedGameFeatureListener.getInstance_0().setChanged_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not isRunning_0()):
                return
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            progressCanvas.addNormalPortion_2(4, "Skipping Configurable")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "initConfigurable", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func threadInit_0():
    while true:
        var portion = 60
        super.initApp_1(self.abeClientInformation_pGDGameGameCanvas)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not isRunning_0()):
            return
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not isInitialized_0()):
            if (not isRunning_0()):
                return
            if JThrowable.any_pending and JThrowable.pending != null: break
            var progressCanvas = ProgressCanvasFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Main Processors")
            if JThrowable.any_pending and JThrowable.pending != null: break
            setWait_1(self.WAIT_pGDGameGameCanvas)
            if JThrowable.any_pending and JThrowable.pending != null: break
            loadState_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var features = Features.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var gameFeatureFactory = GameFeatureFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if features.isFeature_1(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR):
                list.add_1(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.new().jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if features.isFeature_1(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR):
                list.add_1(OptimizedGameInputLayerProcessorForCollidableLayer.new().jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if features.isFeature_1(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR):
                list.add_1(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.new().jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if features.isFeature_1(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR):
                list.add_1(OptimizedTickableLayerProcessor.new().jinit_OptimizedTickableLayerProcessor_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.gameLayerManager.setLayerProcessorList_1(list)
            if JThrowable.any_pending and JThrowable.pending != null: break
            progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Initializing Game")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        buildGameInit_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "_init", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildGameInit_1(isProgress):
    loadResources_1(self.gameLayerManager.getGameInfo_0().getCurrentLevel_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var progressCanvas = ProgressCanvasFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var portion = 30
    if (isProgress and isMainCanvas_0()):
        progressCanvas.start_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        getCustomCommandListener_0().commandAction_2(MyCommandsFactory.getInstance_0().SET_DISPLAYABLE, progressCanvas)
        if JThrowable.any_pending and JThrowable.pending != null: return
        portion = 4
    if JThrowable.any_pending and JThrowable.pending != null: return
    PrimaryPlayerQueueFactory.getInstance_0().clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    SecondaryPlayerQueueFactory.getInstance_0().clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameLayerManager.cleanup_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not isRunning_0()):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Building Game Level")
    if JThrowable.any_pending and JThrowable.pending != null: return
    progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Set Background")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not isRunning_0()):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameLayerManager.append_1(PlayerGameInputGameLayer.new().jinit_PlayerGameInputGameLayer_1(0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Ending Custom Build")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(self.gameLayerManager.getGameInfo_0().getGameType_0(), GameTypeFactory.getInstance_0().BOT):
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.buildGame_1(self.portion_pGDGameGameCanvas)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getStartIntermissionInterface_0().setEnabled_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getEndLevelIntermissionInterface_0().setEnabled_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setGameState_1(self.gameStateFactory.PLAYING_GAME_STATE)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGameState_1(gameState):
    super.setGameState_1(gameState)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var intermissionFactory = IntermissionFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(getGameState_0(), self.gameStateFactory.PLAYING_GAME_STATE):
        setMainStateProcessor_1(getProcessGameProcessor_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif ((J.jsame(getGameState_0(), intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) or J.jsame(getGameState_0(), intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE)) or J.jsame(getGameState_0(), intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE)):
        pass
    else:
        setMainStateProcessor_1(getProcessGameProcessor_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func draw_1(graphics):
    clear_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.basicSetColorUtil.setBasicColorP_2(graphics, self.gameLayerManager.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameLayerManager.paint_3(graphics, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.nonBotPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameSpecificPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.touchPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.screenCapture.saveFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var halfHeight = GameTickDisplayInfoSingleton.getInstance_0().getLastHalfHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(J.d_toString_0(self.gyroOrientationSensor_pGDGameGameCanvas), 0, (((int((((int(halfHeight + 30) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 60) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.drawString_4(J.d_toString_0(self.accelerometerOrientationSensor_pGDGameGameCanvas), 0, (((int((((int(halfHeight + 30) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 75) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getTouchPaintableP_0().paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processGame_0():
    if self.playerTimeDelayHelper_pGDGameGameCanvas.isTimeTNT_0():
        if self.features_pGDGameGameCanvas.isFeature_1(self.soundGameFeature_pGDGameGameCanvas):
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.processGame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas.update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

class GDStartIntermissionPaintable extends StartIntermissionPaintable:
    const jinterfaces_GDStartIntermissionPaintable = " "
    const jclassname_GDStartIntermissionPaintable = "org.allbinary.game.canvas.GDStartIntermissionPaintable"
    var jouter = null
    static func jnew(o):
        var r = GDStartIntermissionPaintable.new()
        r.jouter = o
        return r
    
    func jfields_GDStartIntermissionPaintable():
        return self
    
    func jinit_GDStartIntermissionPaintable_1(combatGameCanvas):
        super.jinit_StartIntermissionPaintable_4(combatGameCanvas, [StringUtil.getInstance_0().EMPTY_STRING], BasicColorFactory.getInstance_0().RED, JFont.getDefaultFont_0())
        self.jfields_GDStartIntermissionPaintable()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.lineYOffsetArray = [0]
        return self

