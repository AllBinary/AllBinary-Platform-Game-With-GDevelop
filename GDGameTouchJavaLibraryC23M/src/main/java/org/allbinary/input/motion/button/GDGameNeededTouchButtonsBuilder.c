// Generated Code Do Not Modify
#include "org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder.h"
#include "org/allbinary/input/gyro/SensorGameUpdateProcessor.h"
#if __has_include("org/allbinary/input/motion/button/TouchScreenFactory.h")
#include "org/allbinary/input/motion/button/TouchScreenFactory.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameNeededMultiTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/GDGameNeededWithSensorTouchButtonsBuilder.h")
#include "org/allbinary/input/motion/button/GDGameNeededWithSensorTouchButtonsBuilder.h"
#endif
#if __has_include("org/allbinary/input/motion/button/BaseTouchInput.h")
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#endif


JAVA_REFS_OF(GDGameNeededTouchButtonsBuilder, nullptr, -1);



static void GDGameNeededTouchButtonsBuilder_staticInitBody(void) {
}

void GDGameNeededTouchButtonsBuilder_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder", GDGameNeededTouchButtonsBuilder_staticInitBody);
}

void GDGameNeededTouchButtonsBuilder_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameNeededTouchButtonsBuilder", nullptr);
    java_register_class_name("GDGameNeededTouchButtonsBuilder", "org.allbinary.input.motion.button.GDGameNeededTouchButtonsBuilder");
    java_register_method("GDGameNeededTouchButtonsBuilder", "<new>", (void*) GDGameNeededTouchButtonsBuilder_new);
    registered = true;
}

void GDGameNeededTouchButtonsBuilder_init(GDGameNeededTouchButtonsBuilder* this) {
    GDGameNeededTouchButtonsBuilder_register();
    GDGameNeededTouchButtonsBuilder_staticInit();
}

GDGameNeededTouchButtonsBuilder* GDGameNeededTouchButtonsBuilder_new(void) {
    GDGameNeededTouchButtonsBuilder* this = JAVA_NEW(GDGameNeededTouchButtonsBuilder);
    GDGameNeededTouchButtonsBuilder_init(this);
    return this;
}


BaseTouchInput* GDGameNeededTouchButtonsBuilder_getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor) {
    GDGameNeededTouchButtonsBuilder_staticInit();
        if (J_X(({ void* c23_receiver = (void*) (sensorGameUpdateProcessor); ((typeof(&SensorGameUpdateProcessor_isAnySensor)) java_virtual_method(c23_receiver, "isAnySensor", "isAnySensor()", (void*) &SensorGameUpdateProcessor_isAnySensor))(c23_receiver); }))) {
            return J_X(J_X(GDGameNeededWithSensorTouchButtonsBuilder_new()));
        } else if (J_X(({ void* c23_receiver = (void*) (J_X(TouchScreenFactory_getInstance())); ((typeof(&TouchScreenFactory_isMultiTouch)) java_virtual_method(c23_receiver, "isMultiTouch", "isMultiTouch()", (void*) &TouchScreenFactory_isMultiTouch))(c23_receiver); }))) {
            return J_X(J_X(GDGameNeededMultiTouchButtonsBuilder_new()));
        } else {
            return J_X(J_X(GDGameNeededMultiTouchButtonsBuilder_new()));
        }
}

