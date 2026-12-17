# Generated Code Do Not Modify
# package org.allbinary.game
class_name StartRunnable
extends JObject

const jinterfaces_StartRunnable = " Runnable "
const jclassname_StartRunnable = "org.allbinary.game.StartRunnable"
var logUtil = null
var commonStrings_pStartRunnable = null
var demoGameMidlet_pStartRunnable = null
var startDemoGameMidletEvent_pStartRunnable = null

func jfields_StartRunnable():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings_pStartRunnable = CommonStrings.getInstance_0()
    return self

func jinit_StartRunnable_1(demoGameMidlet):
    super.jinit_JObject_0()
    self.jfields_StartRunnable()
    self.demoGameMidlet_pStartRunnable = demoGameMidlet
    self.startDemoGameMidletEvent_pStartRunnable = DemoGameMidletEvent.new().jinit_DemoGameMidletEvent_2(self.demoGameMidlet_pStartRunnable, DemoGameMidletStateFactory.getInstance_0().START_DEMO)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func run_0():
    while true:
        self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START_LABEL) + J.jstrs("GameCanvasRunnableInterface")), self, self.commonStrings_pStartRunnable.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.demoGameMidlet_pStartRunnable.commandAction_2(MyCommandsFactory.getInstance_0().SET_DISPLAYABLE, ProgressCanvasFactory.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.demoGameMidlet_pStartRunnable.setGameCanvasRunnableInterface_1(self.demoGameMidlet_pStartRunnable.createDemoGameCanvasRunnableInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.demoGameMidlet_pStartRunnable.demoSetup_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        DemoGameMidletEventHandler.getInstance_0().fireEvent_1(self.startDemoGameMidletEvent_pStartRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.demoGameMidlet_pStartRunnable.startGameCanvasRunnableInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.demoGameMidlet_pStartRunnable.postDemoSetup_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings_pStartRunnable.END_RUNNABLE, self, self.commonStrings_pStartRunnable.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings_pStartRunnable.EXCEPTION, self, self.commonStrings_pStartRunnable.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

