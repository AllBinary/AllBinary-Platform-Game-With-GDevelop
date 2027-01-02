// Generated Code Do Not Modify
#include "GDGameDesktopMIDlet.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/data/resource/ResourceUtil.h"
#include "org/allbinary/game/canvas/GDGameSoftwareInfo.h"
#include "org/allbinary/game/configuration/GameConfigurationCentral.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/configuration/feature/GameFeatureFactory.h"
#include "org/allbinary/game/configuration/feature/GraphicsFeatureFactory.h"
#include "org/allbinary/game/configuration/feature/InputFeatureFactory.h"
#include "org/allbinary/game/configuration/feature/SensorFeatureFactory.h"
#include "org/allbinary/input/motion/AllMotionRecognizer.h"
#include "org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler.h"
#include "org/allbinary/input/motion/gesture/observer/GDGameMotionGestureListener.h"
#include "org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory.h"
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#include "org/allbinary/media/audio/EarlySoundsFactory.h"
#include "org/allbinary/media/audio/Sounds.h"
#include "org/allbinary/game/init/DefaultGameInitializationListener.h"
#include "org/allbinary/input/motion/gesture/observer/GameMotionGestureListener.h"
#include "org/allbinary/logic/system/security/licensing/GDGameClientInformationInterfaceFactory.h"
#include "org/allbinary/media/audio/GDGameSoundsFactory.h"
#if __has_include("ClientInformationFactory.h")
#include "ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/ClientInformationFactory.h")
#include "org/allbinary/logic/communication/log/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/data/resource/ClientInformationFactory.h")
#include "org/allbinary/data/resource/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/ClientInformationFactory.h")
#include "org/allbinary/game/canvas/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/ClientInformationFactory.h")
#include "org/allbinary/game/configuration/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/ClientInformationFactory.h")
#include "org/allbinary/game/configuration/feature/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/ClientInformationFactory.h")
#include "org/allbinary/game/configuration/feature/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/ClientInformationFactory.h")
#include "org/allbinary/game/configuration/feature/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/ClientInformationFactory.h")
#include "org/allbinary/game/configuration/feature/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/ClientInformationFactory.h")
#include "org/allbinary/game/configuration/feature/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/ClientInformationFactory.h")
#include "org/allbinary/input/motion/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/ClientInformationFactory.h")
#include "org/allbinary/input/motion/gesture/observer/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/ClientInformationFactory.h")
#include "org/allbinary/input/motion/gesture/observer/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/ClientInformationFactory.h")
#include "org/allbinary/input/motion/gesture/observer/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/logic/math/ClientInformationFactory.h")
#include "org/allbinary/logic/math/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/ClientInformationFactory.h")
#include "org/allbinary/media/audio/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/ClientInformationFactory.h")
#include "org/allbinary/media/audio/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/game/init/ClientInformationFactory.h")
#include "org/allbinary/game/init/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/ClientInformationFactory.h")
#include "org/allbinary/input/motion/gesture/observer/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/ClientInformationFactory.h")
#include "org/allbinary/logic/system/security/licensing/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/media/audio/ClientInformationFactory.h")
#include "org/allbinary/media/audio/ClientInformationFactory.h"
#endif
#if __has_include("org/microemu/app/ClientInformationFactory.h")
#include "org/microemu/app/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/game/ClientInformationFactory.h")
#include "org/allbinary/game/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/ClientInformationFactory.h")
#include "org/allbinary/ClientInformationFactory.h"
#endif
#if __has_include("org/ClientInformationFactory.h")
#include "org/ClientInformationFactory.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/ClientInformationFactory.h")
#include "org/allbinary/logic/system/security/licensing/ClientInformationFactory.h"
#endif
#if __has_include("MotionGestureRecognizer.h")
#include "MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/MotionGestureRecognizer.h")
#include "org/allbinary/logic/communication/log/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/data/resource/MotionGestureRecognizer.h")
#include "org/allbinary/data/resource/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/game/canvas/MotionGestureRecognizer.h")
#include "org/allbinary/game/canvas/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/game/configuration/MotionGestureRecognizer.h")
#include "org/allbinary/game/configuration/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/MotionGestureRecognizer.h")
#include "org/allbinary/game/configuration/feature/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/MotionGestureRecognizer.h")
#include "org/allbinary/game/configuration/feature/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/MotionGestureRecognizer.h")
#include "org/allbinary/game/configuration/feature/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/MotionGestureRecognizer.h")
#include "org/allbinary/game/configuration/feature/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/MotionGestureRecognizer.h")
#include "org/allbinary/game/configuration/feature/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/input/motion/MotionGestureRecognizer.h")
#include "org/allbinary/input/motion/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureRecognizer.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureRecognizer.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureRecognizer.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/logic/math/MotionGestureRecognizer.h")
#include "org/allbinary/logic/math/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/media/audio/MotionGestureRecognizer.h")
#include "org/allbinary/media/audio/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/media/audio/MotionGestureRecognizer.h")
#include "org/allbinary/media/audio/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/game/init/MotionGestureRecognizer.h")
#include "org/allbinary/game/init/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/MotionGestureRecognizer.h")
#include "org/allbinary/input/motion/gesture/observer/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/MotionGestureRecognizer.h")
#include "org/allbinary/logic/system/security/licensing/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/media/audio/MotionGestureRecognizer.h")
#include "org/allbinary/media/audio/MotionGestureRecognizer.h"
#endif
#if __has_include("org/microemu/app/MotionGestureRecognizer.h")
#include "org/microemu/app/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/game/MotionGestureRecognizer.h")
#include "org/allbinary/game/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/MotionGestureRecognizer.h")
#include "org/allbinary/MotionGestureRecognizer.h"
#endif
#if __has_include("org/MotionGestureRecognizer.h")
#include "org/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/MotionGestureRecognizer.h")
#include "org/allbinary/input/motion/gesture/MotionGestureRecognizer.h"
#endif
#if __has_include("org/allbinary/data/resource/ResourceUtil.h")
#include "org/allbinary/data/resource/ResourceUtil.h"
#endif
#if __has_include("Class.h")
#include "Class.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/Class.h")
#include "org/allbinary/logic/communication/log/Class.h"
#endif
#if __has_include("org/allbinary/data/resource/Class.h")
#include "org/allbinary/data/resource/Class.h"
#endif
#if __has_include("org/allbinary/game/canvas/Class.h")
#include "org/allbinary/game/canvas/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/Class.h")
#include "org/allbinary/game/configuration/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Class.h")
#include "org/allbinary/game/configuration/feature/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Class.h")
#include "org/allbinary/game/configuration/feature/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Class.h")
#include "org/allbinary/game/configuration/feature/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Class.h")
#include "org/allbinary/game/configuration/feature/Class.h"
#endif
#if __has_include("org/allbinary/game/configuration/feature/Class.h")
#include "org/allbinary/game/configuration/feature/Class.h"
#endif
#if __has_include("org/allbinary/input/motion/Class.h")
#include "org/allbinary/input/motion/Class.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/Class.h")
#include "org/allbinary/input/motion/gesture/observer/Class.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/Class.h")
#include "org/allbinary/input/motion/gesture/observer/Class.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/Class.h")
#include "org/allbinary/input/motion/gesture/observer/Class.h"
#endif
#if __has_include("org/allbinary/logic/math/Class.h")
#include "org/allbinary/logic/math/Class.h"
#endif
#if __has_include("org/allbinary/media/audio/Class.h")
#include "org/allbinary/media/audio/Class.h"
#endif
#if __has_include("org/allbinary/media/audio/Class.h")
#include "org/allbinary/media/audio/Class.h"
#endif
#if __has_include("org/allbinary/game/init/Class.h")
#include "org/allbinary/game/init/Class.h"
#endif
#if __has_include("org/allbinary/input/motion/gesture/observer/Class.h")
#include "org/allbinary/input/motion/gesture/observer/Class.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/Class.h")
#include "org/allbinary/logic/system/security/licensing/Class.h"
#endif
#if __has_include("org/allbinary/media/audio/Class.h")
#include "org/allbinary/media/audio/Class.h"
#endif
#if __has_include("org/microemu/app/Class.h")
#include "org/microemu/app/Class.h"
#endif
#if __has_include("org/allbinary/game/Class.h")
#include "org/allbinary/game/Class.h"
#endif
#if __has_include("org/allbinary/Class.h")
#include "org/allbinary/Class.h"
#endif
#if __has_include("org/Class.h")
#include "org/Class.h"
#endif
#if __has_include("java/util/Class.h")
#include "java/util/Class.h"
#elif __has_include("java/io/Class.h")
#include "java/io/Class.h"
#elif __has_include("java/lang/reflect/Class.h")
#include "java/lang/reflect/Class.h"
#elif __has_include("java/net/Class.h")
#include "java/net/Class.h"
#endif

