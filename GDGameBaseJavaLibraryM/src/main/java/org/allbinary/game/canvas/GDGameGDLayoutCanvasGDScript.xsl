<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">GDScript desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas
extends CombatGameCanvas

const jinterfaces_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = " "
const jclassname_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = "org.allbinary.game.canvas.GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas"
var basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var imageCache_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var GD_LAYOUT_COLOR_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = "GDLayout</xsl:text><xsl:value-of select="position()"/><xsl:text>Color"
var WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = 0
var portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = 4
var gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var stringBuilder_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var smallIntegerSingletonFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var gyroOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var accelerometerOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var primaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var secondaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var features_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null
var soundGameFeature_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = null

func jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas():
    self.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = BasicColorUtil.getInstance_0()
    self.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = SmallBasicColorCacheFactory.getInstance_0()
    self.imageCache_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = ImageCacheFactory.getInstance_0()
    self.WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GameSpeed.getInstance_0().getDelay_0()
    self.gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GDResources.getInstance_0()
    self.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GDNodeStatsFactory.getInstance_0()
    self.stringBuilder_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = StringMaker.new().jinit_StringMaker_0()
    self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = SpecialAnimation.getInstance_0()
    self.tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = NullPaintable.getInstance_0()
    self.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GDGameInputProcessor.new().jinit_GDGameInputProcessor_0()
    self.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = DownKeyEventHandler.getInstance_0()
    self.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = UpKeyEventHandler.getInstance_0()
    self.smallIntegerSingletonFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = SmallIntegerSingletonFactory.getInstance_0()
    self.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = InitGameProcessor.new().jinit_InitGameProcessor_1(self)
    self.gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GamePerformanceInitUpdatePaintable.new().jinit_GamePerformanceInitUpdatePaintable_0()
    self.gyroOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GyroSensorFactory.getInstance_0()
    self.accelerometerOrientationSensor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = AccelerometerSensorFactory.getInstance_0()
    self.playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = TimeDelayHelper.new().jinit_TimeDelayHelper_1(2000)
    self.primaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = PrimaryPlayerQueueFactory.getInstance_0()
    self.secondaryPlayerQueue_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = SecondaryPlayerQueueFactory.getInstance_0()
    self.features_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = Features.getInstance_0()
    self.soundGameFeature_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GameFeatureFactory.getInstance_0().SOUND
    return self

func jinit_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas_3(abeClientInformation, commandListener, allBinaryGameLayerManager):
    super.jinit_CombatGameCanvas_5(commandListener, allBinaryGameLayerManager, NoHighScoresFactory.getInstance_0(), GDGameStaticInitializerFactory.new().jinit_GDGameStaticInitializerFactory_0(), false)
    self.jfields_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas()
    if JThrowable.any_pending and JThrowable.pending != null: return self
</xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>    self.imageCache_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.initProgress_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var resourceStringArray = self.gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.resourceStringArray
    self.gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.currentLayoutRequiredTotal = J.jlen(resourceStringArray)
