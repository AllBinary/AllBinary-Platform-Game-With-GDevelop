// Generated Code Do Not Modify
#include "GDGameDesktopMIDlet.h"
#include <org/allbinary/string/CommonStrings.h>
#include <org/allbinary/logic/communication/log/LogUtil.h>
#include <org/allbinary/data/resource/ResourceUtil.h>
#include <org/allbinary/game/canvas/GDGameSoftwareInfo.h>
#include <org/allbinary/game/configuration/GameConfigurationCentral.h>
#include <org/allbinary/game/configuration/feature/Features.h>
#include <org/allbinary/game/configuration/feature/GameFeatureFactory.h>
#include <org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h>
#include <org/allbinary/game/configuration/feature/InputFeatureFactory.h>
#include <org/allbinary/game/configuration/feature/SensorFeatureFactory.h>
#include <org/allbinary/input/motion/AllMotionRecognizer.h>
#include <org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h>
#include <org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener.h>
#include <org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory.h>
#include <org/allbinary/logic/math/SmallIntegerSingletonFactory.h>
#include <org/allbinary/media/audio/EarlySoundsFactory.h>
#include <org/allbinary/media/audio/Sounds.h>
#include <org/allbinary/game/init/DefaultGameInitializationListener.h>
#include <org/allbinary/input/motion/gesture/observer/GameMotionGestureListener.h>
#include <org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h>
#include <org/allbinary/media/audio/GDGameSoundsFactory.h>
#if __has_include("org/allbinary/data/resource/ResourceUtil.h")
#include <org/allbinary/data/resource/ResourceUtil.h>
#endif

#if __has_include("org.h")
#include "org.h"
#endif











void GDGameDesktopMIDlet_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameDesktopMIDlet_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameDesktopMIDlet", "GDGameMIDlet");
    java_register_method("GDGameDesktopMIDlet", "<new>", (void*) GDGameDesktopMIDlet_new);
    java_register_method("GDGameDesktopMIDlet", "init", (void*) GDGameDesktopMIDlet_initMethod);
    java_register_method("GDGameDesktopMIDlet", "init()", (void*) GDGameDesktopMIDlet_initMethod);
    java_register_method("GDGameDesktopMIDlet", "init@1", (void*) GDGameDesktopMIDlet_initMethod);
    java_register_method("GDGameDesktopMIDlet", "stopAll", (void*) GDGameDesktopMIDlet_stopAll);
    java_register_method("GDGameDesktopMIDlet", "stopAll()", (void*) GDGameDesktopMIDlet_stopAll);
    java_register_method("GDGameDesktopMIDlet", "stopAll@1", (void*) GDGameDesktopMIDlet_stopAll);
    java_register_method("GDGameDesktopMIDlet", "mouseClicked", (void*) GDGameDesktopMIDlet_mouseClicked);
    java_register_method("GDGameDesktopMIDlet", "mouseClicked(int|int|int|)", (void*) GDGameDesktopMIDlet_mouseClicked);
    java_register_method("GDGameDesktopMIDlet", "mouseClicked@4", (void*) GDGameDesktopMIDlet_mouseClicked);
    java_register_method("GDGameDesktopMIDlet", "mousePressed", (void*) GDGameDesktopMIDlet_mousePressed);
    java_register_method("GDGameDesktopMIDlet", "mousePressed(int|int|int|)", (void*) GDGameDesktopMIDlet_mousePressed);
    java_register_method("GDGameDesktopMIDlet", "mousePressed@4", (void*) GDGameDesktopMIDlet_mousePressed);
    java_register_method("GDGameDesktopMIDlet", "mouseReleased", (void*) GDGameDesktopMIDlet_mouseReleased);
    java_register_method("GDGameDesktopMIDlet", "mouseReleased(int|int|int|)", (void*) GDGameDesktopMIDlet_mouseReleased);
    java_register_method("GDGameDesktopMIDlet", "mouseReleased@4", (void*) GDGameDesktopMIDlet_mouseReleased);
    java_register_method("GDGameDesktopMIDlet", "mouseMoved", (void*) GDGameDesktopMIDlet_mouseMoved);
    java_register_method("GDGameDesktopMIDlet", "mouseMoved(int|int|int|)", (void*) GDGameDesktopMIDlet_mouseMoved);
    java_register_method("GDGameDesktopMIDlet", "mouseMoved@4", (void*) GDGameDesktopMIDlet_mouseMoved);
    java_register_method("GDGameDesktopMIDlet", "mouseDragged", (void*) GDGameDesktopMIDlet_mouseDragged);
    java_register_method("GDGameDesktopMIDlet", "mouseDragged(int|int|int|)", (void*) GDGameDesktopMIDlet_mouseDragged);
    java_register_method("GDGameDesktopMIDlet", "mouseDragged@4", (void*) GDGameDesktopMIDlet_mouseDragged);
    java_register_method("GDGameDesktopMIDlet", "mouseWheelMoved", (void*) GDGameDesktopMIDlet_mouseWheelMoved);
    java_register_method("GDGameDesktopMIDlet", "mouseWheelMoved(int|int|int|)", (void*) GDGameDesktopMIDlet_mouseWheelMoved);
    java_register_method("GDGameDesktopMIDlet", "mouseWheelMoved@4", (void*) GDGameDesktopMIDlet_mouseWheelMoved);
}

