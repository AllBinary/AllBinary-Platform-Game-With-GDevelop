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




void GDGameTouchButtonsBuilder_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameTouchButtonsBuilder_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameTouchButtonsBuilder", nullptr);
    java_register_method("GDGameTouchButtonsBuilder", "<new>", (void*) GDGameTouchButtonsBuilder_new);
}

void GDGameTouchButtonsBuilder_init(GDGameTouchButtonsBuilder* this) {
    GDGameTouchButtonsBuilder_register();
    GDGameTouchButtonsBuilder_staticInit();
}

GDGameTouchButtonsBuilder* GDGameTouchButtonsBuilder_new(void) {
    GDGameTouchButtonsBuilder* this = java_object_alloc(sizeof(GDGameTouchButtonsBuilder), "GDGameTouchButtonsBuilder");
    GDGameTouchButtonsBuilder_init(this);
    return this;
}


BaseTouchInput* GDGameTouchButtonsBuilder_getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor) {
    GDGameTouchButtonsBuilder_staticInit();
        if (({ void* c23_receiver = (void*) (sensorGameUpdateProcessor); ((typeof(&SensorGameUpdateProcessor_isAnySensor)) java_virtual_method(c23_receiver, "isAnySensor", "isAnySensor()", (void*) &SensorGameUpdateProcessor_isAnySensor))(c23_receiver); })) {
            return GDGameWithSensorTouchButtonsBuilder_new();
        } else if (({ void* c23_receiver = (void*) (TouchScreenFactory_getInstance()); ((typeof(&TouchScreenFactory_isMultiTouch)) java_virtual_method(c23_receiver, "isMultiTouch", "isMultiTouch()", (void*) &TouchScreenFactory_isMultiTouch))(c23_receiver); })) {
            return GDGameMultiTouchButtonsBuilder_new();
        } else {
            return GDGameMultiTouchButtonsBuilder_new();
        }
}

