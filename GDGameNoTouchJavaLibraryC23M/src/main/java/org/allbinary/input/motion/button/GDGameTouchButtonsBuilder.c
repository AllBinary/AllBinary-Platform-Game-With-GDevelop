// Generated Code Do Not Modify
#include "org/allbinary/input/motion/button/GDGameTouchButtonsBuilder.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/input/gyro/SensorGameUpdateProcessor.h"


static GDGameTouchButtonsBuilder* GDGameTouchButtonsBuilder_instance;



void GDGameTouchButtonsBuilder_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDGameTouchButtonsBuilder_instance = GDGameTouchButtonsBuilder_new();
}

void GDGameTouchButtonsBuilder_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameTouchButtonsBuilder", "BaseTouchInput");
    java_register_method("GDGameTouchButtonsBuilder", "<new>", (void*) GDGameTouchButtonsBuilder_new);
    java_register_method("GDGameTouchButtonsBuilder", "build", (void*) GDGameTouchButtonsBuilder_build);
    java_register_method("GDGameTouchButtonsBuilder", "build()", (void*) GDGameTouchButtonsBuilder_build);
    java_register_method("GDGameTouchButtonsBuilder", "build@1", (void*) GDGameTouchButtonsBuilder_build);
}

static void GDGameTouchButtonsBuilder_initFields(GDGameTouchButtonsBuilder* this) {
    this->logUtil = LogUtil_getInstance();
}

void GDGameTouchButtonsBuilder_init(GDGameTouchButtonsBuilder* this) {
    GDGameTouchButtonsBuilder_register();
    GDGameTouchButtonsBuilder_staticInit();
    BaseTouchInput_init(&this->base);
    GDGameTouchButtonsBuilder_initFields(this);
}

GDGameTouchButtonsBuilder* GDGameTouchButtonsBuilder_new(void) {
    GDGameTouchButtonsBuilder* this = java_object_alloc(sizeof(GDGameTouchButtonsBuilder), "GDGameTouchButtonsBuilder");
    GDGameTouchButtonsBuilder_init(this);
    return this;
}


BaseTouchInput* GDGameTouchButtonsBuilder_getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor) {
    GDGameTouchButtonsBuilder_staticInit();
        return (GDGameTouchButtonsBuilder_staticInit(), GDGameTouchButtonsBuilder_instance);
}


void GDGameTouchButtonsBuilder_build(GDGameTouchButtonsBuilder* this) {
        ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, this->base.commonStrings->START, this, "build"); });
}

