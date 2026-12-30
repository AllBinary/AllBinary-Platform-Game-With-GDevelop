// Generated Code Do Not Modify

::GDGameMIDlet <- class(::GDGameBaseMIDlet) {
    static jclassname = "GDGameMIDlet";
    static jpackage = "";
    static jinterfaces = " MidletJOGLInterface ";
    DEVICE_ID = 0;
    motionRecognizer = null;
    dragged = false;

    function initFields_GDGameMIDlet() {
        this.DEVICE_ID = 0;
        this.motionRecognizer = ::AllMotionRecognizer().jinit_AllMotionRecognizer_0();
        this.dragged = false;
        this.jinstanceinit0();
        this.jinstanceinit1();
    }
    

    function jinit_GDGameMIDlet_0() {
        ::GDGameBaseMIDlet.jinit_GDGameBaseMIDlet_1.call(this, ::GDGameClientInformationInterfaceFactory.getFactoryInstance_0());
        this.initFields_GDGameMIDlet();
        ::GDGameSoftwareInfo.setTempClientInformation_1(::GDGameClientInformationInterfaceFactory.getFactoryInstance_0().getInstance_0());
        local motionGesturesHandler = this.motionRecognizer.getMotionGestureRecognizer_0().getMotionGesturesHandler_0();
        motionGesturesHandler.addListenerInterface_1(::GameMotionGestureListener().jinit_GameMotionGestureListener_1(::MotionGestureReceiveInterfaceFactory.getInstance_0()));
        motionGesturesHandler.addListenerInterface_1(::GDGameMotionGestureListener().jinit_GDGameMotionGestureListener_0());
        ::DefaultGameInitializationListener().jinit_DefaultGameInitializationListener_0();
        return this;
    }
    

    function init_0() {
        try {
            local logUtil = ::LogUtil.getInstance_0();
            logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.INIT);
            ::ResourceUtil.getInstance_0().setClassLoader_1(::jcall(::jgetclass(this), "getClassLoader_0"));
            local features = ::Features.getInstance_0();
            local gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
            local inputFeatureFactory = ::InputFeatureFactory.getInstance_0();
            local graphicsFeatureFactory = ::GraphicsFeatureFactory.getInstance_0();
            local sensorFeatureFactory = ::SensorFeatureFactory.getInstance_0();
            features.removeDefault_1(sensorFeatureFactory.ORIENTATION_SENSORS);
            features.addDefault_1(sensorFeatureFactory.NO_ORIENTATION);
            features.addDefault_1(graphicsFeatureFactory.IMAGE_GRAPHICS);
            features.addDefault_1(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS);
            features.addDefault_1(gameFeatureFactory.HEALTH_BARS);
            features.addDefault_1(gameFeatureFactory.DAMAGE_FLOATERS);
            features.addDefault_1(gameFeatureFactory.DROPPED_ITEMS);
            features.addDefault_1(gameFeatureFactory.SOUND);
            features.addDefault_1(inputFeatureFactory.MULTI_KEY_PRESS);
            features.addDefault_1(inputFeatureFactory.REMOVE_DUPLICATE_KEY_PRESSES);
            local gameConfigurationCentral = ::GameConfigurationCentral.getInstance_0();
            local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
            gameConfigurationCentral.VIBRATION.setDefaultValue_1(smallIntegerSingletonFactory.getAt_1(0));
            gameConfigurationCentral.VIBRATION.setDefault_0();
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefaultValue_1(smallIntegerSingletonFactory.getAt_1(4));
            gameConfigurationCentral.SPEED_CHALLENGE_LEVEL.setDefault_0();
            gameConfigurationCentral.SPEED.setDefaultValue_1(smallIntegerSingletonFactory.getAt_1(9));
            gameConfigurationCentral.SPEED.setDefault_0();
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefaultValue_1(smallIntegerSingletonFactory.getAt_1(0));
            gameConfigurationCentral.PLAYER_INPUT_WAIT.setDefault_0();
            gameConfigurationCentral.SCALE.setDefaultValue_1(smallIntegerSingletonFactory.getAt_1(3));
            gameConfigurationCentral.SCALE.setDefault_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function stopAll_0() {
        try {
            ::Sounds().jinit_Sounds_1(::EarlySoundsFactory.getInstance_0()).stopAll_0();
            ::Sounds().jinit_Sounds_1(::GDGameSoundsFactory.getInstance_0()).stopAll_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "stopAll", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function mouseClicked_3(x, y, button) {
    }
    

    function mousePressed_3(x, y, button) {
        try {
            this.motionRecognizer.processStartMotionEvent_4(x, y, this.DEVICE_ID, button);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "mousePressed", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function mouseReleased_3(x, y, button) {
        try {
            this.dragged = false;
            this.motionRecognizer.processEndMotionEvent_4(x, y, this.DEVICE_ID, button);
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "mouseReleased", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function jinstanceinit0() {
    }
    

    function jinstanceinit1() {
    }
    

    function mouseMoved_3(x, y, button) {
        try {
            if (this.dragged) {
                this.motionRecognizer.processDraggedMotionEvent_4(x, y, this.DEVICE_ID, button);
            } else {
                this.motionRecognizer.processMovedMotionEvent_4(x, y, this.DEVICE_ID, button);
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function mouseDragged_3(x, y, button) {
        try {
            this.dragged = true;
            this.motionRecognizer.processDraggedMotionEvent_4(x, y, this.DEVICE_ID, button);
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "mouseDragged", e);
            } else {
                throw jcaught5;
            }
        }
    }
    

    function mouseWheelMoved_3(x, y, button) {
        try {
            this.motionRecognizer.processScrolledMotionEvent_4(x, y, this.DEVICE_ID, button);
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "mouseWheelMoved", e);
            } else {
                throw jcaught6;
            }
        }
    }
}


