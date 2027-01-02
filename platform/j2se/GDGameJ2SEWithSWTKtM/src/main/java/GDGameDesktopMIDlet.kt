
/* Generated Code Do Not Modify */
import org.allbinary.input.motion.AllMotionRecognizer
import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
import org.allbinary.logic.system.security.licensing.ClientInformation
import org.allbinary.logic.system.security.licensing.ClientInformationFactory
import org.allbinary.string.CommonStrings
import org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface
import org.allbinary.game.init.DefaultGameInitializationListener
import org.allbinary.media.audio.EarlySoundsFactory
import org.allbinary.logic.util.event.EventListenerInterface
import org.allbinary.game.configuration.feature.Feature
import org.allbinary.game.configuration.feature.Features
import org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory
import org.allbinary.game.GDGameMIDlet
import org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener
import org.allbinary.game.canvas.GDGameSoftwareInfo
import org.allbinary.media.audio.GDGameSoundsFactory
import org.allbinary.game.configuration.GameConfiguration
import org.allbinary.game.configuration.GameConfigurationCentral
import org.allbinary.game.configuration.feature.GameFeature
import org.allbinary.game.configuration.feature.GameFeatureFactory
import org.allbinary.input.motion.gesture.observer.GameMotionGestureListener
import org.allbinary.game.configuration.feature.GraphicsFeature
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import org.allbinary.game.configuration.feature.InputFeature
import org.allbinary.game.configuration.feature.InputFeatureFactory
import org.allbinary.logic.communication.log.LogUtil
import org.microemu.app.MidletJOGLInterface
import org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory
import org.allbinary.input.motion.gesture.MotionGestureRecognizer
import org.allbinary.data.resource.ResourceUtil
import org.allbinary.game.configuration.feature.SensorFeature
import org.allbinary.game.configuration.feature.SensorFeatureFactory
import org.allbinary.logic.math.SmallIntegerSingletonFactory
import org.allbinary.media.audio.Sounds
import org.allbinary.media.audio.SoundsFactoryInterface

open class GDGameDesktopMIDlet : GDGameMIDlet, MidletJOGLInterface {
    private val DEVICE_ID: Int = 0

    private val motionRecognizer: AllMotionRecognizer = AllMotionRecognizer()

    constructor() : super(GDGameClientInformationInterfaceFactory.getFactoryInstance()) {
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance())
        val motionGesturesHandler: BasicMotionGesturesHandler = this.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler()
        motionGesturesHandler.addListenerInterface(GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance()))
        motionGesturesHandler.addListenerInterface(GDGameMotionGestureListener())
        DefaultGameInitializationListener()
    }

    public override fun init() {
        try {
            val logUtil: LogUtil = LogUtil.getInstance()
            logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT)
            ResourceUtil.getInstance().setClassLoader((this as java.lang.Object).getClass().getClassLoader()!!)
            val features: Features = Features.getInstance()
            val gameFeatureFactory: GameFeatureFactory = GameFeatureFactory.getInstance()
            val inputFeatureFactory: InputFeatureFactory = InputFeatureFactory.getInstance()
            val graphicsFeatureFactory: GraphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
            val sensorFeatureFactory: SensorFeatureFactory = SensorFeatureFactory.getInstance()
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
            val gameConfigurationCentral: GameConfigurationCentral = GameConfigurationCentral.getInstance()
            val smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
            gameConfigurationCentral.VIBRATION.setDefaultValue(smallIntegerSingletonFactory.getAt(0) as Int as java.lang.Integer)
            gameConfigurationCentral.VIBRATION.setDefault()
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefaultValue(smallIntegerSingletonFactory.getAt(4) as Int as java.lang.Integer)
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefault()
            gameConfigurationCentral.SPEED.setDefaultValue(smallIntegerSingletonFactory.getAt(9) as Int as java.lang.Integer)
            gameConfigurationCentral.SPEED.setDefault()
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefaultValue(smallIntegerSingletonFactory.getAt(0) as Int as java.lang.Integer)
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefault()
            gameConfigurationCentral.SCALE.setDefaultValue(smallIntegerSingletonFactory.getAt(3) as Int as java.lang.Integer)
            gameConfigurationCentral.SCALE.setDefault()
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        }
    }

    public override fun stopAll() {
        try {
            Sounds(EarlySoundsFactory.getInstance()).stopAll()
            Sounds(GDGameSoundsFactory.getInstance()).stopAll()
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stopAll", e)
        }
    }

    public override fun mouseClicked(x: Int, y: Int, button: Int) {
    }

    public override fun mousePressed(x: Int, y: Int, button: Int) {
        try {
            this.motionRecognizer.processStartMotionEvent(x, y, this.DEVICE_ID, button)
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mousePressed", e)
        }
    }

    public override fun mouseReleased(x: Int, y: Int, button: Int) {
        try {
            this.dragged = false
            this.motionRecognizer.processEndMotionEvent(x, y, this.DEVICE_ID, button)
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseReleased", e)
        }
    }

    init {
    }

    init {
    }

    public override fun mouseMoved(x: Int, y: Int, button: Int) {
        try {
            if (this.dragged) {
                this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button)
            } else {
                this.motionRecognizer.processMovedMotionEvent(x, y, this.DEVICE_ID, button)
            }
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e)
        }
    }

    private var dragged: Boolean = false

    public override fun mouseDragged(x: Int, y: Int, button: Int) {
        try {
            this.dragged = true
            this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button)
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseDragged", e)
        }
    }

    public override fun mouseWheelMoved(x: Int, y: Int, button: Int) {
        try {
            this.motionRecognizer.processScrolledMotionEvent(x, y, this.DEVICE_ID, button)
        } catch (e: Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseWheelMoved", e)
        }
    }

}