static void GDGameDesktopMIDlet_initFields(GDGameDesktopMIDlet* this) {
    this->DEVICE_ID = 0;
    this->motionRecognizer = AllMotionRecognizer_new();
    this->dragged = false;
}


void GDGameDesktopMIDlet_init(GDGameDesktopMIDlet* this) {
    GDGameDesktopMIDlet_register();
    GDGameDesktopMIDlet_staticInit();
        GDGameMIDlet_init(&this->base, GDGameClientInformationInterfaceFactory_getFactoryInstance());
        GDGameDesktopMIDlet_initFields(this);
        GDGameSoftwareInfo_setTempClientInformation(JAVA_CALL(GDGameClientInformationInterfaceFactory_getFactoryInstance(), getInstance));
        BasicMotionGesturesHandler* motionGesturesHandler = JAVA_CALL(AllMotionRecognizer_getMotionGestureRecognizer(this->motionRecognizer), getMotionGesturesHandler);
        BasicMotionGesturesHandler_addListenerInterface(motionGesturesHandler, GameMotionGestureListener_new(MotionGestureReceiveInterfaceFactory_getInstance()));
        BasicMotionGesturesHandler_addListenerInterface(motionGesturesHandler, GDGameMotionGestureListener_new());
        DefaultGameInitializationListener_new();
}

GDGameDesktopMIDlet* GDGameDesktopMIDlet_new(void) {
    GDGameDesktopMIDlet* this = java_object_alloc(sizeof(GDGameDesktopMIDlet), "GDGameDesktopMIDlet");
    GDGameDesktopMIDlet_init(this);
    return this;
}


void GDGameDesktopMIDlet_initMethod(GDGameDesktopMIDlet* this) {
        JAVA_TRY_NAMED(c23_frame_N66654) {
            LogUtil* logUtil = LogUtil_getInstance();
            LogUtil_putF(logUtil, CommonStrings_getInstance()->START, this, CommonStrings_getInstance()->INIT);
            ResourceUtil_setClassLoader(ResourceUtil_getInstance(), Class_getClassLoader(java_class_of(this)));
            Features* features = Features_getInstance();
            GameFeatureFactory* gameFeatureFactory = GameFeatureFactory_getInstance();
            InputFeatureFactory* inputFeatureFactory = InputFeatureFactory_getInstance();
            GraphicsFeatureFactory* graphicsFeatureFactory = GraphicsFeatureFactory_getInstance();
            SensorFeatureFactory* sensorFeatureFactory = SensorFeatureFactory_getInstance();
            Features_removeDefault(features, sensorFeatureFactory->ORIENTATION_SENSORS);
            Features_addDefault(features, sensorFeatureFactory->NO_ORIENTATION);
            Features_addDefault(features, graphicsFeatureFactory->IMAGE_GRAPHICS);
            Features_addDefault(features, graphicsFeatureFactory->SPRITE_FULL_GRAPHICS);
            Features_addDefault(features, gameFeatureFactory->HEALTH_BARS);
            Features_addDefault(features, gameFeatureFactory->DAMAGE_FLOATERS);
            Features_addDefault(features, gameFeatureFactory->DROPPED_ITEMS);
            Features_addDefault(features, gameFeatureFactory->SOUND);
            Features_addDefault(features, inputFeatureFactory->MULTI_KEY_PRESS);
            Features_addDefault(features, inputFeatureFactory->REMOVE_DUPLICATE_KEY_PRESSES);
            GameConfigurationCentral* gameConfigurationCentral = GameConfigurationCentral_getInstance();
            SmallIntegerSingletonFactory* smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
            JAVA_CALL(gameConfigurationCentral->VIBRATION, setDefaultValue, SmallIntegerSingletonFactory_getAt(smallIntegerSingletonFactory, 0));
            JAVA_CALL(gameConfigurationCentral->VIBRATION, setDefault);
            JAVA_CALL(gameConfigurationCentral->SPEED_CHALLENGE_LEVEL, setDefaultValue, SmallIntegerSingletonFactory_getAt(smallIntegerSingletonFactory, 4));
            JAVA_CALL(gameConfigurationCentral->SPEED_CHALLENGE_LEVEL, setDefault);
            JAVA_CALL(gameConfigurationCentral->SPEED, setDefaultValue, SmallIntegerSingletonFactory_getAt(smallIntegerSingletonFactory, 9));
            JAVA_CALL(gameConfigurationCentral->SPEED, setDefault);
            JAVA_CALL(gameConfigurationCentral->PLAYER_INPUT_WAIT, setDefaultValue, SmallIntegerSingletonFactory_getAt(smallIntegerSingletonFactory, 0));
            JAVA_CALL(gameConfigurationCentral->PLAYER_INPUT_WAIT, setDefault);
            JAVA_CALL(gameConfigurationCentral->SCALE, setDefaultValue, SmallIntegerSingletonFactory_getAt(smallIntegerSingletonFactory, 3));
            JAVA_CALL(gameConfigurationCentral->SCALE, setDefault);
        } JAVA_CATCH(Exception, e) {
            LogUtil_put(LogUtil_getInstance(), CommonStrings_getInstance()->EXCEPTION, this, CommonStrings_getInstance()->CONSTRUCTOR, e);
        } JAVA_END_TRY;
}


