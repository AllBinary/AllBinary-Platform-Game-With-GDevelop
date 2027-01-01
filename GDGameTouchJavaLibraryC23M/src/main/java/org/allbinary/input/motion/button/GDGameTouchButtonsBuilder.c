// Generated Code Do Not Modify
#include "org/allbinary/input/motion/button/GDGameTouchButtonsBuilder.h"
#include "org/allbinary/input/gyro/SensorGameUpdateProcessor.h"
#if __has_include("org/allbinary/input/motion/button/TouchScreenFactory.h")
#include "org/allbinary/input/motion/button/TouchScreenFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameMultiTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameMultiTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameWithSensorTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameWithSensorTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BaseTouchInput.h")
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#endif


JAVA_REFS_OF(GDGameTouchButtonsBuilder, nullptr, -1);



static void GDGameTouchButtonsBuilder_staticInitBody(void) {
}

void GDGameTouchButtonsBuilder_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder", GDGameTouchButtonsBuilder_staticInitBody);
}

void GDGameTouchButtonsBuilder_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameTouchButtonsBuilder", nullptr);
    java_register_class_name("GDGameTouchButtonsBuilder", "org.allbinary.input.motion.button.GDGameTouchButtonsBuilder");
    java_register_method("GDGameTouchButtonsBuilder", "<new>", (void*) GDGameTouchButtonsBuilder_new);
    registered = true;
}

void GDGameTouchButtonsBuilder_init(GDGameTouchButtonsBuilder* this) {
    GDGameTouchButtonsBuilder_register();
    GDGameTouchButtonsBuilder_staticInit();
}

GDGameTouchButtonsBuilder* GDGameTouchButtonsBuilder_new(void) {
    GDGameTouchButtonsBuilder* this = JAVA_NEW(GDGameTouchButtonsBuilder);
    GDGameTouchButtonsBuilder_init(this);
    return this;
}


BaseTouchInput* GDGameTouchButtonsBuilder_getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor) {
    GDGameTouchButtonsBuilder_staticInit();
        if (J_X(({ void* c23_receiver = (void*) (sensorGameUpdateProcessor); ((typeof(&SensorGameUpdateProcessor_isAnySensor)) java_virtual_method(c23_receiver, "isAnySensor", "isAnySensor()", (void*) &SensorGameUpdateProcessor_isAnySensor))(c23_receiver); }))) {
            return J_X(J_X(GDGameWithSensorTouchButtonsBuilder_new()));
        } else if (J_X(({ void* c23_receiver = (void*) (J_X(TouchScreenFactory_getInstance())); ((typeof(&TouchScreenFactory_isMultiTouch)) java_virtual_method(c23_receiver, "isMultiTouch", "isMultiTouch()", (void*) &TouchScreenFactory_isMultiTouch))(c23_receiver); }))) {
            return J_X(J_X(GDGameMultiTouchButtonsBuilder_new()));
        } else {
            return J_X(J_X(GDGameMultiTouchButtonsBuilder_new()));
        }
}

