package org.allbinary.game;

import javax.microedition.lcdui.Image;

import android.graphics.Bitmap;
import android.util.Log;
import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import java.util.ArrayList;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.widget.EditText;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.View;

import org.allbinary.AllBinaryAndroidGameInitializationUtil;
import org.allbinary.AndroidResources;
import org.allbinary.string.CommonStateStrings;
import org.allbinary.android.activity.game.GameMidletActivity;
import org.allbinary.android.activity.progress.ProgressHelper;
import org.allbinary.business.advertisement.GameAdStateBase;
import org.allbinary.business.advertisement.GameAdStateFactory;
import org.allbinary.configuration.ApplicationConfiguration;
import org.allbinary.emulator.InitEmulatorFactory;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGameInputProcessor;
import org.allbinary.game.canvas.GDInstructionState;
import org.allbinary.game.layout.GDPointer;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.game.configuration.GameConfigurationCentral;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.configuration.feature.GraphicsFeatureFactory;
import org.allbinary.game.configuration.feature.SensorFeatureFactory;
import org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.image.ImageCacheFactory;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.util.ABHashtable;

public class GDGameAndroidActivityBase extends GameMidletActivity
{

//    @Override
//    public AbeClientInformationInterface getClientInformation() {
//        return GDGameClientInformationInterfaceFactory.getInstance();
//    }
    
    // Only the button state is installed globally. A pending touch belongs to this activity.
    private static final class AndroidPointer extends GDPointer {
        private void press(final int button) {
            this.recordButton(button);
        }
    }

    private final AndroidPointer pointer = new AndroidPointer();
    private final Handler touchHandler = new Handler();
    private final ArrayList<MotionEvent> pendingTouch = new ArrayList<MotionEvent>(1);
    private final Runnable rightPress = new Runnable() {
        @Override
        public void run() {
            GDGameAndroidActivityBase.this.sendPendingTouch(3);
        }
    };
    private int touchSlop;

    private void sendPendingTouch(final int button) {
        this.touchHandler.removeCallbacks(this.rightPress);
        if (this.pendingTouch.isEmpty()) { return; }
        final MotionEvent down = this.pendingTouch.remove(0);
        try {
            if (button != 0) {
                this.pointer.press(button);
                super.dispatchTouchEvent(down);
            }
        } finally {
            down.recycle();
        }
    }

    @Override
    public boolean dispatchTouchEvent(final MotionEvent event) {
        final int action = event.getAction() & MotionEvent.ACTION_MASK;
        if (action == MotionEvent.ACTION_DOWN) {
            this.sendPendingTouch(0);
            final int buttons = Build.VERSION.SDK_INT >= 14 ? event.getButtonState() : 0;
            final boolean mouse = Build.VERSION.SDK_INT >= 9
                    && (event.getSource() & InputDevice.SOURCE_MOUSE) == InputDevice.SOURCE_MOUSE;
            if (GDGameSoftwareInfo.USES_RIGHT_MOUSE_BUTTON && buttons == 0 && !mouse) {
                this.pendingTouch.add(MotionEvent.obtain(event));
                this.touchHandler.postAtTime(this.rightPress, event.getDownTime() + ViewConfiguration.getLongPressTimeout());
                return true;
            }
            this.pointer.press((buttons & MotionEvent.BUTTON_SECONDARY) != 0 ? 3
                    : (buttons & MotionEvent.BUTTON_TERTIARY) != 0 ? 2 : 1);
        } else if (!this.pendingTouch.isEmpty()) {
            if (action == MotionEvent.ACTION_CANCEL) {
                this.sendPendingTouch(0);
                return true;
            }
            final MotionEvent down = this.pendingTouch.get(0);
            final float dx = event.getX() - down.getX();
            final float dy = event.getY() - down.getY();
            final boolean moved = dx * dx + dy * dy > this.touchSlop * this.touchSlop;
            if (action == MotionEvent.ACTION_MOVE && !moved) { return true; }
            // A drag or second finger commits a normal press. A delayed UP may beat the timeout callback.
            final boolean held = action == MotionEvent.ACTION_UP && !moved
                    && event.getEventTime() - down.getDownTime() >= ViewConfiguration.getLongPressTimeout();
            this.sendPendingTouch(held ? 3 : 1);
        }
        return super.dispatchTouchEvent(event);
    }

    private final boolean[] physicalLetters = new boolean[26];
    private boolean physicalSpaceDown;
    private boolean physicalReturnDown;

    private static final class RotationInput extends GDInstructionState.OrientationSource implements SensorEventListener {
        private final SensorManager manager;
        private final float[] matrix = new float[9];
        private final float[] angles = new float[3];
        private boolean stopped;
        private boolean requested;
        private boolean ready;

