// Generated Code Do Not Modify

using System;
using System.Linq;
using LogUtil = org.allbinary.logic.communication.log.LogUtil;
using ResourceUtil = org.allbinary.data.resource.ResourceUtil;
using GDGameSoftwareInfo = org.allbinary.game.canvas.GDGameSoftwareInfo;
using GameConfigurationCentral = org.allbinary.game.configuration.GameConfigurationCentral;
using Features = org.allbinary.game.configuration.feature.Features;
using GameFeatureFactory = org.allbinary.game.configuration.feature.GameFeatureFactory;
using GraphicsFeatureFactory = org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
using InputFeatureFactory = org.allbinary.game.configuration.feature.InputFeatureFactory;
using SensorFeatureFactory = org.allbinary.game.configuration.feature.SensorFeatureFactory;
using AllMotionRecognizer = org.allbinary.input.motion.AllMotionRecognizer;
using BasicMotionGesturesHandler = org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler;
using GDGameMotionGestureListener = org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener;
using MotionGestureReceiveInterfaceFactory = org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory;
using SmallIntegerSingletonFactory = org.allbinary.logic.math.SmallIntegerSingletonFactory;
using EarlySoundsFactory = org.allbinary.media.audio.EarlySoundsFactory;
using Sounds = org.allbinary.media.audio.Sounds;
using DefaultGameInitializationListener = org.allbinary.game.init.DefaultGameInitializationListener;
using GameMotionGestureListener = org.allbinary.input.motion.gesture.observer.GameMotionGestureListener;
using GDGameClientInformationInterfaceFactory = org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory;
using GDGameSoundsFactory = org.allbinary.media.audio.GDGameSoundsFactory;
using MidletJOGLInterface = org.microemu.app.MidletJOGLInterface;


public class GDGameMIDlet : org.allbinary.game.GDGameMIDlet, MidletJOGLInterface
{
    public readonly LogUtil logUtil;
    private readonly int DEVICE_ID = 0;
    private AllMotionRecognizer motionRecognizer;
    public GDGameMIDlet() : base(GDGameClientInformationInterfaceFactory.getFactoryInstance())
    {
        this.logUtil = LogUtil.getInstance();
        this.motionRecognizer = new AllMotionRecognizer();
        this.dragged = false;
        // Constructor invocation emitted in the initializer.
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance();
        BasicMotionGesturesHandler motionGesturesHandler = motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler();
        motionGesturesHandler.addListenerInterface(new GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance()));
        motionGesturesHandler.addListenerInterface(new GDGameMotionGestureListener());
        new DefaultGameInitializationListener();
    }

    public override void init()
    {
        try {
            LogUtil logUtil_swtLocal0 = LogUtil.getInstance();
            logUtil_swtLocal0.putF(commonStrings.START, this, commonStrings.INIT);
            ResourceUtil.getInstance().setClassLoader(global::java.lang.ClassLoader.getSystemClassLoader());
            Features features = Features.getInstance();
            GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
            InputFeatureFactory inputFeatureFactory = InputFeatureFactory.getInstance();
            GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
            SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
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
            GameConfigurationCentral gameConfigurationCentral = GameConfigurationCentral.getInstance();
            SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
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
        } catch (Exception e) when (e.isException()) {
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }

    public override void stopAll()
    {
        try {
            new Sounds(EarlySoundsFactory.getInstance()).stopAll();
            new Sounds(GDGameSoundsFactory.getInstance()).stopAll();
        } catch (Exception e) when (e.isException()) {
            logUtil.put(commonStrings.EXCEPTION, this, "stopAll", e);
        }
    }

    #if ALLBINARY_DESKTOP_MIDP
    public override
#else
    public virtual
#endif
    void mouseClicked(int x, int y, int button)
    {
    }

    #if ALLBINARY_DESKTOP_MIDP
    public override
#else
    public virtual
#endif
    void mousePressed(int x, int y, int button)
    {
        try {
            this.motionRecognizer.processStartMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (Exception e) when (e.isException()) {
            logUtil.put(commonStrings.EXCEPTION, this, "mousePressed", e);
        }
    }

    #if ALLBINARY_DESKTOP_MIDP
    public override
#else
    public virtual
#endif
    void mouseReleased(int x, int y, int button)
    {
        try {
            this.dragged = false;
            this.motionRecognizer.processEndMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (Exception e) when (e.isException()) {
            logUtil.put(commonStrings.EXCEPTION, this, "mouseReleased", e);
        }
    }

    #if ALLBINARY_DESKTOP_MIDP
    public override
#else
    public virtual
#endif
    void mouseMoved(int x, int y, int button)
    {
        try {
            if (this.dragged) {
                this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button);
            } else {
                this.motionRecognizer.processMovedMotionEvent(x, y, DEVICE_ID, button);
            }
        } catch (Exception e) when (e.isException()) {
            logUtil.put(commonStrings.EXCEPTION, this, "mouseMoved", e);
        }
    }

    private bool dragged;
    #if ALLBINARY_DESKTOP_MIDP
    public override
#else
    public virtual
#endif
    void mouseDragged(int x, int y, int button)
    {
        try {
            this.dragged = true;
            this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (Exception e) when (e.isException()) {
            logUtil.put(commonStrings.EXCEPTION, this, "mouseDragged", e);
        }
    }

    #if ALLBINARY_DESKTOP_MIDP
    public override
#else
    public virtual
#endif
    void mouseWheelMoved(int x, int y, int button)
    {
        try {
            this.motionRecognizer.processScrolledMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (Exception e) when (e.isException()) {
            logUtil.put(commonStrings.EXCEPTION, this, "mouseWheelMoved", e);
        }
    }

}

