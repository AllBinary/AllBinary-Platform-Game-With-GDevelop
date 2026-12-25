package playn.threed;

import org.allbinary.game.GDGameMIDlet;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.configuration.GameConfigurationCentral;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.configuration.feature.InputFeatureFactory;
import org.allbinary.game.configuration.feature.SensorFeatureFactory;
import org.allbinary.game.configuration.feature.TouchFeatureFactory;
import org.allbinary.game.displayable.canvas.PlayNCanvasInput;
import org.allbinary.game.input.event.RawKeyEventHandler;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.input.motion.AllMotionRecognizer;
import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener;
import org.allbinary.input.motion.gesture.observer.GameMotionGestureListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory;
import org.allbinary.media.audio.EarlySoundsFactory;
import org.allbinary.media.audio.GDGameSoundsFactory;
import org.allbinary.media.audio.Sounds;

import playn.core.CoreEvent;
import playn.core.CoreKeyboard;
import playn.core.CoreTouch;
import playn.core.Mouse;
import playn.core.PlayN;

import react.Slot;

/**
 * Browser start of a 3D game with the settings of the desktop application.
 */
final class GDGameThreedMidlet extends GDGameMIDlet
{
    private static final int DEVICE_ID = 0;

    private static final int MAX_FINGERS = 5;
    private static final int NO_FINGER = Integer.MIN_VALUE;

    private final AllMotionRecognizer motionRecognizer = new AllMotionRecognizer();

    //As on Android a recognizer for each finger, so that a stick and a button can be held together
    private final AllMotionRecognizer[] fingerArray = new AllMotionRecognizer[MAX_FINGERS];
    private final int[] fingerIdArray = new int[MAX_FINGERS];

    GDGameThreedMidlet()
    {
        super(GDGameClientInformationInterfaceFactory.getFactoryInstance());
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance());

