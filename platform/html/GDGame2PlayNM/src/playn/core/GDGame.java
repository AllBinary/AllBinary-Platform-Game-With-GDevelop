package playn.core;

import java.util.ArrayList;
import java.util.HashMap;
import react.Slot;
import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Graphics;
import org.microemu.device.playn.PlaynCanvasDisplayGraphics;
import org.allbinary.animation.IndexedAnimation;
import org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimation;
import org.allbinary.game.layer.GDCameraProjection;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.game.layer.GDWorldImage;
import org.allbinary.game.layout.GDPointer;
import org.allbinary.game.canvas.GDGameInputProcessor;
import org.allbinary.image.ImageCacheFactory;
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

public class GDGame
    extends org.allbinary.game.GDGameMIDlet
    implements PlayN2InputInterface
{

    private final int DEVICE_ID = 0;
    private boolean physicalSpaceDown;
    private boolean physicalControlDown;
    private boolean physicalReturnDown;
    private final boolean[] physicalDigitsDown = new boolean[10];
    private final boolean[] physicalLettersDown = new boolean[26];
    private final BrowserPointer pointer = new BrowserPointer();

    private static final class BrowserPointer extends GDPointer {
        void pressed(final Mouse.ButtonEvent.Id button) {
            switch (button) {
                case LEFT: this.recordButton(1); break;
                case MIDDLE: this.recordButton(2); break;
                case RIGHT: this.recordButton(3); break;
                default: this.recordButton(button.ordinal() + 1);
            }
        }
    }
    private final PlayNToAllBinaryKeyInputUtil playNToAllBinaryKeyInputUtil = PlayNToAllBinaryKeyInputUtil.getInstance();
    private final RawKeyEventHandler rawKeyEventHandler = RawKeyEventHandler.getInstance();
    private final AllMotionRecognizer motionRecognizer = new AllMotionRecognizer();
    private final HashMap<Integer, AllMotionRecognizer> contacts = new HashMap<>();
    private final ArrayList<AllMotionRecognizer> spareContacts = new ArrayList<>();

    private void touch(final CoreTouch.Event event) throws Exception {
        final int x = (int) event.x();
        final int y = (int) event.y();
        if (event.kind.isStart) {
            if (this.contacts.containsKey(event.id)) { return; }
            final AllMotionRecognizer recognizer = this.spareContacts.isEmpty()
                    ? new AllMotionRecognizer() : this.spareContacts.remove(this.spareContacts.size() - 1);
            this.contacts.put(event.id, recognizer);
            this.pointer.pressed(Mouse.ButtonEvent.Id.LEFT);
            recognizer.processStartMotionEvent(x, y, this.DEVICE_ID, 0);
        } else if (this.contacts.containsKey(event.id)) {
            if (event.kind.isEnd) {
                final AllMotionRecognizer recognizer = this.contacts.remove(event.id);
                recognizer.processEndMotionEvent(x, y, this.DEVICE_ID, 0);
                this.spareContacts.add(recognizer);
            } else {
                this.contacts.get(event.id).processDraggedMotionEvent(x, y, this.DEVICE_ID, 0);
            }
        }
    }
    
    public GDGame()
    {
        super(GDGameClientInformationInterfaceFactory.getFactoryInstance());
        GDPointer.install(this.pointer);
        GDRichText.install(new GDPlayNRichText());
        GDCameraProjection.install(new GDCameraProjection() {
            @Override
            public void prepareSprite(final IndexedAnimation animation) {
                if (animation instanceof AllBinaryHTMLImageRotationAnimation) {
                    // Synchronize AngleInfo with frame zero even for sprites whose
                    // animation behavior never explicitly sets a rotation frame.
                    animation.setFrame(0);
                }
            }

            private void project(final CoreCanvas canvas, final float scale, final boolean mirrored, final int axis) {
                final GDUtil util = GDUtil.getInstance();
                canvas.save();
                canvas.transform(scale, 0, 0, mirrored ? -scale : scale,
                        util.SceneWindowWidth() * (1 - scale) / 2,
                        util.SceneWindowHeight() * (1 - scale) / 2 + axis * scale);
            }

            @Override
            public void transform(final Graphics graphics, final double zoom) {
                if (graphics instanceof PlaynCanvasDisplayGraphics) {
                    final CoreCanvas canvas = ((PlaynCanvasDisplayGraphics) graphics).getCanvas();
                    if (zoom == 1.0) {
                        canvas.restore();
                    } else {
                        this.project(canvas, (float) zoom, false, 0);
                    }
                }
            }

            @Override
            public void reflect(final Graphics graphics, final double zoom, final int y, final int height) {
                if (graphics instanceof PlaynCanvasDisplayGraphics) {
                    this.project(((PlaynCanvasDisplayGraphics) graphics).getCanvas(), (float) zoom, true, 2 * y + height);
                }
            }

            @Override
            public int clipViewport(final Graphics graphics, final int x, final int y, final int width, final int height) {
                if (!(graphics instanceof PlaynCanvasDisplayGraphics)) {
                    return super.clipViewport(graphics, x, y, width, height);
                }
                final CoreCanvas canvas = ((PlaynCanvasDisplayGraphics) graphics).getCanvas();
                canvas.save();
                canvas.clipRect(x, y, width, height);
                return 1;
            }

            @Override
            public void restoreViewport(final Graphics graphics, final int saved, final int x, final int y, final int width, final int height) {
                if (saved == 1 && graphics instanceof PlaynCanvasDisplayGraphics) {
                    ((PlaynCanvasDisplayGraphics) graphics).getCanvas().restore();
                } else {
                    super.restoreViewport(graphics, saved, x, y, width, height);
                }
            }

            @Override
            public boolean viewport(final Graphics graphics, final int x, final int y, final float scaleX, final float scaleY) {
                if (!(graphics instanceof PlaynCanvasDisplayGraphics)) { return false; }
                final CoreCanvas canvas = ((PlaynCanvasDisplayGraphics) graphics).getCanvas();
                canvas.save();
                canvas.transform(scaleX, 0, 0, scaleY, x, y);
                return true;
            }

            @Override
            public boolean supportsSliderRotation() { return true; }

            @Override
            public void rotateSlider(final Graphics graphics, final double zoom, final int angle, final int centerX, final int centerY) {
                if (graphics instanceof PlaynCanvasDisplayGraphics) {
                    final CoreCanvas canvas = ((PlaynCanvasDisplayGraphics) graphics).getCanvas();
                    if (zoom == 1.0) { canvas.save(); }
                    canvas.translate(centerX, centerY);
                    canvas.rotate((float) Math.toRadians(angle));
                    canvas.translate(-centerX, -centerY);
                }
            }

            @Override
            public boolean readFrame(final Graphics graphics, final int[] pixels, final int width, final int height) {
                if (!(graphics instanceof PlaynCanvasDisplayGraphics)) {
                    return false;
                }
                final CoreImage image = ((PlaynCanvasDisplayGraphics) graphics).getCanvas().image;
                if (width > image.pixelWidth() || height > image.pixelHeight()) {
                    return false;
                }
                image.getRgb(0, 0, width, height, pixels, 0, width);
                return true;
            }

            @Override
            public float beginOpacity(final Graphics graphics, final float fraction) {
                return graphics.beginOpacity(fraction);
            }

            @Override
            public void endOpacity(final Graphics graphics, final float previous) {
                graphics.endOpacity(previous);
            }
        });
        // A second PlayN request would return before the pixels are ready for tinting.
        GDWorldImage.install(new GDWorldImage.Source() {
            @Override
            public Image load(final String resource) throws Exception {
                final Object cached = ImageCacheFactory.getInstance().getHashtableP().get(resource);
                return cached instanceof Image ? (Image)cached : super.load(resource);
            }
        });
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance());

        final BasicMotionGesturesHandler motionGesturesHandler =
            this.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler();

        motionGesturesHandler.addListenerInterface(new GameMotionGestureListener(
            MotionGestureReceiveInterfaceFactory.getInstance()));    

        motionGesturesHandler.addListenerInterface(new GDGameMotionGestureListener());
        
        PlayN2InputConnector.getInstance().init(this);
        // ScenePointer forwards just the first contact. Preserve each native touch independently.
        PlayN.getInstance().input().touchEvents.connect(new Slot<CoreTouch.Event[]>() {
            @Override
            public void onEmit(final CoreTouch.Event[] events) {
                for (final CoreTouch.Event event : events) {
                    try {
                        GDGame.this.touch(event);
                    } catch (final Exception error) {
                        GDGame.this.logUtil.put(GDGame.this.commonStrings.EXCEPTION, GDGame.this, "touch", error);
                    }
                }
            }
        });
        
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
    public void onKeyTyped(final CoreKeyboard.TypedEvent event) {
        
        //logUtil.put(CommonLabels.getInstance().START_LABEL + event.typedChar(), this, "onKeyTyped");
        
        //this.getCurrentDisplayable().keyRepeated(event.keyCode());
    }

    private int formKeyCode(final Key key) {
        // Form fields need printable key codes before the game's WASD mapping.
        if (key.ordinal() >= Key.A.ordinal() && key.ordinal() <= Key.Z.ordinal()) {
            return 'A' + key.ordinal() - Key.A.ordinal();
        }
        if (key.ordinal() >= Key.K0.ordinal() && key.ordinal() <= Key.K9.ordinal()) {
            return '0' + key.ordinal() - Key.K0.ordinal();
        }
        if (key == Key.BACKSPACE) { return 8; }
        if (key == Key.DELETE) { return 127; }
        if (key == Key.SPACE) { return 32; }
        return this.playNToAllBinaryKeyInputUtil.PLAYN_KEY_ORDINAL_TO_CANVAS_KEY[key.ordinal()];
    }

    @Override
    public void onKeyDown(final CoreKeyboard.KeyEvent event)
    {
        if (event.key == Key.SPACE && this.physicalSpaceDown) { return; }
        if (event.key == Key.CONTROL && this.physicalControlDown) { return; }
        if (event.key == Key.ENTER && this.physicalReturnDown) { return; }
        //logUtil.put(CommonLabels.getInstance().START_LABEL + event.key(), this, "onKeyDown");
    
        try {
            final int formKey = this.formKeyCode(event.key);
            if (formKey >= 0) {
                this.rawKeyEventHandler.fireEvent(formKey, this.DEVICE_ID, false);
            }
        } catch(Exception e) {
            this.logUtil.put(CommonLabels.getInstance().START_LABEL + event.key.ordinal(), this, "onKeyDown", e);
        }
        
        final Key key = event.key;
        final int letter = key.ordinal() - Key.A.ordinal();
        if (letter >= 0 && letter < this.physicalLettersDown.length
                && (this.physicalLettersDown[letter] || GDGameInputProcessor.enqueueBoundLetter('A' + letter, true))) {
            this.physicalLettersDown[letter] = true;
            return;
        }
        if (key == Key.ENTER && GDGameInputProcessor.enqueueReturn(true)) {
            this.physicalReturnDown = true;
            return;
        }
        if (key == Key.CONTROL && GDGameInputProcessor.enqueueControl(true)) {
            this.physicalControlDown = true;
            return;
        }
        if (key == Key.SPACE && GDGameInputProcessor.enqueueSpace(true)) {
            this.physicalSpaceDown = true;
            return;
        }
        final int abKey = this.playNToAllBinaryKeyInputUtil.PLAYN_KEY_ORDINAL_TO_CANVAS_KEY[key.ordinal()];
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
    public void onKeyUp(final CoreKeyboard.KeyEvent event)
    {
        if (event.key == Key.ENTER && this.physicalReturnDown) {
            this.physicalReturnDown = false;
            GDGameInputProcessor.enqueueReturn(false);
            return;
        }
        if (event.key == Key.CONTROL && this.physicalControlDown) {
            this.physicalControlDown = false;
            GDGameInputProcessor.enqueueControl(false);
            return;
        }
        if (event.key == Key.SPACE && this.physicalSpaceDown) {
            this.physicalSpaceDown = false;
            GDGameInputProcessor.enqueueSpace(false);
            return;
        }
        //logUtil.put(CommonLabels.getInstance().START_LABEL + event.key(), this, "onKeyUp");
        
        final Key key = event.key;
        final int letter = key.ordinal() - Key.A.ordinal();
        if (letter >= 0 && letter < this.physicalLettersDown.length && this.physicalLettersDown[letter]) {
            this.physicalLettersDown[letter] = false;
            GDGameInputProcessor.enqueueBoundLetter('A' + letter, false);
            return;
        }
        final int abKey = this.playNToAllBinaryKeyInputUtil.PLAYN_KEY_ORDINAL_TO_CANVAS_KEY[key.ordinal()];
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
        if (mouseEvent.isTouch) { return; }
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
        if (mouseEvent.isTouch) { return; }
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
        if (mouseEvent.isTouch) { return; }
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
    public void onPointerCancel(final Pointer.Event event) {
        
    }

    @Override
    public void onMouseDown(final Mouse.ButtonEvent mouseEvent)
    {
        this.pointer.pressed(mouseEvent.button);
        try
        {
            //logUtil.putF(commonStrings.START, this, "onMouseDown");
            this.motionRecognizer.processStartMotionEvent((int) mouseEvent.x(), (int) mouseEvent.y(), this.DEVICE_ID, mouseEvent.button.ordinal());
        }
        catch (Exception e)
        {
            logUtil.put(commonStrings.EXCEPTION, this, "onMouseDown", e);
        }
    }

    @Override
    public void onMouseUp(final Mouse.ButtonEvent mouseEvent)
    {
        try
        {
            //logUtil.putF(commonStrings.START, this, "onMouseUp");
            this.motionRecognizer.processEndMotionEvent((int) mouseEvent.x(), (int) mouseEvent.y(), this.DEVICE_ID, mouseEvent.button.ordinal());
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