#if __has_include("org.h")
#include "org.h"
#endif

JAVA_REFS_OF(GDGameDesktopMIDlet, &GDGameMIDlet_refs, JAVA_FIELD_OFFSET(GDGameDesktopMIDlet, DEVICE_ID), JAVA_FIELD_OFFSET(GDGameDesktopMIDlet, motionRecognizer), JAVA_FIELD_OFFSET(GDGameDesktopMIDlet, dragged), -1);











static void GDGameDesktopMIDlet_staticInitBody(void) {
    GDGameMIDlet_staticInit();
}

void GDGameDesktopMIDlet_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "GDGameMIDlet", GDGameDesktopMIDlet_staticInitBody);
}

void GDGameDesktopMIDlet_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameDesktopMIDlet", "GDGameMIDlet");
    java_register_class_name("GDGameDesktopMIDlet", "GDGameMIDlet");
    java_register_interfaces("GDGameDesktopMIDlet", " MidletJOGLInterface ");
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
    registered = true;
}

static void GDGameDesktopMIDlet_initFields(GDGameDesktopMIDlet* this) {
    J_S(J_SET(this->DEVICE_ID, 0));
    J_S(J_SET(this->motionRecognizer, J_X(AllMotionRecognizer_new())));
    J_S(J_SET(this->dragged, false));
}


