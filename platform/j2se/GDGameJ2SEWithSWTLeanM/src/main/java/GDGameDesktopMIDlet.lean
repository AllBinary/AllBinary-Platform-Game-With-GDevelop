-- Generated Code Do Not Modify
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameDesktopMIDlet

def jinstanceinit0 (this : JV) : JM JV := do
    pure JV.null

def jinstanceinit1 (this : JV) : JM JV := do
    pure JV.null

def jfields (this : JV) : JM JV := do
    JR.setField this "DEVICE_ID_GDGameDesktopMIDlet" (JR.asI (JV.int 0))
    JR.setField this "motionRecognizer_GDGameDesktopMIDlet" (<- JR.new "AllMotionRecognizer" #[])
    let _ <- jinstanceinit0 this
    let _ <- jinstanceinit1 this
    JR.setField this "dragged_GDGameDesktopMIDlet" (JV.bool false)
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let mut l_logUtil : JV := (<- JR.callStatic "LogUtil" "getInstance_0" #[])
        let _ := (<- JR.call l_logUtil "putF_3" #[(<- JR.getField (<- JR.getInherited this "GDGameDesktopMIDlet" "commonStrings") "START"), this, (<- JR.getField (<- JR.getInherited this "GDGameDesktopMIDlet" "commonStrings") "INIT")])
        let _ := (<- JR.call (<- JR.callStatic "ResourceUtil" "getInstance_0" #[]) "setClassLoader_1" #[(<- JR.call (<- JR.callInherited this "GDGameDesktopMIDlet" "getClass_0" #[]) "getClassLoader_0" #[])])
        let mut l_features : JV := (<- JR.callStatic "Features" "getInstance_0" #[])
        let mut l_gameFeatureFactory : JV := (<- JR.callStatic "GameFeatureFactory" "getInstance_0" #[])
        let mut l_inputFeatureFactory : JV := (<- JR.callStatic "InputFeatureFactory" "getInstance_0" #[])
        let mut l_graphicsFeatureFactory : JV := (<- JR.callStatic "GraphicsFeatureFactory" "getInstance_0" #[])
        let mut l_sensorFeatureFactory : JV := (<- JR.callStatic "SensorFeatureFactory" "getInstance_0" #[])
        let _ := (<- JR.call l_features "removeDefault_1" #[(<- JR.getField l_sensorFeatureFactory "ORIENTATION_SENSORS")])
        let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.getField l_sensorFeatureFactory "NO_ORIENTATION")])
        let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.getField l_graphicsFeatureFactory "IMAGE_GRAPHICS")])
        let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.getField l_graphicsFeatureFactory "SPRITE_FULL_GRAPHICS")])
        let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.getField l_gameFeatureFactory "HEALTH_BARS")])
        let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.getField l_gameFeatureFactory "DAMAGE_FLOATERS")])
        let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.getField l_gameFeatureFactory "DROPPED_ITEMS")])
        let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.getField l_gameFeatureFactory "SOUND")])
        let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.getField l_inputFeatureFactory "MULTI_KEY_PRESS")])
        let _ := (<- JR.call l_features "addDefault_1" #[(<- JR.getField l_inputFeatureFactory "REMOVE_DUPLICATE_KEY_PRESSES")])
        let mut l_gameConfigurationCentral : JV := (<- JR.callStatic "GameConfigurationCentral" "getInstance_0" #[])
        let mut l_smallIntegerSingletonFactory : JV := (<- JR.callStatic "SmallIntegerSingletonFactory" "getInstance_0" #[])
        let _ := (<- JR.call (<- JR.getField l_gameConfigurationCentral "VIBRATION") "setDefaultValue_1" #[(<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 0)])])
        let _ := (<- JR.call (<- JR.getField l_gameConfigurationCentral "VIBRATION") "setDefault_0" #[])
        let _ := (<- JR.call (<- JR.getField l_gameConfigurationCentral "SPEED_CHALLENGE_LEVEL") "setDefaultValue_1" #[(<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 4)])])
        let _ := (<- JR.call (<- JR.getField l_gameConfigurationCentral "SPEED_CHALLENGE_LEVEL") "setDefault_0" #[])
        let _ := (<- JR.call (<- JR.getField l_gameConfigurationCentral "SPEED") "setDefaultValue_1" #[(<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 9)])])
        let _ := (<- JR.call (<- JR.getField l_gameConfigurationCentral "SPEED") "setDefault_0" #[])
        let _ := (<- JR.call (<- JR.getField l_gameConfigurationCentral "PLAYER_INPUT_WAIT") "setDefaultValue_1" #[(<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 0)])])
        let _ := (<- JR.call (<- JR.getField l_gameConfigurationCentral "PLAYER_INPUT_WAIT") "setDefault_0" #[])
        let _ := (<- JR.call (<- JR.getField l_gameConfigurationCentral "SCALE") "setDefaultValue_1" #[(<- JR.call l_smallIntegerSingletonFactory "getAt_1" #[(JV.int 3)])])
        let _ := (<- JR.call (<- JR.getField l_gameConfigurationCentral "SCALE") "setDefault_0" #[])
        pure ()
    catch jex0 =>
        if (<- JR.isInstanceOfAny jex0 #["Exception"]) then
            let mut l_e : JV := jex0
            let _ := (<- JR.call (<- JR.getInherited this "GDGameDesktopMIDlet" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameDesktopMIDlet" "commonStrings") "EXCEPTION"), this, (<- JR.getField (<- JR.getInherited this "GDGameDesktopMIDlet" "commonStrings") "CONSTRUCTOR"), l_e])
            pure ()
        else
            throw jex0
    pure JV.null


def m_stopAll_0 (this : JV) (jargs : Array JV) : JM JV := do
    try
        let _ := (<- JR.call (<- JR.new "Sounds" #[(<- JR.callStatic "EarlySoundsFactory" "getInstance_0" #[])]) "stopAll_0" #[])
        let _ := (<- JR.call (<- JR.new "Sounds" #[(<- JR.callStatic "GDGameSoundsFactory" "getInstance_0" #[])]) "stopAll_0" #[])
        pure ()
    catch jex1 =>
        if (<- JR.isInstanceOfAny jex1 #["Exception"]) then
            let mut l_e : JV := jex1
            let _ := (<- JR.call (<- JR.getInherited this "GDGameDesktopMIDlet" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameDesktopMIDlet" "commonStrings") "EXCEPTION"), this, (JV.str "stopAll"), l_e])
            pure ()
        else
            throw jex1
    pure JV.null


def m_mouseClicked_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_button : JV := (JR.asI (JR.arg jargs 2))
    pure JV.null


def m_mousePressed_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_button : JV := (JR.asI (JR.arg jargs 2))
    try
        let _ := (<- JR.call (<- JR.getField this "motionRecognizer_GDGameDesktopMIDlet") "processStartMotionEvent_4" #[l_x, l_y, (<- JR.getField this "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
        pure ()
    catch jex2 =>
        if (<- JR.isInstanceOfAny jex2 #["Exception"]) then
            let mut l_e : JV := jex2
            let _ := (<- JR.call (<- JR.getInherited this "GDGameDesktopMIDlet" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameDesktopMIDlet" "commonStrings") "EXCEPTION"), this, (JV.str "mousePressed"), l_e])
            pure ()
        else
            throw jex2
    pure JV.null


def m_mouseReleased_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_button : JV := (JR.asI (JR.arg jargs 2))
    try
        JR.setField this "dragged_GDGameDesktopMIDlet" (JV.bool false)
        let _ := (<- JR.call (<- JR.getField this "motionRecognizer_GDGameDesktopMIDlet") "processEndMotionEvent_4" #[l_x, l_y, (<- JR.getField this "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
        pure ()
    catch jex3 =>
        if (<- JR.isInstanceOfAny jex3 #["Exception"]) then
            let mut l_e : JV := jex3
            let _ := (<- JR.call (<- JR.getInherited this "GDGameDesktopMIDlet" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameDesktopMIDlet" "commonStrings") "EXCEPTION"), this, (JV.str "mouseReleased"), l_e])
            pure ()
        else
            throw jex3
    pure JV.null


def m_mouseMoved_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_button : JV := (JR.asI (JR.arg jargs 2))
    try
        if JR.truth (<- JR.getField this "dragged_GDGameDesktopMIDlet") then
            let _ := (<- JR.call (<- JR.getField this "motionRecognizer_GDGameDesktopMIDlet") "processDraggedMotionEvent_4" #[l_x, l_y, (<- JR.getField this "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
            pure ()
        else
            let _ := (<- JR.call (<- JR.getField this "motionRecognizer_GDGameDesktopMIDlet") "processMovedMotionEvent_4" #[l_x, l_y, (<- JR.getField this "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
            pure ()
        pure ()
    catch jex4 =>
        if (<- JR.isInstanceOfAny jex4 #["Exception"]) then
            let mut l_e : JV := jex4
            let _ := (<- JR.call (<- JR.getInherited this "GDGameDesktopMIDlet" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameDesktopMIDlet" "commonStrings") "EXCEPTION"), this, (JV.str "mouseMoved"), l_e])
            pure ()
        else
            throw jex4
    pure JV.null


def m_mouseDragged_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_button : JV := (JR.asI (JR.arg jargs 2))
    try
        JR.setField this "dragged_GDGameDesktopMIDlet" (JV.bool true)
        let _ := (<- JR.call (<- JR.getField this "motionRecognizer_GDGameDesktopMIDlet") "processDraggedMotionEvent_4" #[l_x, l_y, (<- JR.getField this "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
        pure ()
    catch jex5 =>
        if (<- JR.isInstanceOfAny jex5 #["Exception"]) then
            let mut l_e : JV := jex5
            let _ := (<- JR.call (<- JR.getInherited this "GDGameDesktopMIDlet" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameDesktopMIDlet" "commonStrings") "EXCEPTION"), this, (JV.str "mouseDragged"), l_e])
            pure ()
        else
            throw jex5
    pure JV.null


def m_mouseWheelMoved_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asI (JR.arg jargs 0))
    let mut l_y : JV := (JR.asI (JR.arg jargs 1))
    let mut l_button : JV := (JR.asI (JR.arg jargs 2))
    try
        let _ := (<- JR.call (<- JR.getField this "motionRecognizer_GDGameDesktopMIDlet") "processScrolledMotionEvent_4" #[l_x, l_y, (<- JR.getField this "DEVICE_ID_GDGameDesktopMIDlet"), l_button])
        pure ()
    catch jex6 =>
        if (<- JR.isInstanceOfAny jex6 #["Exception"]) then
            let mut l_e : JV := jex6
            let _ := (<- JR.call (<- JR.getInherited this "GDGameDesktopMIDlet" "logUtil") "put_4" #[(<- JR.getField (<- JR.getInherited this "GDGameDesktopMIDlet" "commonStrings") "EXCEPTION"), this, (JV.str "mouseWheelMoved"), l_e])
            pure ()
        else
            throw jex6
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "org.allbinary.game.GDGameMIDlet" this #[(<- JR.callStatic "GDGameClientInformationInterfaceFactory" "getFactoryInstance_0" #[])]
    let _ <- jfields this
    let _ := (<- JR.callStatic "GDGameSoftwareInfo" "setTempClientInformation_1" #[(<- JR.call (<- JR.callStatic "GDGameClientInformationInterfaceFactory" "getFactoryInstance_0" #[]) "getInstance_0" #[])])
    let mut l_motionGesturesHandler : JV := (<- JR.call (<- JR.call (<- JR.getField this "motionRecognizer_GDGameDesktopMIDlet") "getMotionGestureRecognizer_0" #[]) "getMotionGesturesHandler_0" #[])
    let _ := (<- JR.call l_motionGesturesHandler "addListenerInterface_1" #[(<- JR.new "GameMotionGestureListener" #[(<- JR.callStatic "MotionGestureReceiveInterfaceFactory" "getInstance_0" #[])])])
    let _ := (<- JR.call l_motionGesturesHandler "addListenerInterface_1" #[(<- JR.new "GDGameMotionGestureListener" #[])])
    let _ := (<- JR.new "DefaultGameInitializationListener" #[])
    pure this

initialize JR.registerClass {
    name := "GDGameDesktopMIDlet",
    javaName := "GDGameDesktopMIDlet",
    super := "org.allbinary.game.GDGameMIDlet",
    interfaces := #["MidletJOGLInterface"],
    isInterface := false,
    fields := #[("DEVICE_ID_GDGameDesktopMIDlet", (JV.int 0)), ("motionRecognizer_GDGameDesktopMIDlet", JV.null), ("dragged_GDGameDesktopMIDlet", (JV.bool false))],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("stopAll_0", #[], false, m_stopAll_0), 
        ("mouseClicked_3", #["int", "int", "int"], false, m_mouseClicked_3), 
        ("mousePressed_3", #["int", "int", "int"], false, m_mousePressed_3), 
        ("mouseReleased_3", #["int", "int", "int"], false, m_mouseReleased_3), 
        ("mouseMoved_3", #["int", "int", "int"], false, m_mouseMoved_3), 
        ("mouseDragged_3", #["int", "int", "int"], false, m_mouseDragged_3), 
        ("mouseWheelMoved_3", #["int", "int", "int"], false, m_mouseWheelMoved_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameDesktopMIDlet


