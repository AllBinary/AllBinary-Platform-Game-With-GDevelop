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




void GDGameNeededTouchButtonsBuilder_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameNeededTouchButtonsBuilder_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameNeededTouchButtonsBuilder", nullptr);
    java_register_method("GDGameNeededTouchButtonsBuilder", "<new>", (void*) GDGameNeededTouchButtonsBuilder_new);
}

void GDGameNeededTouchButtonsBuilder_init(GDGameNeededTouchButtonsBuilder* this) {
    GDGameNeededTouchButtonsBuilder_register();
    GDGameNeededTouchButtonsBuilder_staticInit();
}

GDGameNeededTouchButtonsBuilder* GDGameNeededTouchButtonsBuilder_new(void) {
    GDGameNeededTouchButtonsBuilder* this = java_object_alloc(sizeof(GDGameNeededTouchButtonsBuilder), "GDGameNeededTouchButtonsBuilder");
    GDGameNeededTouchButtonsBuilder_init(this);
    return this;
}


BaseTouchInput* GDGameNeededTouchButtonsBuilder_getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor) {
    GDGameNeededTouchButtonsBuilder_staticInit();
        if (({ void* c23_receiver = (void*) (sensorGameUpdateProcessor); ((typeof(&SensorGameUpdateProcessor_isAnySensor)) java_virtual_method(c23_receiver, "isAnySensor", "isAnySensor()", (void*) &SensorGameUpdateProcessor_isAnySensor))(c23_receiver); })) {
            return GDGameNeededWithSensorTouchButtonsBuilder_new();
        } else if (({ void* c23_receiver = (void*) (TouchScreenFactory_getInstance()); ((typeof(&TouchScreenFactory_isMultiTouch)) java_virtual_method(c23_receiver, "isMultiTouch", "isMultiTouch()", (void*) &TouchScreenFactory_isMultiTouch))(c23_receiver); })) {
            return GDGameNeededMultiTouchButtonsBuilder_new();
        } else {
            return GDGameNeededMultiTouchButtonsBuilder_new();
        }
}

