package playn.core;

import org.allbinary.game.GDGameMIDlet;
import org.allbinary.game.canvas.GDGameInputProcessor;
import org.allbinary.game.layout.GDPointer;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.game.configuration.GameConfigurationCentral;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.configuration.feature.InputFeatureFactory;
import org.allbinary.game.configuration.feature.SensorFeatureFactory;
import org.allbinary.input.motion.AllMotionRecognizer;
import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler;
import org.allbinary.input.motion.gesture.observer.GameMotionGestureListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.media.audio.EarlySoundsFactory;
import org.allbinary.media.audio.Sounds;
import org.allbinary.game.init.DefaultGameInitializationListener;
import org.allbinary.game.input.event.RawKeyEventHandler;
import org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener;
import org.allbinary.string.CommonLabels;
import org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory;
import org.allbinary.media.audio.GDGameSoundsFactory;
import org.allbinary.playn.PlayN2InputConnector;
import org.allbinary.playn.input.PlayNToAllBinaryKeyInputUtil;

/*//JSNI Expose on $wnd.playn.core so JSNI (GDGameMidletFactory) can construct this class *** &#10;
globalThis.playn = globalThis.playn || {}; &#10;
globalThis.playn.core = globalThis.playn.core || {}; &#10;
globalThis.playn.core.GDGame = GDGame; &#10;
console.log('Exported GDGame as globalThis');
*/
public class GDGame
    extends GDGameMIDlet
    implements PlayN2InputInterface
{

    //The order of playn.core.Key. GWT does not export the enum so only keyOrdinal can be used
    private static final int KEY_A = 0;
    private static final int KEY_K0 = 26;
    private static final int KEY_SPACE = 98;
    private static final int KEY_CONTROL = 104;
    private static final int KEY_BACKSPACE = 116;
    private static final int KEY_DELETE = 117;
    private static final int KEY_ENTER = 118;

    private static final class BrowserPointer extends GDPointer
    {
        //The order of Mouse.ButtonEvent.Id is LEFT, MIDDLE, RIGHT and so on
        void pressed(final int buttonOrdinal)
        {
            this.recordButton(buttonOrdinal + 1);
        }
    }

    private final BrowserPointer pointer = new BrowserPointer();
    private boolean physicalSpaceDown;
    private boolean physicalControlDown;
    private boolean physicalReturnDown;
    private final boolean[] physicalDigitsDown = new boolean[10];
    private final boolean[] physicalLettersDown = new boolean[26];

    private final int DEVICE_ID = 0;
    private final PlayNToAllBinaryKeyInputUtil playNToAllBinaryKeyInputUtil = PlayNToAllBinaryKeyInputUtil.getInstance();
    private final RawKeyEventHandler rawKeyEventHandler = RawKeyEventHandler.getInstance();
    private final AllMotionRecognizer motionRecognizer = new AllMotionRecognizer();
    
    public GDGame()
    {
        super(GDGameClientInformationInterfaceFactory.getFactoryInstance());
        GDPointer.install(this.pointer);
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance());

        final BasicMotionGesturesHandler motionGesturesHandler =
            this.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler();

        motionGesturesHandler.addListenerInterface(new GameMotionGestureListener(
            MotionGestureReceiveInterfaceFactory.getInstance()));    

        motionGesturesHandler.addListenerInterface(new GDGameMotionGestureListener());
        
        PlayN2InputConnector.getInstance().init(this);
        
        new DefaultGameInitializationListener();

        //playNToAllBinaryKeyInputUtil.log();
    }

    @Override
    protected void init()
    {
        final LogUtil logUtil = LogUtil.getInstance();
        final CommonStrings commonStrings = CommonStrings.getInstance();
        try
        {
            logUtil.putF(commonStrings.START, this, commonStrings.INIT);

            final Features features = Features.getInstance();

            final GameFeatureFactory gameFeatureFactory = GameFeatureFactory.getInstance();

            final InputFeatureFactory inputFeatureFactory = InputFeatureFactory.getInstance();

            final GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();

            final SensorFeatureFactory sensorFeatureFactory = SensorFeatureFactory.getInstance();

            features.removeDefault(sensorFeatureFactory.ORIENTATION_SENSORS);
            features.addDefault(sensorFeatureFactory.NO_ORIENTATION);

            features.addDefault(graphicsFeatureFactory.IMAGE_GRAPHICS);
            //features.addDefault(gameFeatureFactory.VECTOR_GRAPHICS);

            features.addDefault(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS);
            //features.addDefault(gameFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS);

            features.addDefault(gameFeatureFactory.HEALTH_BARS);
            features.addDefault(gameFeatureFactory.DAMAGE_FLOATERS);

            features.addDefault(gameFeatureFactory.DROPPED_ITEMS);

            features.addDefault(gameFeatureFactory.SOUND);

            features.addDefault(inputFeatureFactory.MULTI_KEY_PRESS);
            //gameFeatureFactory.removeDefault(inputFeatureFactory.MULTI_KEY_PRESS);
            //features.addDefault(inputFeatureFactory.SINGLE_KEY_PRESS);
            features.addDefault(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES);

            final GameConfigurationCentral gameConfigurationCentral = GameConfigurationCentral.getInstance();

            final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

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

            features.removeDefault(sensorFeatureFactory.ORIENTATION_SENSORS);
            features.addDefault(sensorFeatureFactory.NO_ORIENTATION);
        }
        catch (Exception e)
        {
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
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
    
    //TWB - Added for custom playn 1.0.3
    @Override
    public void onKeyTyped(final Keyboard.TypedEvent event) {
        
        //logUtil.put(CommonLabels.getInstance().START_LABEL + event.typedChar(), this, "onKeyTyped");
        
        //this.getCurrentDisplayable().keyRepeated(event.keyCode());
    }

    private int formKeyCode(final int keyOrdinal)
    {
        // Form fields need printable key codes before the game's WASD mapping.
        if (keyOrdinal >= GDGame.KEY_A && keyOrdinal < GDGame.KEY_A + this.physicalLettersDown.length) {
            return 'A' + keyOrdinal - GDGame.KEY_A;
        }
        if (keyOrdinal >= GDGame.KEY_K0 && keyOrdinal < GDGame.KEY_K0 + this.physicalDigitsDown.length) {
            return '0' + keyOrdinal - GDGame.KEY_K0;
        }
        if (keyOrdinal == GDGame.KEY_BACKSPACE) { return 8; }
        if (keyOrdinal == GDGame.KEY_DELETE) { return 127; }
        if (keyOrdinal == GDGame.KEY_SPACE) { return 32; }
        return this.playNToAllBinaryKeyInputUtil.PLAYN_KEY_ORDINAL_TO_CANVAS_KEY[keyOrdinal];
    }

    @Override
    public void onKeyDown(final Keyboard.KeyEvent event)
    {
        final int keyOrdinal = event.keyOrdinal();
        if (keyOrdinal == GDGame.KEY_SPACE && this.physicalSpaceDown) { return; }
        if (keyOrdinal == GDGame.KEY_CONTROL && this.physicalControlDown) { return; }
        if (keyOrdinal == GDGame.KEY_ENTER && this.physicalReturnDown) { return; }
        //logUtil.put(CommonLabels.getInstance().START_LABEL + event.key(), this, "onKeyDown");
    
        try {
            final int formKey = this.formKeyCode(keyOrdinal);
            if (formKey >= 0) {
                this.rawKeyEventHandler.fireEvent(formKey, this.DEVICE_ID, false);
            }
        } catch(Exception e) {
            this.logUtil.put(CommonLabels.getInstance().START_LABEL + keyOrdinal, this, "onKeyDown", e);
        }
        
        final int letter = keyOrdinal - GDGame.KEY_A;
        if (letter >= 0 && letter < this.physicalLettersDown.length
                && (this.physicalLettersDown[letter] || GDGameInputProcessor.enqueueBoundLetter('A' + letter, true))) {
            this.physicalLettersDown[letter] = true;
            return;
        }
        if (keyOrdinal == GDGame.KEY_ENTER && GDGameInputProcessor.enqueueReturn(true)) {
            this.physicalReturnDown = true;
            return;
        }
        if (keyOrdinal == GDGame.KEY_CONTROL && GDGameInputProcessor.enqueueControl(true)) {
            this.physicalControlDown = true;
            return;
        }
        if (keyOrdinal == GDGame.KEY_SPACE && GDGameInputProcessor.enqueueSpace(true)) {
            this.physicalSpaceDown = true;
            return;
        }

        final int abKey = this.playNToAllBinaryKeyInputUtil.PLAYN_KEY_ORDINAL_TO_CANVAS_KEY[keyOrdinal];
        if (abKey >= '0' && abKey <= '9') {
            final int digit = abKey - '0';
            if (this.physicalDigitsDown[digit] || GDGameInputProcessor.enqueueDigit(digit, true)) {
                this.physicalDigitsDown[digit] = true;
                return;
            }
        }
        if(abKey != -1) {
            this.getCurrentDisplayable().keyPressed(abKey);
        }
    }

    @Override
    public void onKeyUp(final Keyboard.KeyEvent event)
    {
        final int keyOrdinal = event.keyOrdinal();
        if (keyOrdinal == GDGame.KEY_ENTER && this.physicalReturnDown) {
            this.physicalReturnDown = false;
            GDGameInputProcessor.enqueueReturn(false);
            return;
        }
        if (keyOrdinal == GDGame.KEY_CONTROL && this.physicalControlDown) {
            this.physicalControlDown = false;
            GDGameInputProcessor.enqueueControl(false);
            return;
        }
        if (keyOrdinal == GDGame.KEY_SPACE && this.physicalSpaceDown) {
            this.physicalSpaceDown = false;
            GDGameInputProcessor.enqueueSpace(false);
            return;
        }
        //logUtil.put(CommonLabels.getInstance().START_LABEL + event.key(), this, "onKeyUp");
        
        final int letter = keyOrdinal - GDGame.KEY_A;
        if (letter >= 0 && letter < this.physicalLettersDown.length && this.physicalLettersDown[letter]) {
            this.physicalLettersDown[letter] = false;
            GDGameInputProcessor.enqueueBoundLetter('A' + letter, false);
            return;
        }
        final int abKey = this.playNToAllBinaryKeyInputUtil.PLAYN_KEY_ORDINAL_TO_CANVAS_KEY[keyOrdinal];
        if (abKey >= '0' && abKey <= '9' && this.physicalDigitsDown[abKey - '0']) {
            this.physicalDigitsDown[abKey - '0'] = false;
            GDGameInputProcessor.enqueueDigit(abKey - '0', false);
            return;
        }
        if(abKey != -1) {
            this.getCurrentDisplayable().keyReleased(abKey);
        }
    }

    @Override
    public void onPointerStart(final Pointer.Event mouseEvent)
    {
        try
        {
            //logUtil.put(CommonStrings.getInstance().START, this, "onPointerStart");
            this.motionRecognizer.processStartMotionEvent(
                (int) mouseEvent.x(), (int) mouseEvent.y(), this.DEVICE_ID, 
                0);
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onPointerStart", e);
        }
    }

    public void onPointerEnd(final Pointer.Event mouseEvent)
    {
        try
        {
            //logUtil.put(CommonStrings.getInstance().START, this, "onPointerEnd");
            this.motionRecognizer.processEndMotionEvent(
                (int) mouseEvent.x(), (int) mouseEvent.y(), this.DEVICE_ID, 
                0);
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onPointerEnd", e);
        }
    }

    @Override
    public void onPointerDrag(final Pointer.Event mouseEvent)
    {
        try
        {
            //logUtil.put(CommonStrings.getInstance().START, this, "onPointerDrag");
            this.motionRecognizer.processDraggedMotionEvent(
                (int) mouseEvent.x(), (int) mouseEvent.y(), this.DEVICE_ID, 
                0);
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onPointerDrag", e);
        }
    }

    @Override
    public void onPointerCancel(playn.scene.Pointer.Event event) {
        
    }

    @Override
    public void onMouseDown(final Mouse.ButtonEvent mouseEvent)
    {
        this.pointer.pressed(mouseEvent.buttonOrdinal());
        try
        {
            //logUtil.putF(commonStrings.START, this, "onMouseDown");
            this.motionRecognizer.processStartMotionEvent((int) mouseEvent.x(), (int) mouseEvent.y(), this.DEVICE_ID, mouseEvent.buttonOrdinal());
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMouseDown", e);
        }
    }

    @Override
    public void onMouseUp(final Mouse.ButtonEvent mouseEvent)
    {
        try
        {
            //logUtil.putF(commonStrings.START, this, "onMouseUp");
            this.motionRecognizer.processEndMotionEvent((int) mouseEvent.x(), (int) mouseEvent.y(), this.DEVICE_ID, mouseEvent.buttonOrdinal());
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMouseUp", e);
        }
    }

    @Override
    public void onMouseMove(final Mouse.MotionEvent mouseEvent)
    {
        try
        {
            //logUtil.put(CommonStrings.getInstance().START, this, "onMouseMove");
            this.motionRecognizer.processMovedMotionEvent((int) mouseEvent.x(), (int) mouseEvent.y(), this.DEVICE_ID, 0);
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMouseMove", e);
        }
    }

    @Override
    public void onMouseWheelScroll(final Mouse.WheelEvent event)
    {
        try
        {
            //logUtil.putF(commonStrings.START, this, "onMouseWheelScroll");
            this.motionRecognizer.processScrolledMotionEvent((int) event.x(), (int) event.y(), this.DEVICE_ID, 0);
        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMouseWheelScroll", e);
        }
    }

}