void GDGameDesktopMIDlet_init(GDGameDesktopMIDlet* this) {
    GDGameDesktopMIDlet_register();
    GDGameDesktopMIDlet_staticInit();
        J_S(GDGameMIDlet_init(&this->base, J_X(GDGameClientInformationInterfaceFactory_getFactoryInstance())));
        GDGameDesktopMIDlet_initFields(this);
        J_S(GDGameSoftwareInfo_setTempClientInformation(J_X(({ void* c23_receiver = (void*) (J_X(GDGameClientInformationInterfaceFactory_getFactoryInstance())); ((typeof(&ClientInformationFactory_getInstance)) java_virtual_method(c23_receiver, "getInstance", "getInstance()", (void*) &ClientInformationFactory_getInstance))(c23_receiver); }))));
        J_VAR(BasicMotionGesturesHandler*, motionGesturesHandler, J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_F(this->motionRecognizer)); ((typeof(&AllMotionRecognizer_getMotionGestureRecognizer)) java_virtual_method(c23_receiver, "getMotionGestureRecognizer", "getMotionGestureRecognizer()", (void*) &AllMotionRecognizer_getMotionGestureRecognizer))(c23_receiver); }))); ((typeof(&MotionGestureRecognizer_getMotionGesturesHandler)) java_virtual_method(c23_receiver, "getMotionGesturesHandler", "getMotionGesturesHandler()", (void*) &MotionGestureRecognizer_getMotionGesturesHandler))(c23_receiver); })));
        J_S(({ void* c23_receiver = (void*) (motionGesturesHandler); ((typeof(&BasicEventHandler_addListenerInterface)) java_virtual_method(c23_receiver, "addListenerInterface", "addListenerInterface(EventListenerInterface|)", (void*) &BasicEventHandler_addListenerInterface))(c23_receiver, J_X(({ GameMotionGestureListener_staticInit(); GameMotionGestureListener_new(J_X(MotionGestureReceiveInterfaceFactory_getInstance())); }))); }));
        J_S(({ void* c23_receiver = (void*) (motionGesturesHandler); ((typeof(&BasicEventHandler_addListenerInterface)) java_virtual_method(c23_receiver, "addListenerInterface", "addListenerInterface(EventListenerInterface|)", (void*) &BasicEventHandler_addListenerInterface))(c23_receiver, J_X(GDGameMotionGestureListener_new())); }));
        J_S(DefaultGameInitializationListener_new());
}

