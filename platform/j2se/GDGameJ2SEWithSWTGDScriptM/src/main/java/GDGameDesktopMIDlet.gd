# Generated Code Do Not Modify
class_name GDGameDesktopMIDlet
extends GDGameMIDlet

const jinterfaces_GDGameDesktopMIDlet = " MidletJOGLInterface "
const jclassname_GDGameDesktopMIDlet = "GDGameDesktopMIDlet"
var DEVICE_ID_GDGameDesktopMIDlet = 0
var motionRecognizer_GDGameDesktopMIDlet = null
var dragged_GDGameDesktopMIDlet = false

func jfields_GDGameDesktopMIDlet():
    self.motionRecognizer_GDGameDesktopMIDlet = AllMotionRecognizer.new().jinit_AllMotionRecognizer_0()
    self.jinstanceinit0()
    self.jinstanceinit1()
    return self

func jinit_GDGameDesktopMIDlet_0():
    super.jinit_GDGameMIDlet_1(GDGameClientInformationInterfaceFactory.getFactoryInstance_0())
    self.jfields_GDGameDesktopMIDlet()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    GDGameSoftwareInfo.setTempClientInformation_1(GDGameClientInformationInterfaceFactory.getFactoryInstance_0().getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var motionGesturesHandler = self.motionRecognizer_GDGameDesktopMIDlet.getMotionGestureRecognizer_0().getMotionGesturesHandler_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    motionGesturesHandler.addListenerInterface_1(GameMotionGestureListener.new().jinit_GameMotionGestureListener_1(MotionGestureReceiveInterfaceFactory.getInstance_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    motionGesturesHandler.addListenerInterface_1(GDGameMotionGestureListener.new().jinit_GDGameMotionGestureListener_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    DefaultGameInitializationListener.new().jinit_DefaultGameInitializationListener_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    while true:
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.INIT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ResourceUtil.getInstance_0().setClassLoader_1(getClass_0().getClassLoader_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var features = Features.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var gameFeatureFactory = GameFeatureFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputFeatureFactory = InputFeatureFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var graphicsFeatureFactory = GraphicsFeatureFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var sensorFeatureFactory = SensorFeatureFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        features.removeDefault_1(sensorFeatureFactory.ORIENTATION_SENSORS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        features.addDefault_1(sensorFeatureFactory.NO_ORIENTATION)
        if JThrowable.any_pending and JThrowable.pending != null: break
        features.addDefault_1(graphicsFeatureFactory.IMAGE_GRAPHICS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        features.addDefault_1(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        features.addDefault_1(gameFeatureFactory.HEALTH_BARS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        features.addDefault_1(gameFeatureFactory.DAMAGE_FLOATERS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        features.addDefault_1(gameFeatureFactory.DROPPED_ITEMS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        features.addDefault_1(gameFeatureFactory.SOUND)
        if JThrowable.any_pending and JThrowable.pending != null: break
        features.addDefault_1(inputFeatureFactory.MULTI_KEY_PRESS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        features.addDefault_1(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var gameConfigurationCentral = GameConfigurationCentral.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        gameConfigurationCentral.VIBRATION.setDefaultValue_1(smallIntegerSingletonFactory.getAt_1(0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        gameConfigurationCentral.VIBRATION.setDefault_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefaultValue_1(smallIntegerSingletonFactory.getAt_1(4))
        if JThrowable.any_pending and JThrowable.pending != null: break
        gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefault_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        gameConfigurationCentral.SPEED.setDefaultValue_1(smallIntegerSingletonFactory.getAt_1(9))
        if JThrowable.any_pending and JThrowable.pending != null: break
        gameConfigurationCentral.SPEED.setDefault_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefaultValue_1(smallIntegerSingletonFactory.getAt_1(0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefault_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        gameConfigurationCentral.SCALE.setDefaultValue_1(smallIntegerSingletonFactory.getAt_1(3))
        if JThrowable.any_pending and JThrowable.pending != null: break
        gameConfigurationCentral.SCALE.setDefault_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func stopAll_0():
    while true:
        Sounds.new().jinit_Sounds_1(EarlySoundsFactory.getInstance_0()).stopAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        Sounds.new().jinit_Sounds_1(GDGameSoundsFactory.getInstance_0()).stopAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "stopAll", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseClicked_3(x, y, button):
    pass

func mousePressed_3(x, y, button):
    while true:
        self.motionRecognizer_GDGameDesktopMIDlet.processStartMotionEvent_4(x, y, self.DEVICE_ID_GDGameDesktopMIDlet, button)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "mousePressed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseReleased_3(x, y, button):
    while true:
        self.dragged_GDGameDesktopMIDlet = false
        self.motionRecognizer_GDGameDesktopMIDlet.processEndMotionEvent_4(x, y, self.DEVICE_ID_GDGameDesktopMIDlet, button)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "mouseReleased", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinstanceinit0():
    pass

func jinstanceinit1():
    pass

func mouseMoved_3(x, y, button):
    while true:
        if self.dragged_GDGameDesktopMIDlet:
            self.motionRecognizer_GDGameDesktopMIDlet.processDraggedMotionEvent_4(x, y, self.DEVICE_ID_GDGameDesktopMIDlet, button)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.motionRecognizer_GDGameDesktopMIDlet.processMovedMotionEvent_4(x, y, self.DEVICE_ID_GDGameDesktopMIDlet, button)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "mouseMoved", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseDragged_3(x, y, button):
    while true:
        self.dragged_GDGameDesktopMIDlet = true
        self.motionRecognizer_GDGameDesktopMIDlet.processDraggedMotionEvent_4(x, y, self.DEVICE_ID_GDGameDesktopMIDlet, button)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "mouseDragged", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseWheelMoved_3(x, y, button):
    while true:
        self.motionRecognizer_GDGameDesktopMIDlet.processScrolledMotionEvent_4(x, y, self.DEVICE_ID_GDGameDesktopMIDlet, button)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "mouseWheelMoved", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

