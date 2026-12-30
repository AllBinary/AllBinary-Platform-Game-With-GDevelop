// Generated Code Do Not Modify
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.data.resource.ResourceUtil;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.configuration.GameConfigurationCentral;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.configuration.feature.InputFeatureFactory;
import org.allbinary.game.configuration.feature.SensorFeatureFactory;
import org.allbinary.input.motion.AllMotionRecognizer;
import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.audio.EarlySoundsFactory;
import org.allbinary.media.audio.Sounds;
import org.allbinary.game.init.DefaultGameInitializationListener;
import org.allbinary.input.motion.gesture.observer.GameMotionGestureListener;
import org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory;
import org.allbinary.media.audio.GDGameSoundsFactory;
import org.microemu.app.MidletJOGLInterface;

class GDGameMIDlet extends org.allbinary.game.GDGameMIDlet implements MidletJOGLInterface {
    private final DEVICE_ID : Int = 0;
    private final motionRecognizer : AllMotionRecognizer;
    public function new() {
        super(GDGameClientInformationInterfaceFactory.getFactoryInstance());
        this.motionRecognizer = new AllMotionRecognizer();
        this.dragged = false;
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstanceFor());
        final motionGesturesHandler : BasicMotionGesturesHandler = this.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler();
        motionGesturesHandler.addListenerInterface(new GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance()));
        motionGesturesHandler.addListenerInterface(new GDGameMotionGestureListener());
        new DefaultGameInitializationListener();
    }

    public override function init() : Void {
        try {
            final logUtil : LogUtil = LogUtil.getInstance();
            logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
            ResourceUtil.getInstance().setClassLoader(jre.lang.ClassLoader.getSystemClassLoader());
            final features : Features = Features.getInstance();
            final gameFeatureFactory : GameFeatureFactory = GameFeatureFactory.getInstance();
            final inputFeatureFactory : InputFeatureFactory = InputFeatureFactory.getInstance();
            final graphicsFeatureFactory : GraphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
            final sensorFeatureFactory : SensorFeatureFactory = SensorFeatureFactory.getInstance();
            features.removeDefault(sensorFeatureFactory.ORIENTATION_SENSORS);
            features.addDefault(sensorFeatureFactory.NO_ORIENTATION);
            features.addDefault(graphicsFeatureFactory.IMAGE_GRAPHICS);
            features.addDefault(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS);
            features.addDefault(gameFeatureFactory.HEALTH_BARS);
            features.addDefault(gameFeatureFactory.DAMAGE_FLOATERS);
            features.addDefault(gameFeatureFactory.DROPPED_ITEMS);
            features.addDefault(gameFeatureFactory.SOUND);
            features.addDefault(inputFeatureFactory.MULTI_KEY_PRESS);
            features.addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES);
            final gameConfigurationCentral : GameConfigurationCentral = GameConfigurationCentral.getInstance();
            final smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
            gameConfigurationCentral.VIBRATION.setDefaultValue(smallIntegerSingletonFactory.getAt(0));
            gameConfigurationCentral.VIBRATION.setDefault();
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefaultValue(smallIntegerSingletonFactory.getAt(4));
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefault();
            gameConfigurationCentral.SPEED.setDefaultValue(smallIntegerSingletonFactory.getAt(9));
            gameConfigurationCentral.SPEED.setDefault();
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefaultValue(smallIntegerSingletonFactory.getAt(0));
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefault();
            gameConfigurationCentral.SCALE.setDefaultValue(smallIntegerSingletonFactory.getAt(3));
            gameConfigurationCentral.SCALE.setDefault();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

    public override function stopAll() : Void {
        try {
            new Sounds(EarlySoundsFactory.getInstance()).stopAll();
            new Sounds(GDGameSoundsFactory.getInstance()).stopAll();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stopAll", e);
        }
    }

    public override function mouseClicked(x : Int, y : Int, button : Int) : Void {
    }

    public override function mousePressed(x : Int, y : Int, button : Int) : Void {
        try {
            this.motionRecognizer.processStartMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mousePressed", e);
        }
    }

    public override function mouseReleased(x : Int, y : Int, button : Int) : Void {
        try {
            this.dragged = false;
            this.motionRecognizer.processEndMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseReleased", e);
        }
    }

    
    
    public override function mouseMoved(x : Int, y : Int, button : Int) : Void {
        try {
            if (this.dragged) {
                this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button);
            } else {
                this.motionRecognizer.processMovedMotionEvent(x, y, this.DEVICE_ID, button);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
        }
    }

    private var dragged : Bool;
    public override function mouseDragged(x : Int, y : Int, button : Int) : Void {
        try {
            this.dragged = true;
            this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseDragged", e);
        }
    }

    public override function mouseWheelMoved(x : Int, y : Int, button : Int) : Void {
        try {
            this.motionRecognizer.processScrolledMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseWheelMoved", e);
        }
    }

}

