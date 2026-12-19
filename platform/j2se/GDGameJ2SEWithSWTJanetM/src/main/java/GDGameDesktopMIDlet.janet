# Generated Code Do Not Modify

(import ./allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "./org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- ResourceUtil/jm_getInstance [& args] (JR/call jfile "./org/allbinary/data/resource/ResourceUtil" "jm_getInstance" args))
(defn- GDGameSoftwareInfo/jm_setTempClientInformation [& args] (JR/call jfile "./org/allbinary/game/canvas/GDGameSoftwareInfo" "jm_setTempClientInformation" args))
(defn- GameConfigurationCentral/jm_getInstance [& args] (JR/call jfile "./org/allbinary/game/configuration/GameConfigurationCentral" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "./org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameFeatureFactory/jm_getInstance [& args] (JR/call jfile "./org/allbinary/game/configuration/feature/GameFeatureFactory" "jm_getInstance" args))
(defn- GraphicsFeatureFactory/jm_getInstance [& args] (JR/call jfile "./org/allbinary/game/configuration/feature/GraphicsFeatureFactory" "jm_getInstance" args))
(defn- InputFeatureFactory/jm_getInstance [& args] (JR/call jfile "./org/allbinary/game/configuration/feature/InputFeatureFactory" "jm_getInstance" args))
(defn- SensorFeatureFactory/jm_getInstance [& args] (JR/call jfile "./org/allbinary/game/configuration/feature/SensorFeatureFactory" "jm_getInstance" args))
(defn- AllMotionRecognizer/jnew_0 [& args] (JR/call jfile "./org/allbinary/input/motion/AllMotionRecognizer" "jnew_0" args))
(defn- GDGameMotionGestureListener/jnew_0 [& args] (JR/call jfile "./org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener" "jnew_0" args))
(defn- MotionGestureReceiveInterfaceFactory/jm_getInstance [& args] (JR/call jfile "./org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "./org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- EarlySoundsFactory/jm_getInstance [& args] (JR/call jfile "./org/allbinary/media/audio/EarlySoundsFactory" "jm_getInstance" args))
(defn- Sounds/jnew_1 [& args] (JR/call jfile "./org/allbinary/media/audio/Sounds" "jnew_1" args))
(defn- DefaultGameInitializationListener/jnew_0 [& args] (JR/call jfile "./org/allbinary/game/init/DefaultGameInitializationListener" "jnew_0" args))
(defn- GameMotionGestureListener/jnew_1 [& args] (JR/call jfile "./org/allbinary/input/motion/gesture/observer/GameMotionGestureListener" "jnew_1" args))
(defn- GDGameClientInformationInterfaceFactory/jm_getFactoryInstance [& args] (JR/call jfile "./org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory" "jm_getFactoryInstance" args))
(defn- GDGameSoundsFactory/jm_getInstance [& args] (JR/call jfile "./org/allbinary/media/audio/GDGameSoundsFactory" "jm_getInstance" args))
(import ./org/allbinary/game/GDGameMIDlet :as org_allbinary_game_GDGameMIDlet)

# Java class GDGameDesktopMIDlet
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_stopAll nil)
(var jm_mouseClicked nil)
(var jm_mousePressed nil)
(var jm_mouseReleased nil)
(var jm_mouseMoved nil)
(var jm_mouseDragged nil)
(var jm_mouseWheelMoved nil)
(var jinitializer_1 nil)
(var jinitializer_2 nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDGameDesktopMIDlet" :jname "GDGameDesktopMIDlet" :f_DEVICE_ID 0 :f_motionRecognizer nil :f_dragged false} jproto))
        (JR/initReceiver this org_allbinary_game_GDGameMIDlet/jproto org_allbinary_game_GDGameMIDlet/jnew_1 (GDGameClientInformationInterfaceFactory/jm_getFactoryInstance))
    (put this :f_DEVICE_ID 0)
    (put this :f_motionRecognizer (AllMotionRecognizer/jnew_0))
    (put this :f_dragged false)
        (GDGameSoftwareInfo/jm_setTempClientInformation (JR/invoke (GDGameClientInformationInterfaceFactory/jm_getFactoryInstance) :jm_getInstance))
        (var _motionGesturesHandler (JR/invoke (JR/invoke (this :f_motionRecognizer) :jm_getMotionGestureRecognizer) :jm_getMotionGesturesHandler))
        (JR/invoke _motionGesturesHandler :jm_addListenerInterface (GameMotionGestureListener/jnew_1 (MotionGestureReceiveInterfaceFactory/jm_getInstance)))
        (JR/invoke _motionGesturesHandler :jm_addListenerInterface (GDGameMotionGestureListener/jnew_0))
        (DefaultGameInitializationListener/jnew_0)
    this))
    
(set jm_init (fn jm_init [this]
        (try
            (do
            (var _logUtil (LogUtil/jm_getInstance))
            (JR/invoke _logUtil :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_INIT))
            (JR/invoke (ResourceUtil/jm_getInstance) :jm_setClassLoader (JR/invoke (JR/classOf this) :jm_getClassLoader))
            (var _features (Features/jm_getInstance))
            (var _gameFeatureFactory (GameFeatureFactory/jm_getInstance))
            (var _inputFeatureFactory (InputFeatureFactory/jm_getInstance))
            (var _graphicsFeatureFactory (GraphicsFeatureFactory/jm_getInstance))
            (var _sensorFeatureFactory (SensorFeatureFactory/jm_getInstance))
            (JR/invoke _features :jm_removeDefault (_sensorFeatureFactory :f_ORIENTATION_SENSORS))
            (JR/invoke _features :jm_addDefault (_sensorFeatureFactory :f_NO_ORIENTATION))
            (JR/invoke _features :jm_addDefault (_graphicsFeatureFactory :f_IMAGE_GRAPHICS))
            (JR/invoke _features :jm_addDefault (_graphicsFeatureFactory :f_SPRITE_FULL_GRAPHICS))
            (JR/invoke _features :jm_addDefault (_gameFeatureFactory :f_HEALTH_BARS))
            (JR/invoke _features :jm_addDefault (_gameFeatureFactory :f_DAMAGE_FLOATERS))
            (JR/invoke _features :jm_addDefault (_gameFeatureFactory :f_DROPPED_ITEMS))
            (JR/invoke _features :jm_addDefault (_gameFeatureFactory :f_SOUND))
            (JR/invoke _features :jm_addDefault (_inputFeatureFactory :f_MULTI_KEY_PRESS))
            (JR/invoke _features :jm_addDefault (_inputFeatureFactory :f_REMOVE_DUPLICATE_KEY_PRESSES))
            (var _gameConfigurationCentral (GameConfigurationCentral/jm_getInstance))
            (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
            (JR/invoke (_gameConfigurationCentral :f_VIBRATION) :jm_setDefaultValue (JR/invoke _smallIntegerSingletonFactory :jm_getAt 0))
            (JR/invoke (_gameConfigurationCentral :f_VIBRATION) :jm_setDefault)
            (JR/invoke (_gameConfigurationCentral :f_SPEED_CHALLENGE_LEVEL) :jm_setDefaultValue (JR/invoke _smallIntegerSingletonFactory :jm_getAt 4))
            (JR/invoke (_gameConfigurationCentral :f_SPEED_CHALLENGE_LEVEL) :jm_setDefault)
            (JR/invoke (_gameConfigurationCentral :f_SPEED) :jm_setDefaultValue (JR/invoke _smallIntegerSingletonFactory :jm_getAt 9))
            (JR/invoke (_gameConfigurationCentral :f_SPEED) :jm_setDefault)
            (JR/invoke (_gameConfigurationCentral :f_PLAYER_INPUT_WAIT) :jm_setDefaultValue (JR/invoke _smallIntegerSingletonFactory :jm_getAt 0))
            (JR/invoke (_gameConfigurationCentral :f_PLAYER_INPUT_WAIT) :jm_setDefault)
            (JR/invoke (_gameConfigurationCentral :f_SCALE) :jm_setDefaultValue (JR/invoke _smallIntegerSingletonFactory :jm_getAt 3))
            (JR/invoke (_gameConfigurationCentral :f_SCALE) :jm_setDefault))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))))
    
(set jm_stopAll (fn jm_stopAll [this]
        (try
            (do
            (JR/invoke (Sounds/jnew_1 (EarlySoundsFactory/jm_getInstance)) :jm_stopAll)
            (JR/invoke (Sounds/jnew_1 (GDGameSoundsFactory/jm_getInstance)) :jm_stopAll))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "stopAll" _e))))))
    
