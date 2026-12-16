// Generated Code Do Not Modify

class GDGameDesktopMIDlet : GDGameMIDlet, MicroemuMidletJOGLInterface
{
    int DEVICE_ID_GDGameDesktopMIDlet;
    AllMotionRecognizer@ motionRecognizer_GDGameDesktopMIDlet;
    bool dragged_GDGameDesktopMIDlet;

    // Java field initializers run after the super constructor
    void jfields_GDGameDesktopMIDlet()
    {
    this.DEVICE_ID_GDGameDesktopMIDlet = 0;
    @this.motionRecognizer_GDGameDesktopMIDlet = AllMotionRecognizer().jinit_AllMotionRecognizer();
    this.dragged_GDGameDesktopMIDlet = false;
    }
    

    GDGameDesktopMIDlet@ jinit_GDGameDesktopMIDlet()
    {
        this.jinit_GDGameMIDlet(GDGameClientInformationInterfaceFactory::getFactoryInstance());
        this.jfields_GDGameDesktopMIDlet();
        GDGameSoftwareInfo::setTempClientInformation(GDGameClientInformationInterfaceFactory::getFactoryInstance().getInstance());
        BasicMotionGesturesHandler@ motionGesturesHandler = this.motionRecognizer_GDGameDesktopMIDlet.getMotionGestureRecognizer().getMotionGesturesHandler();
        motionGesturesHandler.addListenerInterface(GameMotionGestureListener().jinit_GameMotionGestureListener(MotionGestureReceiveInterfaceFactory::getInstance()));
        motionGesturesHandler.addListenerInterface(GDGameMotionGestureListener().jinit_GDGameMotionGestureListener());
        DefaultGameInitializationListener().jinit_DefaultGameInitializationListener();
        return this;
    }
    

    void init()
    {
        try {
            LogUtil@ logUtil = LogUtil::getInstance();
            logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
            ResourceUtil::getInstance().setClassLoader(jclass_getClassLoader(jClassName(this)));
            Features@ features = Features::getInstance();
            GameFeatureFactory@ gameFeatureFactory = GameFeatureFactory::getInstance();
            InputFeatureFactory@ inputFeatureFactory = InputFeatureFactory::getInstance();
            GraphicsFeatureFactory@ graphicsFeatureFactory = GraphicsFeatureFactory::getInstance();
            SensorFeatureFactory@ sensorFeatureFactory = SensorFeatureFactory::getInstance();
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
            GameConfigurationCentral@ gameConfigurationCentral = GameConfigurationCentral::getInstance();
            SmallIntegerSingletonFactory@ smallIntegerSingletonFactory = SmallIntegerSingletonFactory::getInstance();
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
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            else { jthrow(jex0); }
        }
    }
    

    void stopAll()
    {
        try {
            Sounds().jinit_Sounds(EarlySoundsFactory::getInstance()).stopAll();
            Sounds().jinit_Sounds(GDGameSoundsFactory::getInstance()).stopAll();
        } catch {
            Throwable@ jex1 = jcatch();
            if (cast<Exception>(jex1) !is null) {
                Exception@ e = cast<Exception>(jex1);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stopAll", e);
            }
            else { jthrow(jex1); }
        }
    }
    

    void mouseClicked(int x, int y, int button)
    {
    }
    

    void mousePressed(int x, int y, int button)
    {
        try {
            this.motionRecognizer_GDGameDesktopMIDlet.processStartMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button);
        } catch {
            Throwable@ jex2 = jcatch();
            if (cast<Exception>(jex2) !is null) {
                Exception@ e = cast<Exception>(jex2);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mousePressed", e);
            }
            else { jthrow(jex2); }
        }
    }
    

    void mouseReleased(int x, int y, int button)
    {
        try {
            this.dragged_GDGameDesktopMIDlet = false;
            this.motionRecognizer_GDGameDesktopMIDlet.processEndMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button);
        } catch {
            Throwable@ jex3 = jcatch();
            if (cast<Exception>(jex3) !is null) {
                Exception@ e = cast<Exception>(jex3);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseReleased", e);
            }
            else { jthrow(jex3); }
        }
    }
    

    void mouseMoved(int x, int y, int button)
    {
        try {
            if (this.dragged_GDGameDesktopMIDlet) {
                this.motionRecognizer_GDGameDesktopMIDlet.processDraggedMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button);
            } else {
                this.motionRecognizer_GDGameDesktopMIDlet.processMovedMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button);
            }
        } catch {
            Throwable@ jex4 = jcatch();
            if (cast<Exception>(jex4) !is null) {
                Exception@ e = cast<Exception>(jex4);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
            }
            else { jthrow(jex4); }
        }
    }
    

    void mouseDragged(int x, int y, int button)
    {
        try {
            this.dragged_GDGameDesktopMIDlet = true;
            this.motionRecognizer_GDGameDesktopMIDlet.processDraggedMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button);
        } catch {
            Throwable@ jex5 = jcatch();
            if (cast<Exception>(jex5) !is null) {
                Exception@ e = cast<Exception>(jex5);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseDragged", e);
            }
            else { jthrow(jex5); }
        }
    }
    

    void mouseWheelMoved(int x, int y, int button)
    {
        try {
            this.motionRecognizer_GDGameDesktopMIDlet.processScrolledMotionEvent(x, y, this.DEVICE_ID_GDGameDesktopMIDlet, button);
        } catch {
            Throwable@ jex6 = jcatch();
            if (cast<Exception>(jex6) !is null) {
                Exception@ e = cast<Exception>(jex6);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseWheelMoved", e);
            }
            else { jthrow(jex6); }
        }
    }
}

