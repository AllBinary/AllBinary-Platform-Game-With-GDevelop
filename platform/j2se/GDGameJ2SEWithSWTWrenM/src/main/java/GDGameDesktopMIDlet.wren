// Generated Code Do Not Modify

import "./allbinary_java" for JObject, JException, JR, Exception

import "./org/allbinary/game/GDGameMIDlet" for GDGameMIDlet
class GDGameDesktopMIDlet is GDGameMIDlet {
  javaClassName { "GDGameDesktopMIDlet" }

  DEVICE_ID { _DEVICE_ID }
  DEVICE_ID=(value) { _DEVICE_ID = value }
  motionRecognizer { _motionRecognizer }
  motionRecognizer=(value) { _motionRecognizer = value }
  dragged { _dragged }
  dragged=(value) { _dragged = value }

  initZeroes_GDGameDesktopMIDlet() {
    _DEVICE_ID = 0
    _motionRecognizer = null
    _dragged = false
  }
  initFields_GDGameDesktopMIDlet() {
        _DEVICE_ID = 0
        _motionRecognizer = AllMotionRecognizer.new()
        _dragged = false
    instanceInit()
    instanceInit2()
  }
    
    construct new() {
    initZeroes_GDGameDesktopMIDlet()
        super(GDGameClientInformationInterfaceFactory.getFactoryInstance())
        initFields_GDGameDesktopMIDlet()
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance())
        var motionGesturesHandler = _motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler()
        motionGesturesHandler.addListenerInterface(GameMotionGestureListener.new(MotionGestureReceiveInterfaceFactory.getInstance()))
        motionGesturesHandler.addListenerInterface(GDGameMotionGestureListener.new())
        DefaultGameInitializationListener.new()
    }
    

    init() {
        var jerror0 = Fiber.new {
            var logUtil = LogUtil.getInstance()
            logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT)
            ResourceUtil.getInstance().setClassLoader(JR.systemLoader)
            var features = Features.getInstance()
            var gameFeatureFactory = GameFeatureFactory.getInstance()
            var inputFeatureFactory = InputFeatureFactory.getInstance()
            var graphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
            var sensorFeatureFactory = SensorFeatureFactory.getInstance()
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
            var gameConfigurationCentral = GameConfigurationCentral.getInstance()
            var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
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
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
    

    stopAll() {
        var jerror1 = Fiber.new {
            Sounds.new(EarlySoundsFactory.getInstance()).stopAll()
            Sounds.new(GDGameSoundsFactory.getInstance()).stopAll()
        }.try()
        if (jerror1 != null) {
            var e = JR.caught(jerror1)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stopAll", e)
        }
    }
    

    mouseClicked(x, y, button) {
    }
    

    mousePressed(x, y, button) {
        var jerror2 = Fiber.new {
            _motionRecognizer.processStartMotionEvent(x, y, _DEVICE_ID, button)
        }.try()
        if (jerror2 != null) {
            var e = JR.caught(jerror2)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mousePressed", e)
        }
    }
    

    mouseReleased(x, y, button) {
        var jerror3 = Fiber.new {
            _dragged = false
            _motionRecognizer.processEndMotionEvent(x, y, _DEVICE_ID, button)
        }.try()
        if (jerror3 != null) {
            var e = JR.caught(jerror3)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseReleased", e)
        }
    }
    

    instanceInit() {
    }
    

    instanceInit2() {
    }
    

    mouseMoved(x, y, button) {
        var jerror4 = Fiber.new {
            if (_dragged) {
                _motionRecognizer.processDraggedMotionEvent(x, y, _DEVICE_ID, button)
            } else {
                _motionRecognizer.processMovedMotionEvent(x, y, _DEVICE_ID, button)
            }
        }.try()
        if (jerror4 != null) {
            var e = JR.caught(jerror4)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e)
        }
    }
    

    mouseDragged(x, y, button) {
        var jerror5 = Fiber.new {
            _dragged = true
            _motionRecognizer.processDraggedMotionEvent(x, y, _DEVICE_ID, button)
        }.try()
        if (jerror5 != null) {
            var e = JR.caught(jerror5)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseDragged", e)
        }
    }
    

    mouseWheelMoved(x, y, button) {
        var jerror6 = Fiber.new {
            _motionRecognizer.processScrolledMotionEvent(x, y, _DEVICE_ID, button)
        }.try()
        if (jerror6 != null) {
            var e = JR.caught(jerror6)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseWheelMoved", e)
        }
    }
}

import "./org/allbinary/logic/communication/log/LogUtil" for LogUtil
import "./org/allbinary/data/resource/ResourceUtil" for ResourceUtil
import "./org/allbinary/game/canvas/GDGameSoftwareInfo" for GDGameSoftwareInfo
import "./org/allbinary/game/configuration/GameConfigurationCentral" for GameConfigurationCentral
import "./org/allbinary/game/configuration/feature/Features" for Features
import "./org/allbinary/game/configuration/feature/GameFeatureFactory" for GameFeatureFactory
import "./org/allbinary/game/configuration/feature/GraphicsFeatureFactory" for GraphicsFeatureFactory
import "./org/allbinary/game/configuration/feature/InputFeatureFactory" for InputFeatureFactory
import "./org/allbinary/game/configuration/feature/SensorFeatureFactory" for SensorFeatureFactory
import "./org/allbinary/input/motion/AllMotionRecognizer" for AllMotionRecognizer
import "./org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener" for GDGameMotionGestureListener
import "./org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory" for MotionGestureReceiveInterfaceFactory
import "./org/allbinary/logic/math/SmallIntegerSingletonFactory" for SmallIntegerSingletonFactory
import "./org/allbinary/media/audio/EarlySoundsFactory" for EarlySoundsFactory
import "./org/allbinary/media/audio/Sounds" for Sounds
import "./org/allbinary/game/init/DefaultGameInitializationListener" for DefaultGameInitializationListener
import "./org/allbinary/input/motion/gesture/observer/GameMotionGestureListener" for GameMotionGestureListener
import "./org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory" for GDGameClientInformationInterfaceFactory
import "./org/allbinary/media/audio/GDGameSoundsFactory" for GDGameSoundsFactory