GDGameDesktopMIDlet* GDGameDesktopMIDlet_new(void) {
    GDGameDesktopMIDlet* this = JAVA_NEW(GDGameDesktopMIDlet);
    GDGameDesktopMIDlet_init(this);
    return this;
}


void GDGameDesktopMIDlet_initMethod(GDGameDesktopMIDlet* this) {
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            J_VAR(LogUtil*, logUtil, J_X(LogUtil_getInstance()));
            J_S(({ void* c23_receiver = (void*) (logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_L(J_F(this->base.base.base.base.base.base.commonStrings)->START), this, J_L(J_F(this->base.base.base.base.base.base.commonStrings)->INIT)); }));
            J_S(({ auto jo1 = J_X(J_X(ResourceUtil_getInstance())); ({ void* c23_receiver = (void*) (jo1); ((typeof(&ResourceUtil_setClassLoader)) java_virtual_method(c23_receiver, "setClassLoader", "setClassLoader(ClassLoader|)", (void*) &ResourceUtil_setClassLoader))(c23_receiver, J_X(Class_getClassLoader(J_X(java_class_of(this))))); }); }));
            J_VAR(Features*, features, J_X(Features_getInstance()));
            J_VAR(GameFeatureFactory*, gameFeatureFactory, J_X(GameFeatureFactory_getInstance()));
            J_VAR(InputFeatureFactory*, inputFeatureFactory, J_X(InputFeatureFactory_getInstance()));
            J_VAR(GraphicsFeatureFactory*, graphicsFeatureFactory, J_X(GraphicsFeatureFactory_getInstance()));
            J_VAR(SensorFeatureFactory*, sensorFeatureFactory, J_X(SensorFeatureFactory_getInstance()));
            J_S(({ void* c23_receiver = (void*) (features); ((typeof(&Features_removeDefault)) java_virtual_method(c23_receiver, "removeDefault", "removeDefault(Feature|)", (void*) &Features_removeDefault))(c23_receiver, J_F(sensorFeatureFactory->ORIENTATION_SENSORS)); }));
            J_S(({ void* c23_receiver = (void*) (features); ((typeof(&Features_addDefault)) java_virtual_method(c23_receiver, "addDefault", "addDefault(Feature|)", (void*) &Features_addDefault))(c23_receiver, J_F(sensorFeatureFactory->NO_ORIENTATION)); }));
            J_S(({ void* c23_receiver = (void*) (features); ((typeof(&Features_addDefault)) java_virtual_method(c23_receiver, "addDefault", "addDefault(Feature|)", (void*) &Features_addDefault))(c23_receiver, J_F(graphicsFeatureFactory->IMAGE_GRAPHICS)); }));
            J_S(({ void* c23_receiver = (void*) (features); ((typeof(&Features_addDefault)) java_virtual_method(c23_receiver, "addDefault", "addDefault(Feature|)", (void*) &Features_addDefault))(c23_receiver, J_F(graphicsFeatureFactory->SPRITE_FULL_GRAPHICS)); }));
            J_S(({ void* c23_receiver = (void*) (features); ((typeof(&Features_addDefault)) java_virtual_method(c23_receiver, "addDefault", "addDefault(Feature|)", (void*) &Features_addDefault))(c23_receiver, J_F(gameFeatureFactory->HEALTH_BARS)); }));
            J_S(({ void* c23_receiver = (void*) (features); ((typeof(&Features_addDefault)) java_virtual_method(c23_receiver, "addDefault", "addDefault(Feature|)", (void*) &Features_addDefault))(c23_receiver, J_F(gameFeatureFactory->DAMAGE_FLOATERS)); }));
            J_S(({ void* c23_receiver = (void*) (features); ((typeof(&Features_addDefault)) java_virtual_method(c23_receiver, "addDefault", "addDefault(Feature|)", (void*) &Features_addDefault))(c23_receiver, J_F(gameFeatureFactory->DROPPED_ITEMS)); }));
            J_S(({ void* c23_receiver = (void*) (features); ((typeof(&Features_addDefault)) java_virtual_method(c23_receiver, "addDefault", "addDefault(Feature|)", (void*) &Features_addDefault))(c23_receiver, J_F(gameFeatureFactory->SOUND)); }));
            J_S(({ void* c23_receiver = (void*) (features); ((typeof(&Features_addDefault)) java_virtual_method(c23_receiver, "addDefault", "addDefault(Feature|)", (void*) &Features_addDefault))(c23_receiver, J_F(inputFeatureFactory->MULTI_KEY_PRESS)); }));
            J_S(({ void* c23_receiver = (void*) (features); ((typeof(&Features_addDefault)) java_virtual_method(c23_receiver, "addDefault", "addDefault(Feature|)", (void*) &Features_addDefault))(c23_receiver, J_F(inputFeatureFactory->REMOVE_DUPLICATE_KEY_PRESSES)); }));
            J_VAR(GameConfigurationCentral*, gameConfigurationCentral, J_X(GameConfigurationCentral_getInstance()));
            J_VAR(SmallIntegerSingletonFactory*, smallIntegerSingletonFactory, J_X(SmallIntegerSingletonFactory_getInstance()));
            J_S(({ void* c23_receiver = (void*) (J_F(gameConfigurationCentral->VIBRATION)); ((typeof(&GameConfiguration_setDefaultValue)) java_virtual_method(c23_receiver, "setDefaultValue", "setDefaultValue(Integer|)", (void*) &GameConfiguration_setDefaultValue))(c23_receiver, J_X(({ void* c23_receiver = (void*) (smallIntegerSingletonFactory); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, 0); }))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(gameConfigurationCentral->VIBRATION)); ((typeof(&GameConfiguration_setDefault)) java_virtual_method(c23_receiver, "setDefault", "setDefault()", (void*) &GameConfiguration_setDefault))(c23_receiver); }));
            J_S(({ void* c23_receiver = (void*) (J_F(gameConfigurationCentral->SPEED_CHALLENGE_LEVEL)); ((typeof(&GameConfiguration_setDefaultValue)) java_virtual_method(c23_receiver, "setDefaultValue", "setDefaultValue(Integer|)", (void*) &GameConfiguration_setDefaultValue))(c23_receiver, J_X(({ void* c23_receiver = (void*) (smallIntegerSingletonFactory); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, 4); }))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(gameConfigurationCentral->SPEED_CHALLENGE_LEVEL)); ((typeof(&GameConfiguration_setDefault)) java_virtual_method(c23_receiver, "setDefault", "setDefault()", (void*) &GameConfiguration_setDefault))(c23_receiver); }));
            J_S(({ void* c23_receiver = (void*) (J_F(gameConfigurationCentral->SPEED)); ((typeof(&GameConfiguration_setDefaultValue)) java_virtual_method(c23_receiver, "setDefaultValue", "setDefaultValue(Integer|)", (void*) &GameConfiguration_setDefaultValue))(c23_receiver, J_X(({ void* c23_receiver = (void*) (smallIntegerSingletonFactory); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, 9); }))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(gameConfigurationCentral->SPEED)); ((typeof(&GameConfiguration_setDefault)) java_virtual_method(c23_receiver, "setDefault", "setDefault()", (void*) &GameConfiguration_setDefault))(c23_receiver); }));
            J_S(({ void* c23_receiver = (void*) (J_F(gameConfigurationCentral->PLAYER_INPUT_WAIT)); ((typeof(&GameConfiguration_setDefaultValue)) java_virtual_method(c23_receiver, "setDefaultValue", "setDefaultValue(Integer|)", (void*) &GameConfiguration_setDefaultValue))(c23_receiver, J_X(({ void* c23_receiver = (void*) (smallIntegerSingletonFactory); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, 0); }))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(gameConfigurationCentral->PLAYER_INPUT_WAIT)); ((typeof(&GameConfiguration_setDefault)) java_virtual_method(c23_receiver, "setDefault", "setDefault()", (void*) &GameConfiguration_setDefault))(c23_receiver); }));
            J_S(({ void* c23_receiver = (void*) (J_F(gameConfigurationCentral->SCALE)); ((typeof(&GameConfiguration_setDefaultValue)) java_virtual_method(c23_receiver, "setDefaultValue", "setDefaultValue(Integer|)", (void*) &GameConfiguration_setDefaultValue))(c23_receiver, J_X(({ void* c23_receiver = (void*) (smallIntegerSingletonFactory); ((typeof(&SmallIntegerSingletonFactory_getAt)) java_virtual_method(c23_receiver, "getAt", "getAt(int|)", (void*) &SmallIntegerSingletonFactory_getAt))(c23_receiver, 3); }))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(gameConfigurationCentral->SCALE)); ((typeof(&GameConfiguration_setDefault)) java_virtual_method(c23_receiver, "setDefault", "setDefault()", (void*) &GameConfiguration_setDefault))(c23_receiver); }));
        } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.base.base.base.base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.base.base.base.base.base.commonStrings)->EXCEPTION), this, J_L(J_F(this->base.base.base.base.base.base.commonStrings)->CONSTRUCTOR), e); }));
        } else { java_throw_exception(jtry1.exception); } }
}