        private RotationInput(final SensorManager manager) {
            this.manager = manager;
        }

        @Override
        public synchronized void update(final GDInstructionState state, final boolean listening) {
            if (this.stopped) { return; }
            if (listening != this.requested) {
                this.requested = listening;
                this.ready = false;
                if (listening) {
                    final Sensor sensor = this.manager.getDefaultSensor(Sensor.TYPE_ROTATION_VECTOR);
                    if (sensor != null) {
                        this.manager.registerListener(this, sensor, SensorManager.SENSOR_DELAY_GAME);
                    }
                } else {
                    this.manager.unregisterListener(this);
                }
            }
            if (this.ready) {
                state.orientationSample(-Math.toDegrees(this.angles[0]), -Math.toDegrees(this.angles[1]), Math.toDegrees(this.angles[2]));
            }
        }

        @Override
        public synchronized void onSensorChanged(final SensorEvent event) {
            if (this.stopped || !this.requested) { return; }
            SensorManager.getRotationMatrixFromVector(this.matrix, event.values);
            SensorManager.getOrientation(this.matrix, this.angles);
            if (!this.ready) { Log.d("AllBinary", "Orientation input active"); }
            this.ready = true;
        }

        @Override
        public void onAccuracyChanged(final Sensor sensor, final int accuracy) { }

        private synchronized void stop() {
            this.stopped = true;
            this.manager.unregisterListener(this);
        }
    }

    private GDInstructionState.OrientationSource orientation = new GDInstructionState.OrientationSource();

    @Override
    public void onResume() {
        super.onResume();
        final Object service = this.getSystemService(Context.SENSOR_SERVICE);
        if (Build.VERSION.SDK_INT >= 9 && service instanceof SensorManager) {
            this.orientation = new RotationInput((SensorManager) service);
            GDInstructionState.orientationSource = this.orientation;
        }
    }

    private boolean acceptsGameTyping(final KeyEvent event) {
        final View focus = this.getCurrentFocus();
        if (focus instanceof EditText || (focus != null && focus.onCheckIsTextEditor())) { return false; }
        if (event.isAltPressed() || (event.getMetaState() & (KeyEvent.META_CTRL_ON | KeyEvent.META_META_ON)) != 0) { return false; }
        if (Build.VERSION.SDK_INT >= 9) {
            final int source = event.getSource();
            if ((source & InputDevice.SOURCE_GAMEPAD) == InputDevice.SOURCE_GAMEPAD
                    || (source & InputDevice.SOURCE_JOYSTICK) == InputDevice.SOURCE_JOYSTICK) { return false; }
        }
        return true;
    }

    @Override
    public boolean dispatchKeyEvent(final KeyEvent event) {
        final int code = event.getKeyCode();
        if (code >= KeyEvent.KEYCODE_A && code <= KeyEvent.KEYCODE_Z) {
            final int index = code - KeyEvent.KEYCODE_A;
            if (event.getAction() == KeyEvent.ACTION_UP && this.physicalLetters[index]) {
                this.physicalLetters[index] = false;
                GDGameInputProcessor.enqueueLetter('A' + index, false);
                return true;
            }
            if (event.getAction() == KeyEvent.ACTION_DOWN) {
                if (this.physicalLetters[index]) { return true; }
                if (event.getRepeatCount() == 0 && this.acceptsGameTyping(event)
                        && GDGameInputProcessor.enqueueLetter('A' + index, true)) {
                    this.physicalLetters[index] = true;
                    return true;
                }
            }
        }
        if (code == KeyEvent.KEYCODE_ENTER) {
            if (event.getAction() == KeyEvent.ACTION_UP && this.physicalReturnDown) {
                this.releaseReturn();
                return true;
            }
            if (event.getAction() == KeyEvent.ACTION_DOWN) {
                if (this.physicalReturnDown) { return true; }
                if (event.getRepeatCount() == 0 && this.acceptsGameTyping(event)
                        && GDGameInputProcessor.enqueueReturn(true)) {
                    this.physicalReturnDown = true;
                    return true;
                }
            }
        }
        if (code == KeyEvent.KEYCODE_SPACE) {
            if (event.getAction() == KeyEvent.ACTION_UP && this.physicalSpaceDown) {
                this.releaseSpace();
                return true;
            }
            if (event.getAction() == KeyEvent.ACTION_DOWN) {
                if (this.physicalSpaceDown) { return true; }
                if (event.getRepeatCount() == 0 && this.acceptsGameTyping(event)
                        && GDGameInputProcessor.enqueueSpace(true)) {
                    this.physicalSpaceDown = true;
                    return true;
                }
            }
        }
        return super.dispatchKeyEvent(event);
    }

    private void releaseReturn() {
        if (this.physicalReturnDown) {
            this.physicalReturnDown = false;
            GDGameInputProcessor.enqueueReturn(false);
        }
    }

