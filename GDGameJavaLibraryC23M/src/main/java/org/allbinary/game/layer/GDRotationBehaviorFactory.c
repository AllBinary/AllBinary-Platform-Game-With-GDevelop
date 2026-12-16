// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDRotationBehaviorFactory.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRotationBehavior.h")
#include "org/allbinary/game/layer/GDRotationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif


static GDRotationBehaviorFactory* GDRotationBehaviorFactory_instance;



void GDRotationBehaviorFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDRotationBehaviorFactory_instance = GDRotationBehaviorFactory_new();
}

void GDRotationBehaviorFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDRotationBehaviorFactory", "GDAnimationBehaviorBaseFactory");
    java_register_method("GDRotationBehaviorFactory", "<new>", (void*) GDRotationBehaviorFactory_new);
    java_register_method("GDRotationBehaviorFactory", "create", (void*) GDRotationBehaviorFactory_create);
    java_register_method("GDRotationBehaviorFactory", "create()", (void*) GDRotationBehaviorFactory_create);
    java_register_method("GDRotationBehaviorFactory", "create@1", (void*) GDRotationBehaviorFactory_create);
}

void GDRotationBehaviorFactory_init(GDRotationBehaviorFactory* this) {
    GDRotationBehaviorFactory_register();
    GDRotationBehaviorFactory_staticInit();
    GDAnimationBehaviorBaseFactory_init(&this->base);
}

GDRotationBehaviorFactory* GDRotationBehaviorFactory_new(void) {
    GDRotationBehaviorFactory* this = java_object_alloc(sizeof(GDRotationBehaviorFactory), "GDRotationBehaviorFactory");
    GDRotationBehaviorFactory_init(this);
    return this;
}


GDAnimationBehaviorBaseFactory* GDRotationBehaviorFactory_getInstance(void) {
    GDRotationBehaviorFactory_staticInit();
        return (GDRotationBehaviorFactory_staticInit(), GDRotationBehaviorFactory_instance);
}


GDAnimationBehaviorBase* GDRotationBehaviorFactory_create(GDRotationBehaviorFactory* this) {
        return GDRotationBehavior_new();
}