void GDGameDesktopMIDlet_stopAll(GDGameDesktopMIDlet* this) {
        { JAVA_TRY_BEGIN(jtry2); if (setjmp(jtry2.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (J_X(({ Sounds_staticInit(); Sounds_new(J_X(EarlySoundsFactory_getInstance())); }))); ((typeof(&Sounds_stopAll)) java_virtual_method(c23_receiver, "stopAll", "stopAll()", (void*) &Sounds_stopAll))(c23_receiver); }));
            J_S(({ void* c23_receiver = (void*) (J_X(({ Sounds_staticInit(); Sounds_new(J_X(GDGameSoundsFactory_getInstance())); }))); ((typeof(&Sounds_stopAll)) java_virtual_method(c23_receiver, "stopAll", "stopAll()", (void*) &Sounds_stopAll))(c23_receiver); }));
        } else if (java_catches(&jtry2, "Exception")) { JAVA_CATCH_BEGIN(e, jtry2);
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.base.base.base.base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.base.base.base.base.base.commonStrings)->EXCEPTION), this, "stopAll", e); }));
        } else { java_throw_exception(jtry2.exception); } }
}


void GDGameDesktopMIDlet_mouseClicked(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
}


void GDGameDesktopMIDlet_mousePressed(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
        { JAVA_TRY_BEGIN(jtry3); if (setjmp(jtry3.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->motionRecognizer)); ((typeof(&AllMotionRecognizer_processStartMotionEvent)) java_virtual_method(c23_receiver, "processStartMotionEvent", "processStartMotionEvent(int|int|int|int|)", (void*) &AllMotionRecognizer_processStartMotionEvent))(c23_receiver, x, y, 0, button); }));
        } else if (java_catches(&jtry3, "Exception")) { JAVA_CATCH_BEGIN(e, jtry3);
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.base.base.base.base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.base.base.base.base.base.commonStrings)->EXCEPTION), this, "mousePressed", e); }));
        } else { java_throw_exception(jtry3.exception); } }
}