(set jm_mouseClicked (fn jm_mouseClicked [this _x _y _button]
    nil))
    
(set jm_mousePressed (fn jm_mousePressed [this _x _y _button]
        (try
            (do
            (JR/invoke (this :f_motionRecognizer) :jm_processStartMotionEvent _x _y (this :f_DEVICE_ID) _button))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "mousePressed" _e))))))
    
(set jm_mouseReleased (fn jm_mouseReleased [this _x _y _button]
        (try
            (do
            (set (this :f_dragged) false)
            (JR/invoke (this :f_motionRecognizer) :jm_processEndMotionEvent _x _y (this :f_DEVICE_ID) _button))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "mouseReleased" _e))))))
    
(set jinitializer_1 (fn []
    nil))
    
(set jinitializer_2 (fn []
    nil))
    
(set jm_mouseMoved (fn jm_mouseMoved [this _x _y _button]
        (try
            (do
            (if (this :f_dragged)
                (do
                (JR/invoke (this :f_motionRecognizer) :jm_processDraggedMotionEvent _x _y (this :f_DEVICE_ID) _button))
                (do
                (JR/invoke (this :f_motionRecognizer) :jm_processMovedMotionEvent _x _y (this :f_DEVICE_ID) _button))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "mouseMoved" _e))))))
    
(set jm_mouseDragged (fn jm_mouseDragged [this _x _y _button]
        (try
            (do
            (set (this :f_dragged) true)
            (JR/invoke (this :f_motionRecognizer) :jm_processDraggedMotionEvent _x _y (this :f_DEVICE_ID) _button))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "mouseDragged" _e))))))
    
(set jm_mouseWheelMoved (fn jm_mouseWheelMoved [this _x _y _button]
        (try
            (do
            (JR/invoke (this :f_motionRecognizer) :jm_processScrolledMotionEvent _x _y (this :f_DEVICE_ID) _button))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "mouseWheelMoved" _e))))))

(set jproto (table/setproto @{:java-type "GDGameDesktopMIDlet" :java-interfaces ["MidletJOGLInterface" ] :jm_init jm_init :jm_init_0 jm_init :jm_stopAll jm_stopAll :jm_stopAll_0 jm_stopAll :jm_mouseClicked jm_mouseClicked :jm_mouseClicked_3 jm_mouseClicked :jm_mousePressed jm_mousePressed :jm_mousePressed_3 jm_mousePressed :jm_mouseReleased jm_mouseReleased :jm_mouseReleased_3 jm_mouseReleased :jm_mouseMoved jm_mouseMoved :jm_mouseMoved_3 jm_mouseMoved :jm_mouseDragged jm_mouseDragged :jm_mouseDragged_3 jm_mouseDragged :jm_mouseWheelMoved jm_mouseWheelMoved :jm_mouseWheelMoved_3 jm_mouseWheelMoved} org_allbinary_game_GDGameMIDlet/jproto))


