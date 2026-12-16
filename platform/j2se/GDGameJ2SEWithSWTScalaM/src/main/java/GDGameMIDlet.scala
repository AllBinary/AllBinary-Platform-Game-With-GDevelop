/* Generated Code Do Not Modify */

import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.allbinary.data.resource.ResourceUtil
import _root_.org.allbinary.game.canvas.GDGameSoftwareInfo
import _root_.org.allbinary.game.configuration.GameConfigurationCentral
import _root_.org.allbinary.game.configuration.feature.Features
import _root_.org.allbinary.game.configuration.feature.GameFeatureFactory
import _root_.org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import _root_.org.allbinary.game.configuration.feature.InputFeatureFactory
import _root_.org.allbinary.game.configuration.feature.SensorFeatureFactory
import _root_.org.allbinary.input.motion.AllMotionRecognizer
import _root_.org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
import _root_.org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener
import _root_.org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory
import _root_.org.allbinary.logic.math.SmallIntegerSingletonFactory
import _root_.org.allbinary.media.audio.EarlySoundsFactory
import _root_.org.allbinary.media.audio.Sounds
import _root_.org.allbinary.game.init.DefaultGameInitializationListener
import _root_.org.allbinary.input.motion.gesture.observer.GameMotionGestureListener
import _root_.org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory
import _root_.org.allbinary.media.audio.GDGameSoundsFactory
import _root_.org.microemu.app.MidletJOGLInterface

class GDGameMIDlet() extends _root_.org.allbinary.game.GDGameMIDlet(GDGameClientInformationInterfaceFactory.getFactoryInstance()) with MidletJOGLInterface {

    private val DEVICE_ID : Int = 0

    private val motionRecognizer : AllMotionRecognizer = new AllMotionRecognizer()

    //public void mouseEntered(MouseEvent mouseEvent)
    {
    }

    //public void mouseExited(MouseEvent mouseEvent)
    {
    }

    private var dragged : Boolean = false

    //Constructor
    {
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance())
        val motionGesturesHandler : BasicMotionGesturesHandler = this.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler()
        motionGesturesHandler.addListenerInterface(new GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance()))
        motionGesturesHandler.addListenerInterface(new GDGameMotionGestureListener())
        new DefaultGameInitializationListener()
    }

    override def init() : Unit = {
        try {
            val logUtil : LogUtil = LogUtil.getInstance()
            logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT)
            ResourceUtil.getInstance().setClassLoader(this.getClass().getClassLoader())
            val features : Features = Features.getInstance()
            val gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance()
            val inputFeatureFactory : InputFeatureFactory = InputFeatureFactory.getInstance()
            val graphicsFeatureFactory : GraphicsFeatureFactory = GraphicsFeatureFactory.getInstance()
            val sensorFeatureFactory : SensorFeatureFactory = SensorFeatureFactory.getInstance()
            features.removeDefault(sensorFeatureFactory.ORIENTATION_SENSORS)
            features.addDefault(sensorFeatureFactory.NO_ORIENTATION)
            features.addDefault(graphicsFeatureFactory.IMAGE_GRAPHICS)
            //features.addDefault(gameFeatureFactory.VECTOR_GRAPHICS);
            features.addDefault(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS)
            //features.addDefault(gameFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS);
            features.addDefault(gameFeatureFactory.HEALTH_BARS)
            features.addDefault(gameFeatureFactory.DAMAGE_FLOATERS)
            features.addDefault(gameFeatureFactory.DROPPED_ITEMS)
            features.addDefault(gameFeatureFactory.SOUND)
            features.addDefault(inputFeatureFactory.MULTI_KEY_PRESS)
            //features.addDefault(inputFeatureFactory.SINGLE_KEY_PRESS);
            features.addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES)
            val gameConfigurationCentral : GameConfigurationCentral = GameConfigurationCentral.getInstance()
            val smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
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
        } catch {
            case e : Exception => {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            }
        }
    }

    override def stopAll() : Unit = {
        try {
            new Sounds(EarlySoundsFactory.getInstance()).stopAll()
            new Sounds(GDGameSoundsFactory.getInstance()).stopAll()
        } catch {
            case e : Exception => {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "stopAll", e)
            }
        }
    }

    //public void mouseClicked(MouseEvent mouseEvent)
    override def mouseClicked(x : Int, y : Int, button : Int) : Unit = {
    }

    //public void mousePressed(MouseEvent mouseEvent)
    override def mousePressed(x : Int, y : Int, button : Int) : Unit = {
        try {
            //logUtil.put(commonStrings.START + button, this, "mousePressed");
            this.motionRecognizer.processStartMotionEvent(x, y, this.DEVICE_ID, button)
        } catch {
            case e : Exception => {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "mousePressed", e)
            }
        }
    }

    //public void mouseReleased(MouseEvent mouseEvent)
    override def mouseReleased(x : Int, y : Int, button : Int) : Unit = {
        try {
            //logUtil.put(commonStrings.START + button, this, "mouseReleased");
            this.dragged = false
            this.motionRecognizer.processEndMotionEvent(x, y, this.DEVICE_ID, button)
        } catch {
            case e : Exception => {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseReleased", e)
            }
        }
    }

    //public void mouseMoved(MouseEvent mouseEvent)
    override def mouseMoved(x : Int, y : Int, button : Int) : Unit = {
        try {
            //logUtil.putF(commonStrings.START, this, "mouseMoved");
            if (this.dragged) {
                this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button)
            } else {
                this.motionRecognizer.processMovedMotionEvent(x, y, this.DEVICE_ID, button)
            }
        } catch {
            case e : Exception => {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e)
            }
        }
    }

    //public void mouseDragged(MouseEvent mouseEvent)
    override def mouseDragged(x : Int, y : Int, button : Int) : Unit = {
        try {
            //logUtil.putF(commonStrings.START, this, "mouseDragged");
            this.dragged = true
            this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button)
        } catch {
            case e : Exception => {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseDragged", e)
            }
        }
    }

    //public void mouseWheelMoved(MouseWheelEvent mouseEvent)
    override def mouseWheelMoved(x : Int, y : Int, button : Int) : Unit = {
        try {
            //logUtil.putF(commonStrings.START, this, "mouseWheelMoved");
            this.motionRecognizer.processScrolledMotionEvent(x, y, this.DEVICE_ID, button)
        } catch {
            case e : Exception => {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseWheelMoved", e)
            }
        }
    }

}

object GDGameMIDlet {
}


