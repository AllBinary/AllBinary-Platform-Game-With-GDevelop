// Generated Code Do Not Modify
#include "org/allbinary/input/motion/button/GDGameNeededTouchButtonsBuilder.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/input/gyro/SensorGameUpdateProcessor.h"


static GDGameNeededTouchButtonsBuilder* GDGameNeededTouchButtonsBuilder_instance;



void GDGameNeededTouchButtonsBuilder_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameNeededTouchButtonsBuilder_instance = GDGameNeededTouchButtonsBuilder_new();
}

void GDGameNeededTouchButtonsBuilder_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameNeededTouchButtonsBuilder", "BaseTouchInput");
    java_register_method("GDGameNeededTouchButtonsBuilder", "<new>", (void*) GDGameNeededTouchButtonsBuilder_new);
    java_register_method("GDGameNeededTouchButtonsBuilder", "build", (void*) GDGameNeededTouchButtonsBuilder_build);
    java_register_method("GDGameNeededTouchButtonsBuilder", "build()", (void*) GDGameNeededTouchButtonsBuilder_build);
    java_register_method("GDGameNeededTouchButtonsBuilder", "build@1", (void*) GDGameNeededTouchButtonsBuilder_build);
}

static void GDGameNeededTouchButtonsBuilder_initFields(GDGameNeededTouchButtonsBuilder* this) {
    this->logUtil = LogUtil_getInstance();
}

void GDGameNeededTouchButtonsBuilder_init(GDGameNeededTouchButtonsBuilder* this) {
    GDGameNeededTouchButtonsBuilder_register();
    GDGameNeededTouchButtonsBuilder_staticInit();
    BaseTouchInput_init(&this->base);
    GDGameNeededTouchButtonsBuilder_initFields(this);
}

GDGameNeededTouchButtonsBuilder* GDGameNeededTouchButtonsBuilder_new(void) {
    GDGameNeededTouchButtonsBuilder* this = java_object_alloc(sizeof(GDGameNeededTouchButtonsBuilder), "GDGameNeededTouchButtonsBuilder");
    GDGameNeededTouchButtonsBuilder_init(this);
    return this;
}


BaseTouchInput* GDGameNeededTouchButtonsBuilder_getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor) {
    GDGameNeededTouchButtonsBuilder_staticInit();
        return (GDGameNeededTouchButtonsBuilder_staticInit(), GDGameNeededTouchButtonsBuilder_instance);
}


void GDGameNeededTouchButtonsBuilder_build(GDGameNeededTouchButtonsBuilder* this) {
        ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, this->base.commonStrings->START, this, "build"); });
}

