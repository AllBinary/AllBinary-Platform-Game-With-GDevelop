// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h")
#include "org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif


static GDSoftJoystickAnimationBehaviorBaseFactory* GDSoftJoystickAnimationBehaviorBaseFactory_instance;



void GDSoftJoystickAnimationBehaviorBaseFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDSoftJoystickAnimationBehaviorBaseFactory_instance = GDSoftJoystickAnimationBehaviorBaseFactory_new();
}

void GDSoftJoystickAnimationBehaviorBaseFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSoftJoystickAnimationBehaviorBaseFactory", "GDAnimationBehaviorBaseFactory");
    java_register_method("GDSoftJoystickAnimationBehaviorBaseFactory", "<new>", (void*) GDSoftJoystickAnimationBehaviorBaseFactory_new);
    java_register_method("GDSoftJoystickAnimationBehaviorBaseFactory", "create", (void*) GDSoftJoystickAnimationBehaviorBaseFactory_create);
    java_register_method("GDSoftJoystickAnimationBehaviorBaseFactory", "create()", (void*) GDSoftJoystickAnimationBehaviorBaseFactory_create);
    java_register_method("GDSoftJoystickAnimationBehaviorBaseFactory", "create@1", (void*) GDSoftJoystickAnimationBehaviorBaseFactory_create);
}

void GDSoftJoystickAnimationBehaviorBaseFactory_init(GDSoftJoystickAnimationBehaviorBaseFactory* this) {
    GDSoftJoystickAnimationBehaviorBaseFactory_register();
    GDSoftJoystickAnimationBehaviorBaseFactory_staticInit();
    GDAnimationBehaviorBaseFactory_init(&this->base);
}

GDSoftJoystickAnimationBehaviorBaseFactory* GDSoftJoystickAnimationBehaviorBaseFactory_new(void) {
    GDSoftJoystickAnimationBehaviorBaseFactory* this = java_object_alloc(sizeof(GDSoftJoystickAnimationBehaviorBaseFactory), "GDSoftJoystickAnimationBehaviorBaseFactory");
    GDSoftJoystickAnimationBehaviorBaseFactory_init(this);
    return this;
}


GDAnimationBehaviorBaseFactory* GDSoftJoystickAnimationBehaviorBaseFactory_getInstance(void) {
    GDSoftJoystickAnimationBehaviorBaseFactory_staticInit();
        return (GDSoftJoystickAnimationBehaviorBaseFactory_staticInit(), GDSoftJoystickAnimationBehaviorBaseFactory_instance);
}


GDAnimationBehaviorBase* GDSoftJoystickAnimationBehaviorBaseFactory_create(GDSoftJoystickAnimationBehaviorBaseFactory* this) {
        return GDSoftJoystickAnimationBehavior_new();
}

