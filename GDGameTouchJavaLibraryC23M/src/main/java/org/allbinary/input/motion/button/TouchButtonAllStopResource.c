// Generated Code Do Not Modify
#include "org/allbinary/input/motion/button/TouchButtonAllStopResource.h"


const char* TouchButtonAllStopResource_RESOURCE = "/touch_button_all_stop_64_by_64.png";
JAVA_REFS_OF(TouchButtonAllStopResource, nullptr, -1);


static void TouchButtonAllStopResource_staticInitBody(void) {
}

void TouchButtonAllStopResource_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.input.motion.button.TouchButtonAllStopResource", TouchButtonAllStopResource_staticInitBody);
}

void TouchButtonAllStopResource_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("TouchButtonAllStopResource", nullptr);
    java_register_class_name("TouchButtonAllStopResource", "org.allbinary.input.motion.button.TouchButtonAllStopResource");
    java_register_method("TouchButtonAllStopResource", "<new>", (void*) TouchButtonAllStopResource_new);
    registered = true;
}

void TouchButtonAllStopResource_init(TouchButtonAllStopResource* this) {
    TouchButtonAllStopResource_register();
    TouchButtonAllStopResource_staticInit();
}

TouchButtonAllStopResource* TouchButtonAllStopResource_new(void) {
    TouchButtonAllStopResource* this = JAVA_NEW(TouchButtonAllStopResource);
    TouchButtonAllStopResource_init(this);
    return this;
}

