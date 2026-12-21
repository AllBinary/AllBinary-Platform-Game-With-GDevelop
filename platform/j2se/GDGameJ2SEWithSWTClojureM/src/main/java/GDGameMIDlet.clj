;; Generated Code Do Not Modify

(ns GDGameMIDlet)

(JR/register 'GDGameMIDlet 'GDGameMIDlet '[MidletJOGLInterface])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :DEVICE_ID 0)
  (JR/fdefault this :motionRecognizer nil)
  (JR/fdefault this :dragged false)
    (JR/fset this :DEVICE_ID 0)
    (JR/fset this :motionRecognizer (AllMotionRecognizer/jnew_0))
    (let []
        nil)
    (let []
        nil)
    (JR/fset this :dragged false)
  this)

    
(defn jinit_0 [this]
  (let [ l_motionGesturesHandler (volatile! nil)]
        (GDGameMIDlet/jinit_1 this (JR/scall 'GDGameClientInformationInterfaceFactory :jm_getFactoryInstance_0)) (jinitfields this)
        (JR/scall 'GDGameSoftwareInfo :jm_setTempClientInformation_1 (JR/invoke (JR/scall 'GDGameClientInformationInterfaceFactory :jm_getFactoryInstance_0) :jm_getInstance_0))
        (vreset! l_motionGesturesHandler (JR/invoke (JR/invoke (JR/fget this :motionRecognizer) :jm_getMotionGestureRecognizer_0) :jm_getMotionGesturesHandler_0))
        (JR/invoke @l_motionGesturesHandler :jm_addListenerInterface_1 (GameMotionGestureListener/jnew_1 (JR/scall 'MotionGestureReceiveInterfaceFactory :jm_getInstance_0)))
        (JR/invoke @l_motionGesturesHandler :jm_addListenerInterface_1 (GDGameMotionGestureListener/jnew_0))
        (DefaultGameInitializationListener/jnew_0))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameMIDlet)] (jinit_0 o) o))

    
