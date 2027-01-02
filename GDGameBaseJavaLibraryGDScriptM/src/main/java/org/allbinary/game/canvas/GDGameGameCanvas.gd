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
    var jcN119382 = GDGameSoftwareInfo.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN119361 = BasicHighScoresFactory.new().jinit_BasicHighScoresFactory_2(abeClientInformation, jcN119382)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN119400 = GDGameStaticInitializerFactory.new().jinit_GDGameStaticInitializerFactory_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    super.jinit_AllBinaryGameCanvas_5(commandListener, allBinaryGameLayerManager, jcN119361, jcN119400, false)
    self.jfields_GDGameGameCanvas()
    if jexc_pending[0] and JThrowable.pending != null: return self
    self.abeClientInformation_pGDGameGameCanvas = abeClientInformation
    return self

func initSpecialPaint_0():
    super.initSpecialPaint_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    pass
    var jcN119811 = GDStartIntermissionPaintable.jnew(self).jinit_GDStartIntermissionPaintable_1(self)
    if jexc_pending[0] and JThrowable.pending != null: return
    setStartIntermissionPaintable_1(jcN119811)
    if jexc_pending[0] and JThrowable.pending != null: return

func mediaInit_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "mediaInit")
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN119944 = GDGameSoundsFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    AllBinaryMediaManager.init_1(jcN119944)
    if jexc_pending[0] and JThrowable.pending != null: return

