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
    super.jinit_DemoCanvas_7(abeClientInformation, commandListener, BasicHighScoresFactory.new().jinit_BasicHighScoresFactory_2(abeClientInformation, GDGameSoftwareInfo.getInstance_0()), NullPaintable.getInstance_0(), NullInitUpdatePaintable.getInstance_0(), GDGameStaticInitializerFactory.new().jinit_GDGameStaticInitializerFactory_0(), false)
    self.jfields_GDGameStartCanvas()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setWait_1(self.WAIT_pGDGameStartCanvas)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    GD0SpecialAnimation.getInstance_2(self, AllBinaryGameLayerManager.getNullInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initPostPaint_0():
    setBasicGameDemoPaintable_1(GDGameMenuPaintable.new().jinit_GDGameMenuPaintable_1(FormPaintable.new().jinit_FormPaintable_1(getMenuForm_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setSpecialAnimationInterface_1(GD0SpecialAnimation.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setDefaultPaintableInterface_1(ColorFillPaintableFactory.getInstance_0().getInstance_2(BasicColorFactory.getInstance_0().RED, false))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getNextRandom_0():
    PreLogUtil.put_3("******************Demo Next Random Is Always 1", self, "getNextRandom")
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return 1

func createGameLayerManager_1(randomValue):
    var gameInfo = GameInfo.new().jinit_GameInfo_5(GameTypeFactory.getInstance_0().BOT, GameMode.jget_SERVER(), PlayerTypesFactory.getInstance_0().PLAYER_TYPE_ONE, GDGameLayerManager.jget_MAX_LEVEL(), randomValue)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GDGameLayerManager.new().jinit_GDGameLayerManager_3(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo)

func createRunnable_1(randomValue):
    return GDGameGameCanvas.new().jinit_GDGameGameCanvas_3(self.abeClientInformation, NullCommandListener.jget_NULL_COMMAND_LISTENER(), createGameLayerManager_1(getNextRandom_0()))