        //All recognizers share this handler
        final BasicMotionGesturesHandler motionGesturesHandler = this.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler();
        motionGesturesHandler.addListenerInterface(new GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance()));
        motionGesturesHandler.addListenerInterface(new GDGameMotionGestureListener());
        for (int index = 0; index < MAX_FINGERS; index++)
        {
            this.fingerArray[index] = new AllMotionRecognizer();
            this.fingerIdArray[index] = NO_FINGER;
        }

        //Menus and the keys of the canvas
        new PlayNCanvasInput(this::getCurrentDisplayable);
        this.connect();
        this.connectTouch();
    }

    /**
     * Each finger is a pointer of its own. The browser would repeat a tap as a click of the mouse, so that is prevented.
     */
    private void connectTouch()
    {
        PlayN.getInstance().input().touchEvents.connect(new Slot<CoreTouch.Event[]>()
        {
            @Override
            public void onEmit(final CoreTouch.Event[] eventArray)
            {
                for (final CoreTouch.Event event : eventArray)
                {
                    event.updateFlag(CoreEvent.F_PREVENT_DEFAULT, true);
                    try
                    {
                        touch(event);
                    }
                    catch (Exception e)
                    {
                        logUtil.put(commonStrings.EXCEPTION, this, "onEmit", e);
                    }
                }
            }
        });
    }

    private void touch(final CoreTouch.Event event) throws Exception
    {
        final int x = (int) event.x();
        final int y = (int) event.y();
        int finger = this.getFinger(event.id);
        if (event.kind.isStart && finger < 0)
        {
            finger = this.getFinger(NO_FINGER);
            if (finger >= 0)
            {
                this.fingerIdArray[finger] = event.id;
                this.fingerArray[finger].processStartMotionEvent(x, y, DEVICE_ID, 0);
            }
        }
        else if (finger >= 0 && event.kind.isEnd)
        {
            this.fingerIdArray[finger] = NO_FINGER;
            this.fingerArray[finger].processEndMotionEvent(x, y, DEVICE_ID, 0);
        }
        else if (finger >= 0)
        {
            this.fingerArray[finger].processDraggedMotionEvent(x, y, DEVICE_ID, 0);
        }
    }

    private int getFinger(final int id)
    {
        for (int index = 0; index < MAX_FINGERS; index++)
        {
            if (this.fingerIdArray[index] == id)
            {
                return index;
            }
        }
        return -1;
    }

    /**
     * The mouse and the raw keys that the events of the game read
     */
    private void connect()
    {
        PlayN.getInstance().input().keyboardEvents.connect(new CoreKeyboard.KeySlot()
        {
            @Override
            public void onEmit(final CoreKeyboard.KeyEvent event)
            {
                try
                {
                    RawKeyEventHandler.getInstance().fireEvent(event.key.ordinal(), DEVICE_ID, event.down);
                }
                catch (Exception e)
                {
                    logUtil.put(commonStrings.EXCEPTION, this, "onEmit", e);
                }
            }
        });
        PlayN.getInstance().input().mouseEvents.connect(new Mouse.ButtonSlot()
        {
            @Override
            public void onEmit(final Mouse.ButtonEvent event)
            {
                try
                {
                    if (event.down)
                    {
                        motionRecognizer.processStartMotionEvent((int) event.x(), (int) event.y(), DEVICE_ID, event.button.ordinal());
                    }
                    else
                    {
                        motionRecognizer.processEndMotionEvent((int) event.x(), (int) event.y(), DEVICE_ID, event.button.ordinal());
                    }
                }
                catch (Exception e)
                {
                    logUtil.put(commonStrings.EXCEPTION, this, "onEmit", e);
                }
            }
        });
        PlayN.getInstance().input().mouseEvents.connect(new Mouse.MotionSlot()
        {
            @Override
            public void onEmit(final Mouse.MotionEvent event)
            {
                try
                {
                    motionRecognizer.processMovedMotionEvent((int) event.x(), (int) event.y(), DEVICE_ID, 0);
                }
                catch (Exception e)
                {
                    logUtil.put(commonStrings.EXCEPTION, this, "onEmit", e);
                }
            }
        });
    }

    @Override
    protected void init()
    {
        final Features features = Features.getInstance();
        final GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();
        final InputFeatureFactory inputFeatureFactory = InputFeatureFactory.getInstance();
        final GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
        final SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();
        final TouchFeatureFactory touchFeatureFactory = TouchFeatureFactory.getInstance();

        try
        {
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
            features.removeDefault(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS);
            features.addDefault(touchFeatureFactory.HIDE_SCREEN_BUTTONS);
            features.addDefault(OpenGLFeatureFactory.getInstance().OPENGL);
            features.addDefault(OpenGLFeatureFactory.getInstance().OPENGL_2D_AND_3D);

            final GameConfigurationCentral central = GameConfigurationCentral.getInstance();
            final SmallIntegerSingletonFactory integers = SmallIntegerSingletonFactory.getInstance();
            central.VIBRATION.setDefaultValue(integers.getAt(0));
            central.VIBRATION.setDefault();
            central.SPEED_CHALLENGE_LEVEL.setDefaultValue(integers.getAt(4));
            central.SPEED_CHALLENGE_LEVEL.setDefault();
            central.SPEED.setDefaultValue(integers.getAt(9));
            central.SPEED.setDefault();
            central.PLAYER_INPUT_WAIT.setDefaultValue(integers.getAt(0));
            central.PLAYER_INPUT_WAIT.setDefault();
            central.SCALE.setDefaultValue(integers.getAt(3));
            central.SCALE.setDefault();
        }
        catch (Exception e)
        {
            throw new IllegalStateException(e);
        }
    }

    @Override
    public void stopAll()
    {
        try
        {
            new Sounds(EarlySoundsFactory.getInstance()).stopAll();
            new Sounds(GDGameSoundsFactory.getInstance()).stopAll();
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stopAll", e);
        }
    }
}