(defn jm_init_0 [this]
  (let [ l_logUtil (volatile! nil) l_features (volatile! nil) l_gameFeatureFactory (volatile! nil) l_inputFeatureFactory (volatile! nil) l_graphicsFeatureFactory (volatile! nil) l_sensorFeatureFactory (volatile! nil) l_gameConfigurationCentral (volatile! nil) l_smallIntegerSingletonFactory (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_logUtil (JR/scall 'LogUtil :jm_getInstance_0))
            (JR/invoke @l_logUtil :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :INIT))
            (JR/invoke (JR/scall 'ResourceUtil :jm_getInstance_0) :jm_setClassLoader_1 (JR/invoke (JR/class-name this) :jm_getClassLoader_0))
            (vreset! l_features (JR/scall 'Features :jm_getInstance_0))
            (vreset! l_gameFeatureFactory (JR/scall 'GameFeatureFactory :jm_getInstance_0))
            (vreset! l_inputFeatureFactory (JR/scall 'InputFeatureFactory :jm_getInstance_0))
            (vreset! l_graphicsFeatureFactory (JR/scall 'GraphicsFeatureFactory :jm_getInstance_0))
            (vreset! l_sensorFeatureFactory (JR/scall 'SensorFeatureFactory :jm_getInstance_0))
            (JR/invoke @l_features :jm_removeDefault_1 (JR/fget @l_sensorFeatureFactory :ORIENTATION_SENSORS))
            (JR/invoke @l_features :jm_addDefault_1 (JR/fget @l_sensorFeatureFactory :NO_ORIENTATION))
            (JR/invoke @l_features :jm_addDefault_1 (JR/fget @l_graphicsFeatureFactory :IMAGE_GRAPHICS))
            (JR/invoke @l_features :jm_addDefault_1 (JR/fget @l_graphicsFeatureFactory :SPRITE_FULL_GRAPHICS))
            (JR/invoke @l_features :jm_addDefault_1 (JR/fget @l_gameFeatureFactory :HEALTH_BARS))
            (JR/invoke @l_features :jm_addDefault_1 (JR/fget @l_gameFeatureFactory :DAMAGE_FLOATERS))
            (JR/invoke @l_features :jm_addDefault_1 (JR/fget @l_gameFeatureFactory :DROPPED_ITEMS))
            (JR/invoke @l_features :jm_addDefault_1 (JR/fget @l_gameFeatureFactory :SOUND))
            (JR/invoke @l_features :jm_addDefault_1 (JR/fget @l_inputFeatureFactory :MULTI_KEY_PRESS))
            (JR/invoke @l_features :jm_addDefault_1 (JR/fget @l_inputFeatureFactory :REMOVE_DUPLICATE_KEY_PRESSES))
            (vreset! l_gameConfigurationCentral (JR/scall 'GameConfigurationCentral :jm_getInstance_0))
            (vreset! l_smallIntegerSingletonFactory (JR/scall 'SmallIntegerSingletonFactory :jm_getInstance_0))
            (JR/invoke (JR/fget @l_gameConfigurationCentral :VIBRATION) :jm_setDefaultValue_1 (JR/invoke @l_smallIntegerSingletonFactory :jm_getAt_1 0))
            (JR/invoke (JR/fget @l_gameConfigurationCentral :VIBRATION) :jm_setDefault_0)
            (JR/invoke (JR/fget @l_gameConfigurationCentral :SPEED_CHALLENGE_LEVEL) :jm_setDefaultValue_1 (JR/invoke @l_smallIntegerSingletonFactory :jm_getAt_1 4))
            (JR/invoke (JR/fget @l_gameConfigurationCentral :SPEED_CHALLENGE_LEVEL) :jm_setDefault_0)
            (JR/invoke (JR/fget @l_gameConfigurationCentral :SPEED) :jm_setDefaultValue_1 (JR/invoke @l_smallIntegerSingletonFactory :jm_getAt_1 9))
            (JR/invoke (JR/fget @l_gameConfigurationCentral :SPEED) :jm_setDefault_0)
            (JR/invoke (JR/fget @l_gameConfigurationCentral :PLAYER_INPUT_WAIT) :jm_setDefaultValue_1 (JR/invoke @l_smallIntegerSingletonFactory :jm_getAt_1 0))
            (JR/invoke (JR/fget @l_gameConfigurationCentral :PLAYER_INPUT_WAIT) :jm_setDefault_0)
            (JR/invoke (JR/fget @l_gameConfigurationCentral :SCALE) :jm_setDefaultValue_1 (JR/invoke @l_smallIntegerSingletonFactory :jm_getAt_1 3))
            (JR/invoke (JR/fget @l_gameConfigurationCentral :SCALE) :jm_setDefault_0))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR) @l_e)) :else (throw jt)))))))

    
(defn jm_stopAll_0 [this]
  (let [ l_e (volatile! nil)]
        (try (do
            (JR/invoke (Sounds/jnew_1 (JR/scall 'EarlySoundsFactory :jm_getInstance_0)) :jm_stopAll_0)
            (JR/invoke (Sounds/jnew_1 (JR/scall 'GDGameSoundsFactory :jm_getInstance_0)) :jm_stopAll_0))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "stopAll" @l_e)) :else (throw jt)))))))

    
(defn jm_mouseClicked_3 [this p_x p_y p_button]
  (let [ l_x p_x l_y p_y l_button p_button]
        nil))
(JR/signature 'GDGameMIDlet :jm_mouseClicked_3 "III" 'jm_mouseClicked_3)

    
(defn jm_mousePressed_3 [this p_x p_y p_button]
  (let [ l_x p_x l_y p_y l_button p_button l_e (volatile! nil)]
        (try (do
            (JR/invoke (JR/fget this :motionRecognizer) :jm_processStartMotionEvent_4 l_x l_y (JR/fget this :DEVICE_ID) l_button))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "mousePressed" @l_e)) :else (throw jt)))))))
(JR/signature 'GDGameMIDlet :jm_mousePressed_3 "III" 'jm_mousePressed_3)

    
(defn jm_mouseReleased_3 [this p_x p_y p_button]
  (let [ l_x p_x l_y p_y l_button p_button l_e (volatile! nil)]
        (try (do
            (JR/fset this :dragged false)
            (JR/invoke (JR/fget this :motionRecognizer) :jm_processEndMotionEvent_4 l_x l_y (JR/fget this :DEVICE_ID) l_button))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "mouseReleased" @l_e)) :else (throw jt)))))))
(JR/signature 'GDGameMIDlet :jm_mouseReleased_3 "III" 'jm_mouseReleased_3)

    
    
    
(defn jm_mouseMoved_3 [this p_x p_y p_button]
  (let [ l_x p_x l_y p_y l_button p_button l_e (volatile! nil)]
        (try (do
            (if (JR/fget this :dragged)
                (do
                (JR/invoke (JR/fget this :motionRecognizer) :jm_processDraggedMotionEvent_4 l_x l_y (JR/fget this :DEVICE_ID) l_button))
                (do
                (JR/invoke (JR/fget this :motionRecognizer) :jm_processMovedMotionEvent_4 l_x l_y (JR/fget this :DEVICE_ID) l_button))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "mouseMoved" @l_e)) :else (throw jt)))))))
(JR/signature 'GDGameMIDlet :jm_mouseMoved_3 "III" 'jm_mouseMoved_3)

    
(defn jm_mouseDragged_3 [this p_x p_y p_button]
  (let [ l_x p_x l_y p_y l_button p_button l_e (volatile! nil)]
        (try (do
            (JR/fset this :dragged true)
            (JR/invoke (JR/fget this :motionRecognizer) :jm_processDraggedMotionEvent_4 l_x l_y (JR/fget this :DEVICE_ID) l_button))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "mouseDragged" @l_e)) :else (throw jt)))))))
(JR/signature 'GDGameMIDlet :jm_mouseDragged_3 "III" 'jm_mouseDragged_3)

    
(defn jm_mouseWheelMoved_3 [this p_x p_y p_button]
  (let [ l_x p_x l_y p_y l_button p_button l_e (volatile! nil)]
        (try (do
            (JR/invoke (JR/fget this :motionRecognizer) :jm_processScrolledMotionEvent_4 l_x l_y (JR/fget this :DEVICE_ID) l_button))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "mouseWheelMoved" @l_e)) :else (throw jt)))))))
(JR/signature 'GDGameMIDlet :jm_mouseWheelMoved_3 "III" 'jm_mouseWheelMoved_3)