func updateTouch_0():
    var gameInfo = self.gameLayerManager.getGameInfo_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN120063 = gameInfo.getGameType_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not J.jsame(jcN120063, GameTypeFactory.getInstance_0().BOT)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN120137 = getSensorGameUpdateProcessor_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var nextTouchInputFactory = GDGameTouchButtonsBuilder.getInstance_1(jcN120137)
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN120176 = Features.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN120201 = TouchFeatureFactory.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        if (jcN120176.isFeature_1(jcN120201.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) and not (jexc_pending[0] and JThrowable.pending != null):
            var jcN120236 = gameInfo.getCurrentLevel_0()
            if jexc_pending[0] and JThrowable.pending != null: return
            if (((((int(jcN120236 - getStartLevel_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= 1)) and not (jexc_pending[0] and JThrowable.pending != null):
                var jcN120306 = getSensorGameUpdateProcessor_0()
                if jexc_pending[0] and JThrowable.pending != null: return
                nextTouchInputFactory = GDGameNeededTouchButtonsBuilder.getInstance_1(jcN120306)
                if jexc_pending[0] and JThrowable.pending != null: return
            elif jexc_pending[0] and JThrowable.pending != null: return
            if jexc_pending[0] and JThrowable.pending != null: return
        elif jexc_pending[0] and JThrowable.pending != null: return
        if jexc_pending[0] and JThrowable.pending != null: return
        updateCurrentTouchInputFactory_1(nextTouchInputFactory)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func initConfigurable_1(abeClientInformation):
    while true:
        var progressCanvas = ProgressCanvasFactory.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        var jcN120475 = ChangedGameFeatureListener.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: break
        if (jcN120475.isChanged_0()) and not (jexc_pending[0] and JThrowable.pending != null):
            super.initConfigurable_1(abeClientInformation)
            if jexc_pending[0] and JThrowable.pending != null: break
            progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Group Manager")
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN120609 = GroupLayerManagerListener.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            jcN120609.init_1(3)
            if jexc_pending[0] and JThrowable.pending != null: break
            AllBinaryVibration.init_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            var jcN120664 = ChangedGameFeatureListener.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            jcN120664.setChanged_1(false)
            if jexc_pending[0] and JThrowable.pending != null: break
            if ((not isRunning_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                return
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
        elif jexc_pending[0] and JThrowable.pending != null: break
        else:
            progressCanvas.addNormalPortion_2(4, "Skipping Configurable")
            if jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "initConfigurable", e)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
func initConfigurable_1_AbeClientInformationInterface(abeClientInformation):
    return initConfigurable_1(abeClientInformation)

func threadInit_0():
    while true:
        var portion = 60
        super.initApp_1(self.abeClientInformation_pGDGameGameCanvas)
        if jexc_pending[0] and JThrowable.pending != null: break
        if ((not isRunning_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            return
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        if ((not isInitialized_0())) and not (jexc_pending[0] and JThrowable.pending != null):
            if ((not isRunning_0())) and not (jexc_pending[0] and JThrowable.pending != null):
                return
            elif jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            var progressCanvas = ProgressCanvasFactory.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Main Processors")
            if jexc_pending[0] and JThrowable.pending != null: break
            setWait_1(self.WAIT_pGDGameGameCanvas)
            if jexc_pending[0] and JThrowable.pending != null: break
            loadState_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            var list = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            var features = Features.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            var gameFeatureFactory = GameFeatureFactory.getInstance_0()
            if jexc_pending[0] and JThrowable.pending != null: break
            if features.isFeature_1(gameFeatureFactory.ARTIFICIAL_INTELLEGENCE_PROCESSOR):
                var jcN121366 = OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.new().jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                list.add_1(jcN121366)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            if features.isFeature_1(gameFeatureFactory.GAME_INPUT_LAYER_PROCESSOR):
                var jcN121447 = OptimizedGameInputLayerProcessorForCollidableLayer.new().jinit_OptimizedGameInputLayerProcessorForCollidableLayer_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                list.add_1(jcN121447)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            if features.isFeature_1(gameFeatureFactory.COLLIDABLE_INTERFACE_LAYER_PROCESSOR):
                var jcN121528 = OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.new().jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                list.add_1(jcN121528)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            if features.isFeature_1(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR):
                var jcN121609 = OptimizedTickableLayerProcessor.new().jinit_OptimizedTickableLayerProcessor_0()
                if jexc_pending[0] and JThrowable.pending != null: break
                list.add_1(jcN121609)
                if jexc_pending[0] and JThrowable.pending != null: break
            if jexc_pending[0] and JThrowable.pending != null: break
            self.gameLayerManager.setLayerProcessorList_1(list)
            if jexc_pending[0] and JThrowable.pending != null: break
            progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Initializing Game")
            if jexc_pending[0] and JThrowable.pending != null: break
        elif jexc_pending[0] and JThrowable.pending != null: break
        if jexc_pending[0] and JThrowable.pending != null: break
        buildGameInit_1(false)
        if jexc_pending[0] and JThrowable.pending != null: break
        break
    if jexc_pending[0] and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "_init", e)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return

func buildGameInit_1(isProgress):
    var jcN121887 = self.gameLayerManager.getGameInfo_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN121880 = jcN121887.getCurrentLevel_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    loadResources_1(jcN121880)
    if jexc_pending[0] and JThrowable.pending != null: return
    var progressCanvas = ProgressCanvasFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var portion = 30
    if ((isProgress and isMainCanvas_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        progressCanvas.start_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN122042 = getCustomCommandListener_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        var jcN122062 = MyCommandsFactory.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        jcN122042.commandAction_2(jcN122062.SET_DISPLAYABLE, progressCanvas)
        if jexc_pending[0] and JThrowable.pending != null: return
        portion = 4
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN122128 = PrimaryPlayerQueueFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN122128.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN122160 = SecondaryPlayerQueueFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN122160.clear_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gameLayerManager.cleanup_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not isRunning_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Building Game Level")
    if jexc_pending[0] and JThrowable.pending != null: return
    progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Set Background")
    if jexc_pending[0] and JThrowable.pending != null: return
    if ((not isRunning_0())) and not (jexc_pending[0] and JThrowable.pending != null):
        return
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN122372 = PlayerGameInputGameLayer.new().jinit_PlayerGameInputGameLayer_1(0)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gameLayerManager.append_1(jcN122372)
    if jexc_pending[0] and JThrowable.pending != null: return
    progressCanvas.addNormalPortion_2(self.portion_pGDGameGameCanvas, "Ending Custom Build")
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN122446 = self.gameLayerManager.getGameInfo_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN122439 = jcN122446.getGameType_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (not J.jsame(jcN122439, GameTypeFactory.getInstance_0().BOT)) and not (jexc_pending[0] and JThrowable.pending != null):
        pass
    elif jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    super.buildGame_1(self.portion_pGDGameGameCanvas)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN122534 = getStartIntermissionInterface_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN122534.setEnabled_1(true)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN122564 = getEndLevelIntermissionInterface_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN122564.setEnabled_1(false)
    if jexc_pending[0] and JThrowable.pending != null: return
    setGameState_1(self.gameStateFactory.PLAYING_GAME_STATE)
    if jexc_pending[0] and JThrowable.pending != null: return
func buildGameInit_1_boolean(isProgress):
    return buildGameInit_1(isProgress)

func setGameState_1(gameState):
    super.setGameState_1(gameState)
    if jexc_pending[0] and JThrowable.pending != null: return
    var intermissionFactory = IntermissionFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    if (J.jsame(getGameState_0(), self.gameStateFactory.PLAYING_GAME_STATE)) and not (jexc_pending[0] and JThrowable.pending != null):
        var jcN122968 = getProcessGameProcessor_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        setMainStateProcessor_1(jcN122968)
        if jexc_pending[0] and JThrowable.pending != null: return
    elif jexc_pending[0] and JThrowable.pending != null: return
    elif (((J.jsame(getGameState_0(), intermissionFactory.WAIT_LEVEL_INTERMISSION_GAME_STATE) or J.jsame(getGameState_0(), intermissionFactory.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE)) or J.jsame(getGameState_0(), intermissionFactory.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE))) and not (jexc_pending[0] and JThrowable.pending != null):
        pass
    elif jexc_pending[0] and JThrowable.pending != null: return
    else:
        var jcN122924 = getProcessGameProcessor_0()
        if jexc_pending[0] and JThrowable.pending != null: return
        setMainStateProcessor_1(jcN122924)
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
func setGameState_1_GameState(gameState):
    return setGameState_1(gameState)

func draw_1_Graphics(graphics):
    clear_1(graphics)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN123259 = self.gameLayerManager.getForegroundBasicColor_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.basicSetColorUtil.setBasicColorP_2(graphics, jcN123259)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gameLayerManager.paint_3(graphics, 0, 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.nonBotPaintable.paint_1(graphics)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gameSpecificPaintable.paint_1(graphics)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas.paint_1(graphics)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.touchPaintable.paint_1(graphics)
    if jexc_pending[0] and JThrowable.pending != null: return
    self.screenCapture.saveFrame_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN123511 = GameTickDisplayInfoSingleton.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var halfHeight = jcN123511.getLastHalfHeight_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN123560 = J.d_toString_0(self.gyroOrientationSensor_pGDGameGameCanvas)
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawString_4(jcN123560, 0, (((int((((int(halfHeight + 30) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 60) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN123636 = J.d_toString_0(self.accelerometerOrientationSensor_pGDGameGameCanvas)
    if jexc_pending[0] and JThrowable.pending != null: return
    graphics.drawString_4(jcN123636, 0, (((int((((int(halfHeight + 30) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + 75) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN123702 = getTouchPaintableP_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    jcN123702.paint_1(graphics)
    if jexc_pending[0] and JThrowable.pending != null: return

func processGame_0():
    if self.playerTimeDelayHelper_pGDGameGameCanvas.isTimeTNT_0():
        if self.features_pGDGameGameCanvas.isFeature_1(self.soundGameFeature_pGDGameGameCanvas):
            pass
        if jexc_pending[0] and JThrowable.pending != null: return
    if jexc_pending[0] and JThrowable.pending != null: return
    super.processGame_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    self.gamePerformanceInitUpdatePaintable_pGDGameGameCanvas.update_0()
    if jexc_pending[0] and JThrowable.pending != null: return

class GDStartIntermissionPaintable extends StartIntermissionPaintable:
    const jinterfaces_GDStartIntermissionPaintable = " "
    const jclassname_GDStartIntermissionPaintable = "org.allbinary.game.canvas.GDStartIntermissionPaintable"
    var jouter = null
    static func jnew(jo):
        var r = GDStartIntermissionPaintable.new()
        r.jouter = jo
        return r
    
    func jfields_GDStartIntermissionPaintable():
        return self
    
    func jinit_GDStartIntermissionPaintable_1(combatGameCanvas):
        var jcN119643 = StringUtil.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN119676 = BasicColorFactory.getInstance_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        var jcN119693 = JFont.getDefaultFont_0()
        if jexc_pending[0] and JThrowable.pending != null: return self
        super.jinit_StartIntermissionPaintable_4(combatGameCanvas, [jcN119643.EMPTY_STRING], jcN119676.RED, jcN119693)
        self.jfields_GDStartIntermissionPaintable()
        if jexc_pending[0] and JThrowable.pending != null: return self
        self.lineYOffsetArray = [0]
        return self