void GDGameDesktopMIDlet_mouseReleased(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
        { JAVA_TRY_BEGIN(jtry4); if (setjmp(jtry4.jumpBuffer) == 0) {
            J_S(J_SET(this->dragged, false));
            J_S(({ void* c23_receiver = (void*) (J_F(this->motionRecognizer)); ((typeof(&AllMotionRecognizer_processEndMotionEvent)) java_virtual_method(c23_receiver, "processEndMotionEvent", "processEndMotionEvent(int|int|int|int|)", (void*) &AllMotionRecognizer_processEndMotionEvent))(c23_receiver, x, y, 0, button); }));
        } else if (java_catches(&jtry4, "Exception")) { JAVA_CATCH_BEGIN(e, jtry4);
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.base.base.base.base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.base.base.base.base.base.commonStrings)->EXCEPTION), this, "mouseReleased", e); }));
        } else { java_throw_exception(jtry4.exception); } }
}




void GDGameDesktopMIDlet_mouseMoved(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
        { JAVA_TRY_BEGIN(jtry5); if (setjmp(jtry5.jumpBuffer) == 0) {
            if (J_F(this->dragged)) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->motionRecognizer)); ((typeof(&AllMotionRecognizer_processDraggedMotionEvent)) java_virtual_method(c23_receiver, "processDraggedMotionEvent", "processDraggedMotionEvent(int|int|int|int|)", (void*) &AllMotionRecognizer_processDraggedMotionEvent))(c23_receiver, x, y, 0, button); }));
            } else {
                J_S(({ void* c23_receiver = (void*) (J_F(this->motionRecognizer)); ((typeof(&AllMotionRecognizer_processMovedMotionEvent)) java_virtual_method(c23_receiver, "processMovedMotionEvent", "processMovedMotionEvent(int|int|int|int|)", (void*) &AllMotionRecognizer_processMovedMotionEvent))(c23_receiver, x, y, 0, button); }));
            }
        } else if (java_catches(&jtry5, "Exception")) { JAVA_CATCH_BEGIN(e, jtry5);
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.base.base.base.base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.base.base.base.base.base.commonStrings)->EXCEPTION), this, "mouseMoved", e); }));
        } else { java_throw_exception(jtry5.exception); } }
}


