// Generated Code Do Not Modify
module GDGameMIDlet;

import jall;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_data_resource_ResourceUtil;
static import org_allbinary_game_canvas_GDGameSoftwareInfo;
static import org_allbinary_game_configuration_GameConfigurationCentral;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GameFeatureFactory;
static import org_allbinary_game_configuration_feature_GraphicsFeatureFactory;
static import org_allbinary_game_configuration_feature_InputFeatureFactory;
static import org_allbinary_game_configuration_feature_SensorFeatureFactory;
static import org_allbinary_input_motion_AllMotionRecognizer;
static import org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler;
static import org_allbinary_input_motion_gesture_observer_GDGameMotionGestureListener;
static import org_allbinary_input_motion_gesture_observer_MotionGestureReceiveInterfaceFactory;
static import org_allbinary_logic_math_SmallIntegerSingletonFactory;
static import org_allbinary_media_audio_EarlySoundsFactory;
static import org_allbinary_media_audio_Sounds;
static import org_allbinary_game_init_DefaultGameInitializationListener;
static import org_allbinary_input_motion_gesture_observer_GameMotionGestureListener;
static import org_allbinary_logic_system_security_licensing_GDGameClientInformationInterfaceFactory;
static import org_allbinary_media_audio_GDGameSoundsFactory;
static import org_microemu_app_MidletJOGLInterface;

