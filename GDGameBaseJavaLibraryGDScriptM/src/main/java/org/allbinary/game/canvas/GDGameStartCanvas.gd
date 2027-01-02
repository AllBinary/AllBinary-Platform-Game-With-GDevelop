# Generated Code Do Not Modify
# package org.allbinary.game.canvas
class_name GDGameStartCanvas
extends DemoCanvas

const jinterfaces_GDGameStartCanvas = " "
const jclassname_GDGameStartCanvas = "org.allbinary.game.canvas.GDGameStartCanvas"
var WAIT_pGDGameStartCanvas = 0

func jfields_GDGameStartCanvas():
    self.WAIT_pGDGameStartCanvas = ((((((int(GameSpeed.getInstance_0().getDelay_0() * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >> (1 & 31)))
    return self

func jinit_GDGameStartCanvas_2(abeClientInformation, commandListener):
    var jcN144437 = GDGameSoftwareInfo.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN144416 = BasicHighScoresFactory.new().jinit_BasicHighScoresFactory_2(abeClientInformation, jcN144437)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN144455 = NullPaintable.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN144471 = NullInitUpdatePaintable.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN144487 = GDGameStaticInitializerFactory.new().jinit_GDGameStaticInitializerFactory_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    super.jinit_DemoCanvas_7(abeClientInformation, commandListener, jcN144416, jcN144455, jcN144471, jcN144487, false)
    self.jfields_GDGameStartCanvas()
    if jexc_pending[0] and JThrowable.pending != null: return self
    setWait_1(self.WAIT_pGDGameStartCanvas)
    if jexc_pending[0] and JThrowable.pending != null: return self
    var jcN144557 = AllBinaryGameLayerManager.getNullInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return self
    GD0SpecialAnimation.getInstance_2(self, jcN144557)
    if jexc_pending[0] and JThrowable.pending != null: return self
    return self

func initPostPaint_0():
    var jcN144701 = getMenuForm_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN144688 = FormPaintable.new().jinit_FormPaintable_1(jcN144701)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN144675 = GDGameMenuPaintable.new().jinit_GDGameMenuPaintable_1(jcN144688)
    if jexc_pending[0] and JThrowable.pending != null: return
    setBasicGameDemoPaintable_1(jcN144675)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN144734 = GD0SpecialAnimation.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    setSpecialAnimationInterface_1(jcN144734)
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN144775 = ColorFillPaintableFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN144800 = BasicColorFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return
    var jcN144768 = jcN144775.getInstance_2(jcN144800.RED, false)
    if jexc_pending[0] and JThrowable.pending != null: return
    setDefaultPaintableInterface_1(jcN144768)
    if jexc_pending[0] and JThrowable.pending != null: return

func getNextRandom_0():
    PreLogUtil.put_3("******************Demo Next Random Is Always 1", self, "getNextRandom")
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return 1

func createGameLayerManager_1(randomValue):
    var jcN144987 = GameTypeFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN145027 = PlayerTypesFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var gameInfo = GameInfo.new().jinit_GameInfo_5(jcN144987.BOT, GameMode.jget_SERVER(), jcN145027.PLAYER_TYPE_ONE, GDGameLayerManager.jget_MAX_LEVEL(), randomValue)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return GDGameLayerManager.new().jinit_GDGameLayerManager_3(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo)
func createGameLayerManager_1_int(randomValue):
    return createGameLayerManager_1(randomValue)

func createRunnable_1(randomValue):
    var jcN145318 = getNextRandom_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN145306 = createGameLayerManager_1(jcN145318)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return GDGameGameCanvas.new().jinit_GDGameGameCanvas_3(self.abeClientInformation, NullCommandListener.jget_NULL_COMMAND_LISTENER(), jcN145306)
func createRunnable_1_int(randomValue):
    return createRunnable_1(randomValue)