void GDGameDesktopMIDlet_mouseDragged(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
        { JAVA_TRY_BEGIN(jtry6); if (setjmp(jtry6.jumpBuffer) == 0) {
            J_S(J_SET(this->dragged, true));
            J_S(({ void* c23_receiver = (void*) (J_F(this->motionRecognizer)); ((typeof(&AllMotionRecognizer_processDraggedMotionEvent)) java_virtual_method(c23_receiver, "processDraggedMotionEvent", "processDraggedMotionEvent(int|int|int|int|)", (void*) &AllMotionRecognizer_processDraggedMotionEvent))(c23_receiver, x, y, 0, button); }));
        } else if (java_catches(&jtry6, "Exception")) { JAVA_CATCH_BEGIN(e, jtry6);
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.base.base.base.base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.base.base.base.base.base.commonStrings)->EXCEPTION), this, "mouseDragged", e); }));
        } else { java_throw_exception(jtry6.exception); } }
}


void GDGameDesktopMIDlet_mouseWheelMoved(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button) {
        { JAVA_TRY_BEGIN(jtry7); if (setjmp(jtry7.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->motionRecognizer)); ((typeof(&AllMotionRecognizer_processScrolledMotionEvent)) java_virtual_method(c23_receiver, "processScrolledMotionEvent", "processScrolledMotionEvent(int|int|int|int|)", (void*) &AllMotionRecognizer_processScrolledMotionEvent))(c23_receiver, x, y, 0, button); }));
        } else if (java_catches(&jtry7, "Exception")) { JAVA_CATCH_BEGIN(e, jtry7);
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.base.base.base.base.logUtil)); ((typeof(&LogUtil_put)) java_virtual_method(c23_receiver, "put", "put(String|Any|String|Any|)", (void*) &LogUtil_put))(c23_receiver, J_L(J_F(this->base.base.base.base.base.base.commonStrings)->EXCEPTION), this, "mouseWheelMoved", e); }));
        } else { java_throw_exception(jtry7.exception); } }
}

