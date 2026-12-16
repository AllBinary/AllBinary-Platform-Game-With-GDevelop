// Generated Code Do Not Modify
#include "org/allbinary/input/motion/button/TouchButtonAllStopResource.h"


const char* TouchButtonAllStopResource_RESOURCE = "/touch_button_all_stop_64_by_64.png";

void TouchButtonAllStopResource_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void TouchButtonAllStopResource_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("TouchButtonAllStopResource", nullptr);
    java_register_method("TouchButtonAllStopResource", "<new>", (void*) TouchButtonAllStopResource_new);
}

void TouchButtonAllStopResource_init(TouchButtonAllStopResource* this) {
    TouchButtonAllStopResource_register();
    TouchButtonAllStopResource_staticInit();
}

TouchButtonAllStopResource* TouchButtonAllStopResource_new(void) {
    TouchButtonAllStopResource* this = java_object_alloc(sizeof(TouchButtonAllStopResource), "TouchButtonAllStopResource");
    TouchButtonAllStopResource_init(this);
    return this;
}