class GDGameMIDlet : org_allbinary_game_GDGameMIDlet.GDGameMIDlet
{
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias ResourceUtil = org_allbinary_data_resource_ResourceUtil.ResourceUtil;
    alias GDGameSoftwareInfo = org_allbinary_game_canvas_GDGameSoftwareInfo.GDGameSoftwareInfo;
    alias GameConfigurationCentral = org_allbinary_game_configuration_GameConfigurationCentral.GameConfigurationCentral;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GameFeatureFactory = org_allbinary_game_configuration_feature_GameFeatureFactory.GameFeatureFactory;
    alias GraphicsFeatureFactory = org_allbinary_game_configuration_feature_GraphicsFeatureFactory.GraphicsFeatureFactory;
    alias InputFeatureFactory = org_allbinary_game_configuration_feature_InputFeatureFactory.InputFeatureFactory;
    alias SensorFeatureFactory = org_allbinary_game_configuration_feature_SensorFeatureFactory.SensorFeatureFactory;
    alias AllMotionRecognizer = org_allbinary_input_motion_AllMotionRecognizer.AllMotionRecognizer;
    alias BasicMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler.BasicMotionGesturesHandler;
    alias GDGameMotionGestureListener = org_allbinary_input_motion_gesture_observer_GDGameMotionGestureListener.GDGameMotionGestureListener;
    alias MotionGestureReceiveInterfaceFactory = org_allbinary_input_motion_gesture_observer_MotionGestureReceiveInterfaceFactory.MotionGestureReceiveInterfaceFactory;
    alias SmallIntegerSingletonFactory = org_allbinary_logic_math_SmallIntegerSingletonFactory.SmallIntegerSingletonFactory;
    alias EarlySoundsFactory = org_allbinary_media_audio_EarlySoundsFactory.EarlySoundsFactory;
    alias Sounds = org_allbinary_media_audio_Sounds.Sounds;
    alias DefaultGameInitializationListener = org_allbinary_game_init_DefaultGameInitializationListener.DefaultGameInitializationListener;
    alias GameMotionGestureListener = org_allbinary_input_motion_gesture_observer_GameMotionGestureListener.GameMotionGestureListener;
    alias GDGameClientInformationInterfaceFactory = org_allbinary_logic_system_security_licensing_GDGameClientInformationInterfaceFactory.GDGameClientInformationInterfaceFactory;
    alias GDGameSoundsFactory = org_allbinary_media_audio_GDGameSoundsFactory.GDGameSoundsFactory;
    alias MidletJOGLInterface = org_microemu_app_MidletJOGLInterface.MidletJOGLInterface;
    private int DEVICE_ID = 0; alias DEVICE_ID_jfield = DEVICE_ID;
    private AllMotionRecognizer motionRecognizer; alias motionRecognizer_jfield = motionRecognizer;
    private bool dragged = false; alias dragged_jfield = dragged;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameMIDlet()
{
    this.motionRecognizer = new AllMotionRecognizer();
        {
        }
        {
        }
}
    static if (__traits(hasMember, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "init_") && __traits(getOverloads, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "init_").length > 0) alias init_ = org_allbinary_game_GDGameMIDlet.GDGameMIDlet.init_;
    static if (__traits(hasMember, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "stopAll") && __traits(getOverloads, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "stopAll").length > 0) alias stopAll = org_allbinary_game_GDGameMIDlet.GDGameMIDlet.stopAll;
    static if (__traits(hasMember, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mouseClicked") && __traits(getOverloads, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mouseClicked").length > 0) alias mouseClicked = org_allbinary_game_GDGameMIDlet.GDGameMIDlet.mouseClicked;
    static if (__traits(hasMember, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mousePressed") && __traits(getOverloads, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mousePressed").length > 0) alias mousePressed = org_allbinary_game_GDGameMIDlet.GDGameMIDlet.mousePressed;
    static if (__traits(hasMember, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mouseReleased") && __traits(getOverloads, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mouseReleased").length > 0) alias mouseReleased = org_allbinary_game_GDGameMIDlet.GDGameMIDlet.mouseReleased;
    static if (__traits(hasMember, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mouseMoved") && __traits(getOverloads, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mouseMoved").length > 0) alias mouseMoved = org_allbinary_game_GDGameMIDlet.GDGameMIDlet.mouseMoved;
    static if (__traits(hasMember, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mouseDragged") && __traits(getOverloads, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mouseDragged").length > 0) alias mouseDragged = org_allbinary_game_GDGameMIDlet.GDGameMIDlet.mouseDragged;
    static if (__traits(hasMember, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mouseWheelMoved") && __traits(getOverloads, org_allbinary_game_GDGameMIDlet.GDGameMIDlet, "mouseWheelMoved").length > 0) alias mouseWheelMoved = org_allbinary_game_GDGameMIDlet.GDGameMIDlet.mouseWheelMoved;
    

    this()
    {
        super(GDGameClientInformationInterfaceFactory.getFactoryInstance());
        this.jfields_GDGameMIDlet();
        GDGameSoftwareInfo.setTempClientInformation(GDGameClientInformationInterfaceFactory.getFactoryInstance().getInstance());
        BasicMotionGesturesHandler motionGesturesHandler = this.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler();
        motionGesturesHandler.addListenerInterface(new GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance()));
        motionGesturesHandler.addListenerInterface(new GDGameMotionGestureListener());
        new DefaultGameInitializationListener();
    }
    

    override void init_()
    {
        try { try {
            LogUtil logUtil = LogUtil.getInstance();
            logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
            ResourceUtil.getInstance().setClassLoader(ClassLoader.getSystemClassLoader());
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
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }
    

    override void stopAll()
    {
        try { try {
            new Sounds(EarlySoundsFactory.getInstance()).stopAll();
            new Sounds(GDGameSoundsFactory.getInstance()).stopAll();
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stopAll", e);
        }
    }
    

    override void mouseClicked(int x, int y, int button)
    {
    }
    

    override void mousePressed(int x, int y, int button)
    {
        try { try {
            this.motionRecognizer.processStartMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mousePressed", e);
        }
    }
    

    override void mouseReleased(int x, int y, int button)
    {
        try { try {
            this.dragged = false;
            this.motionRecognizer.processEndMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseReleased", e);
        }
    }
    
    
    

    override void mouseMoved(int x, int y, int button)
    {
        try { try {
            if (this.dragged) {
                this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button);
            } else {
                this.motionRecognizer.processMovedMotionEvent(x, y, this.DEVICE_ID, button);
            }
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
        }
    }
    

    override void mouseDragged(int x, int y, int button)
    {
        try { try {
            this.dragged = true;
            this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseDragged", e);
        }
    }
    

    override void mouseWheelMoved(int x, int y, int button)
    {
        try { try {
            this.motionRecognizer.processScrolledMotionEvent(x, y, this.DEVICE_ID, button);
        } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseWheelMoved", e);
        }
    }
}

