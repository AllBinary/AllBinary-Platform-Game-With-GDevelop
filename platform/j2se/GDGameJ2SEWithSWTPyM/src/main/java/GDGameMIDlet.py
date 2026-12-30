# Generated Code Do Not Modify

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_bases
from org.microemu.app.MidletJOGLInterface import MidletJOGLInterface
from org.allbinary.game.GDGameMIDlet import GDGameMIDlet as org_allbinary_game_GDGameMIDlet


@java_inherited_overloads
class GDGameMIDlet(*java_bases(org_allbinary_game_GDGameMIDlet, MidletJOGLInterface)):
    def _java_defaults(self):
        vars(self).setdefault("DEVICE_ID", 0)
        vars(self).setdefault("motionRecognizer", None)
        vars(self).setdefault("dragged", False)

    def _init_fields(self) -> None:
        from org.allbinary.input.motion.AllMotionRecognizer import AllMotionRecognizer
        self.DEVICE_ID: int = 0
        self.motionRecognizer: AllMotionRecognizer = AllMotionRecognizer()
        self.dragged: bool = False
    

    def __init__(self) -> None:
        __class__._java_defaults(self)
        from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
        from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
        from org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener import GDGameMotionGestureListener
        from org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory import MotionGestureReceiveInterfaceFactory
        from org.allbinary.game.init.DefaultGameInitializationListener import DefaultGameInitializationListener
        from org.allbinary.input.motion.gesture.observer.GameMotionGestureListener import GameMotionGestureListener
        from org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory import GDGameClientInformationInterfaceFactory
        super().__init__(GDGameClientInformationInterfaceFactory.getFactoryInstance())
        __class__._init_fields(self)
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance())
        motionGesturesHandler: BasicMotionGesturesHandler = self.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler()
        motionGesturesHandler.addListenerInterface(GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance()))
        motionGesturesHandler.addListenerInterface(GDGameMotionGestureListener())
        DefaultGameInitializationListener()
    

    def init(self) -> None:
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.data.resource.ResourceUtil import ResourceUtil
        from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
        from org.allbinary.game.configuration.feature.Features import Features
        from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
        from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
        from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
        from org.allbinary.game.configuration.feature.SensorFeatureFactory import SensorFeatureFactory
        from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
        try:
            logUtil: LogUtil = LogUtil.getInstance()
            logUtil.putF(self.commonStrings.START, self, self.commonStrings.INIT)
            ResourceUtil.getInstance().setClassLoader(__import__("java.lang.ClassLoader", fromlist=["ClassLoader"]).ClassLoader.getSystemClassLoader())
            features: Features = Features.getInstance()
            gameFeatureFactory: GameFeatureFactory = GameFeatureFactory.getInstance()
            inputFeatureFactory: InputFeatureFactory = InputFeatureFactory.getInstance()
            graphicsFeatureFactory: GraphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
            sensorFeatureFactory: SensorFeatureFactory = SensorFeatureFactory.getInstance()
            features.removeDefault(sensorFeatureFactory.ORIENTATION_SENSORS)
            features.addDefault(sensorFeatureFactory.NO_ORIENTATION)
            features.addDefault(graphicsFeatureFactory.IMAGE_GRAPHICS)
            features.addDefault(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
            features.addDefault(gameFeatureFactory.HEALTH_BARS)
            features.addDefault(gameFeatureFactory.DAMAGE_FLOATERS)
            features.addDefault(gameFeatureFactory.DROPPED_ITEMS)
            features.addDefault(gameFeatureFactory.SOUND)
            features.addDefault(inputFeatureFactory.MULTI_KEY_PRESS)
            features.addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
            gameConfigurationCentral: GameConfigurationCentral = GameConfigurationCentral.getInstance()
            smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
            gameConfigurationCentral.VIBRATION.setDefaultValue(smallIntegerSingletonFactory.getAt(0))
            gameConfigurationCentral.VIBRATION.setDefault()
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefaultValue(smallIntegerSingletonFactory.getAt(4))
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefault()
            gameConfigurationCentral.SPEED.setDefaultValue(smallIntegerSingletonFactory.getAt(9))
            gameConfigurationCentral.SPEED.setDefault()
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefaultValue(smallIntegerSingletonFactory.getAt(0))
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefault()
            gameConfigurationCentral.SCALE.setDefaultValue(smallIntegerSingletonFactory.getAt(3))
            gameConfigurationCentral.SCALE.setDefault()
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
    

    def stopAll(self) -> None:
        from org.allbinary.media.audio.EarlySoundsFactory import EarlySoundsFactory
        from org.allbinary.media.audio.Sounds import Sounds
        from org.allbinary.media.audio.GDGameSoundsFactory import GDGameSoundsFactory
        try:
            Sounds(EarlySoundsFactory.getInstance()).stopAll()
            Sounds(GDGameSoundsFactory.getInstance()).stopAll()
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "stopAll", e)
    

    def mouseClicked(self, x: int, y: int, button: int) -> None:
        pass
    

    def mousePressed(self, x: int, y: int, button: int) -> None:
        try:
            self.motionRecognizer.processStartMotionEvent(x, y, self.DEVICE_ID, button)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "mousePressed", e)
    

    def mouseReleased(self, x: int, y: int, button: int) -> None:
        try:
            self.dragged = False
            self.motionRecognizer.processEndMotionEvent(x, y, self.DEVICE_ID, button)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "mouseReleased", e)
    

    # Java instance initializer: call this from __init__
    def _instance_init(self) -> None:
        pass
    

    # Java instance initializer: call this from __init__
    def _instance_init(self) -> None:
        pass
    

    def mouseMoved(self, x: int, y: int, button: int) -> None:
        try:
            if self.dragged:
                self.motionRecognizer.processDraggedMotionEvent(x, y, self.DEVICE_ID, button)
            else:
                self.motionRecognizer.processMovedMotionEvent(x, y, self.DEVICE_ID, button)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "mouseMoved", e)
    

    def mouseDragged(self, x: int, y: int, button: int) -> None:
        try:
            self.dragged = True
            self.motionRecognizer.processDraggedMotionEvent(x, y, self.DEVICE_ID, button)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "mouseDragged", e)
    

    def mouseWheelMoved(self, x: int, y: int, button: int) -> None:
        try:
            self.motionRecognizer.processScrolledMotionEvent(x, y, self.DEVICE_ID, button)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, "mouseWheelMoved", e)
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.data.resource.ResourceUtil import ResourceUtil
# from org.allbinary.game.canvas.GDGameSoftwareInfo import GDGameSoftwareInfo
# from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
# from org.allbinary.game.configuration.feature.Features import Features
# from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
# from org.allbinary.game.configuration.feature.GraphicsFeatureFactory import GraphicsFeatureFactory
# from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
# from org.allbinary.game.configuration.feature.SensorFeatureFactory import SensorFeatureFactory
# from org.allbinary.input.motion.AllMotionRecognizer import AllMotionRecognizer
# from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
# from org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener import GDGameMotionGestureListener
# from org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory import MotionGestureReceiveInterfaceFactory
# from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
# from org.allbinary.media.audio.EarlySoundsFactory import EarlySoundsFactory
# from org.allbinary.media.audio.Sounds import Sounds
# from org.allbinary.game.init.DefaultGameInitializationListener import DefaultGameInitializationListener
# from org.allbinary.input.motion.gesture.observer.GameMotionGestureListener import GameMotionGestureListener
# from org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory import GDGameClientInformationInterfaceFactory
# from org.allbinary.media.audio.GDGameSoundsFactory import GDGameSoundsFactory


