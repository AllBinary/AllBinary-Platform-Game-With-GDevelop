// Generated Code Do Not Modify
package allbinary
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.data.resource.ResourceUtil
// jimport org.allbinary.game.canvas.GDGameSoftwareInfo
// jimport org.allbinary.game.configuration.GameConfigurationCentral
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.configuration.feature.GameFeatureFactory
// jimport org.allbinary.game.configuration.feature.GraphicsFeatureFactory
// jimport org.allbinary.game.configuration.feature.InputFeatureFactory
// jimport org.allbinary.game.configuration.feature.SensorFeatureFactory
// jimport org.allbinary.input.motion.AllMotionRecognizer
// jimport org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
// jimport org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.media.audio.EarlySoundsFactory
// jimport org.allbinary.media.audio.Sounds
// jimport org.allbinary.game.init.DefaultGameInitializationListener
// jimport org.allbinary.input.motion.gesture.observer.GameMotionGestureListener
// jimport org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory
// jimport org.allbinary.media.audio.GDGameSoundsFactory
// jimport org.microemu.app.MidletJOGLInterface

// jclass GDGameDesktopMIDlet extends GDGameMIDlet implements MidletJOGLInterface
// jfield GDGameDesktopMIDlet DEVICE_ID motionRecognizer dragged
GDGameDesktopMIDlet__sinit: i64 = 0;
GDGameDesktopMIDlet__clinit :: proc() -> i64 {
    if GDGameDesktopMIDlet__sinit != 0 { return 0; }
    GDGameDesktopMIDlet__sinit = 1;
    GDGameDesktopMIDlet__clinit();
    return 0;
}
GDGameDesktopMIDlet__initFields :: proc(this: i64) -> i64 {
    GDGameDesktopMIDlet__uset_DEVICE_ID(this, 0);
    if jexc != 0 { return 0; }
    GDGameDesktopMIDlet__uset_motionRecognizer(this, AllMotionRecognizer__new_0());
    if jexc != 0 { return 0; }
    GDGameDesktopMIDlet__uset_dragged(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameDesktopMIDlet__init_0 :: proc(this: i64) -> i64 {
        GDGameMIDlet__init_1(this, GDGameClientInformationInterfaceFactory__s_getFactoryInstance_0());
        if jexc != 0 { return 0; }
        GDGameDesktopMIDlet__initFields(this);
        GDGameSoftwareInfo__s_setTempClientInformation_1(jm_getInstance_0(GDGameClientInformationInterfaceFactory__s_getFactoryInstance_0()));
        if jexc != 0 { return 0; }
        l_motionGesturesHandler: i64 = jm_getMotionGesturesHandler_0(jm_getMotionGestureRecognizer_0(GDGameDesktopMIDlet__uget_motionRecognizer(this)));
        if jexc != 0 { return 0; }
        jm_addListenerInterface_1(l_motionGesturesHandler, GameMotionGestureListener__new_1(MotionGestureReceiveInterfaceFactory__s_getInstance_0()));
        if jexc != 0 { return 0; }
        jm_addListenerInterface_1(l_motionGesturesHandler, GDGameMotionGestureListener__new_0());
        if jexc != 0 { return 0; }
        DefaultGameInitializationListener__new_0();
        if jexc != 0 { return 0; }
    return 0;
}
GDGameDesktopMIDlet__new_0 :: proc() -> i64 {
    GDGameDesktopMIDlet__clinit();
    this := jnew(jcid_GDGameDesktopMIDlet, jsize_GDGameDesktopMIDlet);
    GDGameDesktopMIDlet__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameDesktopMIDlet__m_init_0 :: proc(this: i64) -> i64 {
        for {
            l_logUtil: i64 = LogUtil__s_getInstance_0();
            if jexc != 0 { break; }
            jm_putF_3(l_logUtil, jgetf_START(GDGameDesktopMIDlet__uget_commonStrings(this)), this, jgetf_INIT(GDGameDesktopMIDlet__uget_commonStrings(this)));
            if jexc != 0 { break; }
            jm_setClassLoader_1(ResourceUtil__s_getInstance_0(), jm_getClassLoader_0(Object__m_getClass_0(this)));
            if jexc != 0 { break; }
            l_features: i64 = Features__s_getInstance_0();
            if jexc != 0 { break; }
            l_gameFeatureFactory: i64 = GameFeatureFactory__s_getInstance_0();
            if jexc != 0 { break; }
            l_inputFeatureFactory: i64 = InputFeatureFactory__s_getInstance_0();
            if jexc != 0 { break; }
            l_graphicsFeatureFactory: i64 = GraphicsFeatureFactory__s_getInstance_0();
            if jexc != 0 { break; }
            l_sensorFeatureFactory: i64 = SensorFeatureFactory__s_getInstance_0();
            if jexc != 0 { break; }
            jm_removeDefault_1(l_features, jgetf_ORIENTATION_SENSORS(l_sensorFeatureFactory));
            if jexc != 0 { break; }
            jm_addDefault_1(l_features, jgetf_NO_ORIENTATION(l_sensorFeatureFactory));
            if jexc != 0 { break; }
            jm_addDefault_1(l_features, jgetf_IMAGE_GRAPHICS(l_graphicsFeatureFactory));
            if jexc != 0 { break; }
            jm_addDefault_1(l_features, jgetf_SPRITE_FULL_GRAPHICS(l_graphicsFeatureFactory));
            if jexc != 0 { break; }
            jm_addDefault_1(l_features, jgetf_HEALTH_BARS(l_gameFeatureFactory));
            if jexc != 0 { break; }
            jm_addDefault_1(l_features, jgetf_DAMAGE_FLOATERS(l_gameFeatureFactory));
            if jexc != 0 { break; }
            jm_addDefault_1(l_features, jgetf_DROPPED_ITEMS(l_gameFeatureFactory));
            if jexc != 0 { break; }
            jm_addDefault_1(l_features, jgetf_SOUND(l_gameFeatureFactory));
            if jexc != 0 { break; }
            jm_addDefault_1(l_features, jgetf_MULTI_KEY_PRESS(l_inputFeatureFactory));
            if jexc != 0 { break; }
            jm_addDefault_1(l_features, jgetf_REMOVE_DUPLICATE_KEY_PRESSES(l_inputFeatureFactory));
            if jexc != 0 { break; }
            l_gameConfigurationCentral: i64 = GameConfigurationCentral__s_getInstance_0();
            if jexc != 0 { break; }
            l_smallIntegerSingletonFactory: i64 = SmallIntegerSingletonFactory__s_getInstance_0();
            if jexc != 0 { break; }
            jm_setDefaultValue_1(jgetf_VIBRATION(l_gameConfigurationCentral), jm_getAt_1(l_smallIntegerSingletonFactory, 0));
            if jexc != 0 { break; }
            jm_setDefault_0(jgetf_VIBRATION(l_gameConfigurationCentral));
            if jexc != 0 { break; }
            jm_setDefaultValue_1(jgetf_SPEED_CHALLENGE_LEVEL(l_gameConfigurationCentral), jm_getAt_1(l_smallIntegerSingletonFactory, 4));
            if jexc != 0 { break; }
            jm_setDefault_0(jgetf_SPEED_CHALLENGE_LEVEL(l_gameConfigurationCentral));
            if jexc != 0 { break; }
            jm_setDefaultValue_1(jgetf_SPEED(l_gameConfigurationCentral), jm_getAt_1(l_smallIntegerSingletonFactory, 9));
            if jexc != 0 { break; }
            jm_setDefault_0(jgetf_SPEED(l_gameConfigurationCentral));
            if jexc != 0 { break; }
            jm_setDefaultValue_1(jgetf_PLAYER_INPUT_WAIT(l_gameConfigurationCentral), jm_getAt_1(l_smallIntegerSingletonFactory, 0));
            if jexc != 0 { break; }
            jm_setDefault_0(jgetf_PLAYER_INPUT_WAIT(l_gameConfigurationCentral));
            if jexc != 0 { break; }
            jm_setDefaultValue_1(jgetf_SCALE(l_gameConfigurationCentral), jm_getAt_1(l_smallIntegerSingletonFactory, 3));
            if jexc != 0 { break; }
            jm_setDefault_0(jgetf_SCALE(l_gameConfigurationCentral));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDGameDesktopMIDlet__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameDesktopMIDlet__m_stopAll_0 :: proc(this: i64) -> i64 {
        for {
            jm_stopAll_0(Sounds__new_1(EarlySoundsFactory__s_getInstance_0()));
            if jexc != 0 { break; }
            jm_stopAll_0(Sounds__new_1(GDGameSoundsFactory__s_getInstance_0()));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this)), this, jr_str("stopAll"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameDesktopMIDlet__m_mouseClicked_3 :: proc(this: i64, p_x: i64, p_y: i64, p_button: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
    return 0;
}
GDGameDesktopMIDlet__m_mousePressed_3 :: proc(this: i64, p_x: i64, p_y: i64, p_button: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
        for {
            jm_processStartMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this)), this, jr_str("mousePressed"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameDesktopMIDlet__m_mouseReleased_3 :: proc(this: i64, p_x: i64, p_y: i64, p_button: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
        for {
            GDGameDesktopMIDlet__uset_dragged(this, 0);
            jm_processEndMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this)), this, jr_str("mouseReleased"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameDesktopMIDlet__m_mouseMoved_3 :: proc(this: i64, p_x: i64, p_y: i64, p_button: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
        for {
            if jt(GDGameDesktopMIDlet__uget_dragged(this)) {
                jm_processDraggedMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
                if jexc != 0 { break; }
            } else {
                jm_processMovedMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
                if jexc != 0 { break; }
            }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this)), this, jr_str("mouseMoved"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameDesktopMIDlet__m_mouseDragged_3 :: proc(this: i64, p_x: i64, p_y: i64, p_button: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
        for {
            GDGameDesktopMIDlet__uset_dragged(this, 1);
            jm_processDraggedMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this)), this, jr_str("mouseDragged"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameDesktopMIDlet__m_mouseWheelMoved_3 :: proc(this: i64, p_x: i64, p_y: i64, p_button: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
        for {
            jm_processScrolledMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this)), this, jr_str("mouseWheelMoved"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