void GDGameDesktopMIDlet_stopAll(GDGameDesktopMIDlet* this) {
        JAVA_TRY_NAMED(c23_frame_N68133) {
            Sounds_stopAll(Sounds_new(EarlySoundsFactory_getInstance()));
            Sounds_stopAll(Sounds_new(GDGameSoundsFactory_getInstance()));
        } JAVA_CATCH(Exception, e) {
            LogUtil_put(LogUtil_getInstance(), CommonStrings_getInstance()->EXCEPTION, this, "stopAll", e);
        } JAVA_END_TRY;
}


void GDGameDesktopMIDlet_mouseClicked(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
}


void GDGameDesktopMIDlet_mousePressed(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
        JAVA_TRY_NAMED(c23_frame_N68456) {
            AllMotionRecognizer_processStartMotionEvent(this->motionRecognizer, x, y, this->DEVICE_ID, button);
        } JAVA_CATCH(Exception, e) {
            LogUtil_put(LogUtil_getInstance(), CommonStrings_getInstance()->EXCEPTION, this, "mousePressed", e);
        } JAVA_END_TRY;
}


void GDGameDesktopMIDlet_mouseReleased(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
        JAVA_TRY_NAMED(c23_frame_N68726) {
            this->dragged = false;
            AllMotionRecognizer_processEndMotionEvent(this->motionRecognizer, x, y, this->DEVICE_ID, button);
        } JAVA_CATCH(Exception, e) {
            LogUtil_put(LogUtil_getInstance(), CommonStrings_getInstance()->EXCEPTION, this, "mouseReleased", e);
        } JAVA_END_TRY;
}




void GDGameDesktopMIDlet_mouseMoved(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
        JAVA_TRY_NAMED(c23_frame_N69044) {
            if (this->dragged) {
                AllMotionRecognizer_processDraggedMotionEvent(this->motionRecognizer, x, y, this->DEVICE_ID, button);
            } else {
                AllMotionRecognizer_processMovedMotionEvent(this->motionRecognizer, x, y, this->DEVICE_ID, button);
            }
        } JAVA_CATCH(Exception, e) {
            LogUtil_put(LogUtil_getInstance(), CommonStrings_getInstance()->EXCEPTION, this, "mouseMoved", e);
        } JAVA_END_TRY;
}


void GDGameDesktopMIDlet_mouseDragged(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
        JAVA_TRY_NAMED(c23_frame_N69434) {
            this->dragged = true;
            AllMotionRecognizer_processDraggedMotionEvent(this->motionRecognizer, x, y, this->DEVICE_ID, button);
        } JAVA_CATCH(Exception, e) {
            LogUtil_put(LogUtil_getInstance(), CommonStrings_getInstance()->EXCEPTION, this, "mouseDragged", e);
        } JAVA_END_TRY;
}


void GDGameDesktopMIDlet_mouseWheelMoved(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
        JAVA_TRY_NAMED(c23_frame_N69728) {
            AllMotionRecognizer_processScrolledMotionEvent(this->motionRecognizer, x, y, this->DEVICE_ID, button);
        } JAVA_CATCH(Exception, e) {
            LogUtil_put(LogUtil_getInstance(), CommonStrings_getInstance()->EXCEPTION, this, "mouseWheelMoved", e);
        } JAVA_END_TRY;
}

