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
// jref GDGameDesktopMIDlet motionRecognizer
GDGameDesktopMIDlet__sinit: i64 = 0;
GDGameDesktopMIDlet__clinit :: proc() -> i64 {
    if GDGameDesktopMIDlet__sinit != 0 { return jr_classInitAgain(GDGameDesktopMIDlet__sinit, "GDGameDesktopMIDlet"); }
    GDGameDesktopMIDlet__sinit = 1;
    GDGameMIDlet__clinit();
    if jexc != 0 { GDGameDesktopMIDlet__sinit = 2; }
    return 0;
}
GDGameDesktopMIDlet__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGameDesktopMIDlet__uset_DEVICE_ID(this, 0);
    jr_tpop(jfm);
    GDGameDesktopMIDlet__uset_motionRecognizer(this, AllMotionRecognizer__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    {
    }
    {
    }
    GDGameDesktopMIDlet__uset_dragged(this, 0);
    jr_tpop(jfm);
    return 0;
}
GDGameDesktopMIDlet__init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        GDGameMIDlet__init_1(this, (jx(GDGameClientInformationInterfaceFactory__s_getFactoryInstance_0()) or_break jbody));
        if jexc != 0 { return 0; }
        GDGameDesktopMIDlet__initFields(this);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
        GDGameSoftwareInfo__s_setTempClientInformation_1((jx(jm_getInstance_0((jx(GDGameClientInformationInterfaceFactory__s_getFactoryInstance_0()) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_motionGesturesHandler: i64 = jr_own(jm_getMotionGesturesHandler_0((jx(jm_getMotionGestureRecognizer_0(GDGameDesktopMIDlet__uget_motionRecognizer(this))) or_break jbody))); defer jr_ldrop(&l_motionGesturesHandler);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_addListenerInterface_1(l_motionGesturesHandler, (jx(GameMotionGestureListener__new_1((jx(MotionGestureReceiveInterfaceFactory__s_getInstance_0()) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_addListenerInterface_1(l_motionGesturesHandler, (jx(GDGameMotionGestureListener__new_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        DefaultGameInitializationListener__new_0();
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameDesktopMIDlet__new_0 :: proc() -> i64 {
    if GDGameDesktopMIDlet__sinit != 1 { GDGameDesktopMIDlet__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameDesktopMIDlet, jsize_GDGameDesktopMIDlet);
    GDGameDesktopMIDlet__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameDesktopMIDlet__m_init_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jtry_1: {
            l_logUtil: i64 = jr_own(LogUtil__s_getInstance_0()); defer jr_ldrop(&l_logUtil);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_putF_3(l_logUtil, jgetf_START(GDGameDesktopMIDlet__uget_commonStrings(this)), this, (jx(jgetf_INIT(GDGameDesktopMIDlet__uget_commonStrings(this))) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setClassLoader_1((jx(ResourceUtil__s_getInstance_0()) or_break jtry_1), (jx(jm_getClassLoader_0((jx(Object__m_getClass_0(this)) or_break jtry_1))) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_features: i64 = jr_own(Features__s_getInstance_0()); defer jr_ldrop(&l_features);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_gameFeatureFactory: i64 = jr_own(GameFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_gameFeatureFactory);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_inputFeatureFactory: i64 = jr_own(InputFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_inputFeatureFactory);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_graphicsFeatureFactory: i64 = jr_own(GraphicsFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_graphicsFeatureFactory);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_sensorFeatureFactory: i64 = jr_own(SensorFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_sensorFeatureFactory);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_removeDefault_1(l_features, (jx(jgetf_ORIENTATION_SENSORS(l_sensorFeatureFactory)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_addDefault_1(l_features, (jx(jgetf_NO_ORIENTATION(l_sensorFeatureFactory)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_addDefault_1(l_features, (jx(jgetf_IMAGE_GRAPHICS(l_graphicsFeatureFactory)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_addDefault_1(l_features, (jx(jgetf_SPRITE_FULL_GRAPHICS(l_graphicsFeatureFactory)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_addDefault_1(l_features, (jx(jgetf_HEALTH_BARS(l_gameFeatureFactory)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_addDefault_1(l_features, (jx(jgetf_DAMAGE_FLOATERS(l_gameFeatureFactory)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_addDefault_1(l_features, (jx(jgetf_DROPPED_ITEMS(l_gameFeatureFactory)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_addDefault_1(l_features, (jx(jgetf_SOUND(l_gameFeatureFactory)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_addDefault_1(l_features, (jx(jgetf_MULTI_KEY_PRESS(l_inputFeatureFactory)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_addDefault_1(l_features, (jx(jgetf_REMOVE_DUPLICATE_KEY_PRESSES(l_inputFeatureFactory)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_gameConfigurationCentral: i64 = jr_own(GameConfigurationCentral__s_getInstance_0()); defer jr_ldrop(&l_gameConfigurationCentral);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_smallIntegerSingletonFactory: i64 = jr_own(SmallIntegerSingletonFactory__s_getInstance_0()); defer jr_ldrop(&l_smallIntegerSingletonFactory);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setDefaultValue_1((jx(jgetf_VIBRATION(l_gameConfigurationCentral)) or_break jtry_1), (jx(jm_getAt_1(l_smallIntegerSingletonFactory, 0)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setDefault_0((jx(jgetf_VIBRATION(l_gameConfigurationCentral)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setDefaultValue_1((jx(jgetf_SPEED_CHALLENGE_LEVEL(l_gameConfigurationCentral)) or_break jtry_1), (jx(jm_getAt_1(l_smallIntegerSingletonFactory, 4)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setDefault_0((jx(jgetf_SPEED_CHALLENGE_LEVEL(l_gameConfigurationCentral)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setDefaultValue_1((jx(jgetf_SPEED(l_gameConfigurationCentral)) or_break jtry_1), (jx(jm_getAt_1(l_smallIntegerSingletonFactory, 9)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setDefault_0((jx(jgetf_SPEED(l_gameConfigurationCentral)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setDefaultValue_1((jx(jgetf_PLAYER_INPUT_WAIT(l_gameConfigurationCentral)) or_break jtry_1), (jx(jm_getAt_1(l_smallIntegerSingletonFactory, 0)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setDefault_0((jx(jgetf_PLAYER_INPUT_WAIT(l_gameConfigurationCentral)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setDefaultValue_1((jx(jgetf_SCALE(l_gameConfigurationCentral)) or_break jtry_1), (jx(jm_getAt_1(l_smallIntegerSingletonFactory, 3)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setDefault_0((jx(jgetf_SCALE(l_gameConfigurationCentral)) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this)), this, (jx(jgetf_CONSTRUCTOR(GDGameDesktopMIDlet__uget_commonStrings(this))) or_break jbody), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameDesktopMIDlet__m_stopAll_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        jtry_3: {
            jm_stopAll_0((jx(Sounds__new_1((jx(EarlySoundsFactory__s_getInstance_0()) or_break jtry_3))) or_break jtry_3));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_3; }
            jm_stopAll_0((jx(Sounds__new_1((jx(GDGameSoundsFactory__s_getInstance_0()) or_break jtry_3))) or_break jtry_3));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_3; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), (jx(jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this))) or_break jbody), this, jr_str("stopAll"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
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
    jfm := jr_enter();
    jbody: {
        jtry_5: {
            jm_processStartMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_5; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), (jx(jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this))) or_break jbody), this, jr_str("mousePressed"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameDesktopMIDlet__m_mouseReleased_3 :: proc(this: i64, p_x: i64, p_y: i64, p_button: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
    jfm := jr_enter();
    jbody: {
        jtry_7: {
            GDGameDesktopMIDlet__uset_dragged(this, 0);
            jr_tpop(jfm);
            jm_processEndMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_7; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), (jx(jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this))) or_break jbody), this, jr_str("mouseReleased"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameDesktopMIDlet__m_mouseMoved_3 :: proc(this: i64, p_x: i64, p_y: i64, p_button: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
    jfm := jr_enter();
    jbody: {
        jtry_9: {
            if jr_tv(jt(GDGameDesktopMIDlet__uget_dragged(this)), jfm) {
                jm_processDraggedMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_9; }
            } else {
                jm_processMovedMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_9; }
            }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), (jx(jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this))) or_break jbody), this, jr_str("mouseMoved"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameDesktopMIDlet__m_mouseDragged_3 :: proc(this: i64, p_x: i64, p_y: i64, p_button: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
    jfm := jr_enter();
    jbody: {
        jtry_11: {
            GDGameDesktopMIDlet__uset_dragged(this, 1);
            jr_tpop(jfm);
            jm_processDraggedMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_11; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), (jx(jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this))) or_break jbody), this, jr_str("mouseDragged"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGameDesktopMIDlet__m_mouseWheelMoved_3 :: proc(this: i64, p_x: i64, p_y: i64, p_button: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
    jfm := jr_enter();
    jbody: {
        jtry_13: {
            jm_processScrolledMotionEvent_4(GDGameDesktopMIDlet__uget_motionRecognizer(this), l_x, l_y, GDGameDesktopMIDlet__uget_DEVICE_ID(this), l_button);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_13; }
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jr_excTake(); defer jr_ldrop(&l_e); jr_tpop(jfm);
            jm_put_4(GDGameDesktopMIDlet__uget_logUtil(this), (jx(jgetf_EXCEPTION(GDGameDesktopMIDlet__uget_commonStrings(this))) or_break jbody), this, jr_str("mouseWheelMoved"), l_e);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}

