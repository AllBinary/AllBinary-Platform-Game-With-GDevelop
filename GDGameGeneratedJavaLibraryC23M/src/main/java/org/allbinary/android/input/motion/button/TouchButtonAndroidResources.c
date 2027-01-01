// Generated Code Do Not Modify
#include "org/allbinary/android/input/motion/button/TouchButtonAndroidResources.h"


JAVA_REFS_OF(TouchButtonAndroidResources, &Init_refs, -1);



static void TouchButtonAndroidResources_staticInitBody(void) {
    Init_staticInit();
}

void TouchButtonAndroidResources_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.android.input.motion.button.TouchButtonAndroidResources", TouchButtonAndroidResources_staticInitBody);
}

void TouchButtonAndroidResources_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("TouchButtonAndroidResources", "Init");
    java_register_class_name("TouchButtonAndroidResources", "org.allbinary.android.input.motion.button.TouchButtonAndroidResources");
    java_register_method("TouchButtonAndroidResources", "<new>", (void*) TouchButtonAndroidResources_new);
    java_register_method("TouchButtonAndroidResources", "init", (void*) TouchButtonAndroidResources_initMethod);
    java_register_method("TouchButtonAndroidResources", "init()", (void*) TouchButtonAndroidResources_initMethod);
    java_register_method("TouchButtonAndroidResources", "init@1", (void*) TouchButtonAndroidResources_initMethod);
    registered = true;
}

void TouchButtonAndroidResources_init(TouchButtonAndroidResources* this) {
    TouchButtonAndroidResources_register();
    TouchButtonAndroidResources_staticInit();
    Init_init(&this->base);
}

TouchButtonAndroidResources* TouchButtonAndroidResources_new(void) {
    TouchButtonAndroidResources* this = JAVA_NEW(TouchButtonAndroidResources);
    TouchButtonAndroidResources_init(this);
    return this;
}


void TouchButtonAndroidResources_initMethod(TouchButtonAndroidResources* this) {
}