    private void releaseSpace() {
        if (this.physicalSpaceDown) {
            this.physicalSpaceDown = false;
            GDGameInputProcessor.enqueueSpace(false);
        }
    }

    @Override
    public void onPause() {
        if (this.orientation instanceof RotationInput) {
            ((RotationInput) this.orientation).stop();
            if (GDInstructionState.orientationSource == this.orientation) {
                GDInstructionState.orientationSource = new GDInstructionState.OrientationSource();
            }
        }
        for (int index = 0; index < this.physicalLetters.length; index++) {
            if (this.physicalLetters[index]) {
                this.physicalLetters[index] = false;
                GDGameInputProcessor.enqueueLetter('A' + index, false);
            }
        }
        this.releaseSpace();
        this.releaseReturn();
        this.sendPendingTouch(0);
        super.onPause();
    }

    public GDGameAndroidActivityBase()
    {
        //super(new ProgressHelper(AndroidResources.id.progressbar));
        super(ProgressHelper.NULL_PROGRESS_HELPER);
        
        try
        {
            final GameAdStateBase gameAdState = 
                GameAdStateFactory.getInstance().getInstanceForApp(
                		GDGameSoftwareInfo.getInstance());

            gameAdState.setOkayToShowAds(true);
        }
        catch (Exception e)
        {
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
    }

//    protected void initOpenGL()
//    throws Exception
//    {
//        final OpenGLConfiguration openGLConfiguration = 
//            OpenGLConfiguration.getInstance();
//        openGLConfiguration.setOpenGL(true);
//        openGLConfiguration.write();        
//    }
    
    @Override
    protected void init()
    {
        super.init();

        AllBinaryAndroidGameInitializationUtil.init();
    }

    @Override
    protected void initViewIds() 
    throws Exception
    {
//        this.initOpenGL();
//
//        final Features features = Features.getInstance();
//
//        final OpenGLFeatureFactory openGLFeatureFactory
//                = OpenGLFeatureFactory.getInstance();
//
//        features.addDefault(openGLFeatureFactory.OPENGL_SURFACE_VIEW);
//        features.addDefault(openGLFeatureFactory.OPENGL_2D);
//
//        OpenGLESGraphicsFactory.getInstance().set(new AndroidDisplayOpenGLESGraphicsFactory());
        
        final AndroidResources androidResources = AndroidResources.getInstance();
        
        this.initViewIdsFromArrays(
                new int[] {
                        androidResources.id.gd,
                        androidResources.id.gd_gl
                }
                ,
                new int[] {
                        androidResources.layout.gd_layout,
                        androidResources.layout.gd_ad_overlay_layout,
                        //AndroidResources.layout.gd_ad_frame_layout,
                }
                ,
                new int[] {
                        androidResources.layout.gd_gl_layout,
                        //androidResources.layout.gd_min3d_layout,
                        //androidResources.layout.gd_gl_ad_overlay_layout,
                        //androidResources.layout.gd_min3d_ad_overlay_layout,
                        //androidResources.layout.gd_gl_ad_frame_layout,
                        //androidResources.layout.gd_min3d_ad_frame_layout,
                }
                ,
                false
                );
        
        this.setRootViewId(this.getViewId());
    }

    @Override
    public void onCreate(Bundle icicle)
    {
        try
        {
            logUtil.putF(commonStrings.START, this, CommonStateStrings.getInstance().CREATE);

            //final String UNLOCKED = "unlock_gd_levels";
            //InApplicationPurchaseFactory.getInstance().init(this, bundle);
            //InApplicationPurchaseFactory.getInstance().add(new LockableFeature(UNLOCKED));
            
            GDPointer.install(this.pointer);
            this.touchSlop = ViewConfiguration.get(this).getScaledTouchSlop();
            super.onCreate(icicle);

            if (this.isStartable())
            {
                this.setBackgrounds();
            }

            logUtil.putF(commonStrings.END, this, CommonStateStrings.getInstance().CREATE);
        } catch (Exception e)
        {
            logUtil.put(commonStrings.EXCEPTION, this, CommonStateStrings.getInstance().CREATE, e);
        }
    }

    @Override
    public void onStart()
    {
        try
        {
            logUtil.putF(commonStrings.START, this, CommonStateStrings.getInstance().START);

            super.onStart();

            super.onStartMidlet(new GDGameMIDletFactory());

            logUtil.putF(commonStrings.END, this, CommonStateStrings.getInstance().START);
        } catch (Exception e)
        {
            logUtil.put(commonStrings.EXCEPTION, this, CommonStateStrings.getInstance().START, e);
        }
    }

    /*
    public void onEvent(final AllBinaryEventObject eventObject)
    {
        class OpenGLSetup implements Runnable
        {
            public void run()
            {
                try
                {
                    logUtil.put(commonStrings.START, this, commonStrings.RUN);

                    AllBinaryMidletOpenGLESView view = (AllBinaryMidletOpenGLESView)
                    GDGameAndroidActivity.this.getView();
                    view.onEvent(eventObject);
                    
                    logUtil.put("End Runnable", this, commonStrings.RUN);
                }
                catch (Exception e)
                {
                    logUtil.put("Execption", this, commonStrings.RUN, e);
                }

            }
        }
        
        this.runOnUiThread(new OpenGLSetup());
    }
    */

    @Override
    public void initEmulator() throws Exception
    {
        super.initEmulator();

        if (!InitEmulatorFactory.getInstance().isInitEmulator())
        {
            logUtil.putF("Init Base GameFeatures", this, "initEmulator");

            Features features = Features.getInstance();
            
            GameConfigurationCentral gameConfigurationCentral = 
                GameConfigurationCentral.getInstance();

            /*
            gameConfigurationCentral.SCALE
                    .setMinValue(SmallIntegerSingletonFactory.getInstance(2));
            gameConfigurationCentral.SCALE
                    .setMaxValue(SmallIntegerSingletonFactory.getInstance(3));
            gameConfigurationCentral.SCALE
                    .setDefaultValue(SmallIntegerSingletonFactory
                            .getInstance(3));
            gameConfigurationCentral.SCALE.setDefault();
            */

            gameConfigurationCentral.VIBRATION.setDefaultValue(
                    SmallIntegerSingletonFactory.getInstance().getAt(1));
            gameConfigurationCentral.VIBRATION.setDefault();

            /*
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL
                    .setDefaultValue(SmallIntegerSingletonFactory
                            .getInstance(4));
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefault();

            */

            gameConfigurationCentral.SPEED.setDefaultValue(
                    SmallIntegerSingletonFactory.getInstance().getAt(9));
            gameConfigurationCentral.SPEED.setDefault();

            GraphicsFeatureFactory graphicsFeatureFactory = 
                GraphicsFeatureFactory.getInstance();
            
            features.addDefault(graphicsFeatureFactory.TRANSPARENT_IMAGE_CREATION);

            features.addDefault(graphicsFeatureFactory.IMAGE_GRAPHICS);

            // Only works for small - large causes unknown problem
            // GameFeatures.getInstance().addDefault(GameFeature.SPRITE_QUARTER_ROTATION_GRAPHICS);
            // Out of memory error
            // GameFeatures.getInstance().addDefault(GameFeature.SPRITE_FULL_ROTATION_GRAPHICS);
            features.addDefault(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS);

            // GameFeatures.getInstance().addDefault(GameFeature.HEALTH_BARS);
            // GameFeatures.getInstance().addDefault(GameFeature.DAMAGE_FLOATERS);

            // GameFeatures.getInstance().addDefault(GameFeature.DROPPED_ITEMS);

            features.addDefault(
                    GameFeatureFactory.getInstance().SOUND);

            SensorFeatureFactory sensorFeatureFactory = 
                SensorFeatureFactory.getInstance();

            features.removeDefault(sensorFeatureFactory.ORIENTATION_SENSORS);
            features.addDefault(sensorFeatureFactory.NO_ORIENTATION);
            
            InitEmulatorFactory.getInstance().setInitEmulator(true);
        }
    }

    public void setBackgrounds() throws Exception
    {
        logUtil.putF(commonStrings.START, this, "getBackground");

        final AndroidResources androidResources = AndroidResources.getInstance();
        
        ApplicationConfiguration reloadConfiguration = 
            ApplicationConfiguration.getInstance();
        
        Drawable drawable = this.getResources().getDrawable(
                androidResources.drawable.gd_wait_256_by_256);
        
        if (reloadConfiguration.isProgressBarView())
        {
            // Draws a big progress circle in front of image
            // this.getProgressHelper().getProgressBar().setBackgroundDrawable(drawable);
            // Hides progress circle under image

            this.getProgressHelper().getProgressBar().setIndeterminateDrawable(drawable);
        } else
        {
            DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();

            View view = this.getRootView();
            //displayInfo.setLastWidth(view.getWidth());
            //displayInfo.setLastHeight(view.getHeight());

            Bitmap bitmap =((BitmapDrawable)drawable).getBitmap();

            ABHashtable<Object, Object> hashtable = ImageCacheFactory.getInstance().getHashtableP();

            hashtable.put(AndroidBasicTitleProgressBar.RESOURCE, Image.createImageBitmap(bitmap));
            
            AndroidBasicTitleProgressBar.setBackgroundResource(
                    androidResources.drawable.gd_wait_256_by_256
                    );
        }
   }        
}