</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>    self.gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.currentLayoutRequiredTotal = 0
</xsl:text></xsl:if>
<xsl:text>    self.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = abeClientInformation
    self.musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = MusicManagerFactory.createMusicManager_1(GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GameMusicFactory.getInstance_0().soundList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    cleanupGame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    LayerManagerEventHandler.getInstance_0().addListener_1(GroupLayerManagerListener.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var backgroundBasicColor = self.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getAndOrCreate_1(self.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getARGB_4(255, </xsl:text><xsl:choose><xsl:when test="events/events/events/actions[type/value='SceneBackground']"><xsl:for-each select="(events/events/events/actions[type/value='SceneBackground'])[1]/parameters"><xsl:value-of select="translate(translate(text(), '\&quot;', ''), ';', ',')"/></xsl:for-each></xsl:when><xsl:otherwise><xsl:value-of select="concat(r,', ',v,', ',b)"/></xsl:otherwise></xsl:choose><xsl:text>))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var foregroundBasicColor = self.smallBasicColorCacheFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getAndOrCreate_1(self.basicColorUtil_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getARGB_4(255, (((int(255 - backgroundBasicColor.red) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(255 - backgroundBasicColor.green) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000), (((int(255 - backgroundBasicColor.blue) + 0x80000000) &amp; 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameLayerManager.setBackgroundBasicColor_1(backgroundBasicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameLayerManager.setForegroundBasicColor_1(foregroundBasicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInGameMenuBehavior_0():
    return BaseMenuBehavior.getInstance_0()

func setProcessGameProcessorInit_0():
    if ProgressCanvasFactory.getInstance_0().isInGame_0():
        setProcessGameProcessor_1(GameProcessor.new().jinit_GameProcessor_1(self))
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(getMainStateProcessor_0(), self.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas):
            if J.jsame(getGameState_0(), self.gameStateFactory.PLAYING_GAME_STATE):
                setMainStateProcessor_1(getProcessGameProcessor_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setProcessGameProcessor_1(self.initGameProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPlayingGameState_0():
    setWait_1(self.WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setGameSpecificPaintableP_1(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.JAnon1.jnew(self).jinit_Paintable_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return

func open_0():
    super.open_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.open_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func close_0():
    super.close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func initSpecialPaint_0():
    super.initSpecialPaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    GameNotificationEventHandler.getInstance_0().enabled = false
    if JThrowable.any_pending and JThrowable.pending != null: return
    setStartIntermissionPaintable_1(NullInitUpdatePaintable.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func mediaInit_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "mediaInit")
    if JThrowable.any_pending and JThrowable.pending != null: return
    AllBinaryMediaManager.init_1(GDGameSoundsFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateTouch_0():
    var gameInfo = self.gameLayerManager.getGameInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func initConfigurable_1(abeClientInformation):
    while true:
        var progressCanvas = ProgressCanvasFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ChangedGameFeatureListener.getInstance_0().isChanged_0():
            super.initConfigurable_1(abeClientInformation)
            if JThrowable.any_pending and JThrowable.pending != null: break
            AllBinaryVibration.init_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            super.initConfigurablePortion_1(self.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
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
        super.initApp_1(self.abeClientInformation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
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
            progressCanvas.addNormalPortion_2(self.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Main Processors")
            if JThrowable.any_pending and JThrowable.pending != null: break
            setWait_1(self.WAIT_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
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
            if features.isFeature_1(gameFeatureFactory.TICKABLE_LAYER_PROCESSOR):
                list.add_1(OptimizedTickableLayerProcessor.new().jinit_OptimizedTickableLayerProcessor_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.gameLayerManager.setLayerProcessorList_1(list)
            if JThrowable.any_pending and JThrowable.pending != null: break
            progressCanvas.addNormalPortion_2(self.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Initializing Game")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        addPlayerGameInput_1(self.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getPlayerGameInput_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        buildGame_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>        FullScreenUtil.getInstance_0().initOnRun_2(self, getCustomCommandListener_0())
</xsl:text></xsl:if>
<xsl:text>        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "_init", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildGame_1(isProgress):
    self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance_2(self, self.gameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setPlayingGameState_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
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
    if (not isRunning_0()):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    progressCanvas.addNormalPortion_2(self.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Building Game Level")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layerManager = getLayerManager_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.new().jinit_GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_1(layerManager).build_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    progressCanvas.addNormalPortion_2(self.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Set Background")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not isRunning_0()):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    progressCanvas.addNormalPortion_2(self.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, "Ending Custom Build")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(self.gameLayerManager.getGameInfo_0().getGameType_0(), GameTypeFactory.getInstance_0().BOT):
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.buildGame_1(self.portion_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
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
    self.tileLayerPaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameLayerManager.paint_3(graphics, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.nonBotPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameSpecificPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.touchPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.screenCapture.saveFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getTouchPaintableP_0().paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processGame_0():
    if self.playerTimeDelayHelper_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.isTimeTNT_0():
        if self.features_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.isFeature_1(self.soundGameFeature_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas):
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.processGame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gamePerformanceInitUpdatePaintable_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func processPlayingGame_0():
    self.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gdGameInputProcessor_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.process_2(self.gameLayerManager, self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.processPlayingGame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gdNodeStatsFactory_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.log_2(self.stringBuilder_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func nextSong_3(nextSongSound, leftVolume, rightVolume):
    self.musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.nextSong_3(nextSongSound, leftVolume, rightVolume)
    if JThrowable.any_pending and JThrowable.pending != null: return

func endGameThread_0():
    super.endGameThread_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.stop_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func addCommands_0():
    var gdGameCommandFactory = GDGameCommandFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameCommandsFactory = GameCommandsFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var myCommandsFactory = MyCommandsFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(DebugFactory.getInstance_0(), NoDebug.getInstance_0()):
        addCommand_1(gameCommandsFactory.START_TRACE)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    addCommand_1(gameCommandsFactory.RESTART_COMMAND)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addCommand_1(myCommandsFactory.PAUSE_COMMAND)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addCommand_1(gameCommandsFactory.QUIT_COMMAND)
    if JThrowable.any_pending and JThrowable.pending != null: return

func handleRawKey_3(keyCode, deviceId, repeated):
    pass

func addKeyInputListener_1(playerGameInput):
    super.addKeyInputListener_1(playerGameInput)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getInstanceForPlayer_1(playerGameInput.getPlayerInputId_0()).addListenerSingleThreaded_1(playerGameInput)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.getInstanceForPlayer_1(playerGameInput.getPlayerInputId_0()).addListenerSingleThreaded_1(playerGameInput)
    if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text>
<xsl:if test="$layoutIndex = 0"><xsl:text>func removeAllGameKeyInputListenersOnBuild_0():
    pass
</xsl:text></xsl:if>
<xsl:text>
func removeKeyInputListener_1(playerGameInput):
    super.removeKeyInputListener_1(playerGameInput)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.downKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.removeListener_1(playerGameInput)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.upKeyEventHandler_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.removeListener_1(playerGameInput)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRunning_1(running):
    super.setRunning_1(running)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var features = Features.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL) or J2MEUtil.isHTML_0())) and (not running)):
            var currentDisplayableFactory = CurrentDisplayableFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            currentDisplayableFactory.clearRunnable_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            end_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.SET_RUNNING, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func end2_0():
    pass

func end_0():
    while true:
        super.end_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.musicManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.stop_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        cleanupManager_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.specialAnimation_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>Canvas.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        GDGameGlobals.getInstance_0().reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.END)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.END, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends Paintable:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        self.specialAnimation = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimation.getInstance_0()
        return self
    var specialAnimation = null
    
    func paint_1(graphics):
        self.specialAnimation.paintXY_3(graphics, 0, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func paintThreed_1(graphics):
        self.specialAnimation.paintThreedXYZ_4(graphics, 0, 0, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
