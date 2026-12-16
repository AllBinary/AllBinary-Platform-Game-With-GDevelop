// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif


static GDAnimationBehaviorBaseFactory* GDAnimationBehaviorBaseFactory_instance;



void GDAnimationBehaviorBaseFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDAnimationBehaviorBaseFactory_instance = GDAnimationBehaviorBaseFactory_new();
}

void GDAnimationBehaviorBaseFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDAnimationBehaviorBaseFactory", nullptr);
    java_register_method("GDAnimationBehaviorBaseFactory", "<new>", (void*) GDAnimationBehaviorBaseFactory_new);
    java_register_method("GDAnimationBehaviorBaseFactory", "create", (void*) GDAnimationBehaviorBaseFactory_create);
    java_register_method("GDAnimationBehaviorBaseFactory", "create()", (void*) GDAnimationBehaviorBaseFactory_create);
    java_register_method("GDAnimationBehaviorBaseFactory", "create@1", (void*) GDAnimationBehaviorBaseFactory_create);
}

void GDAnimationBehaviorBaseFactory_init(GDAnimationBehaviorBaseFactory* this) {
    GDAnimationBehaviorBaseFactory_register();
    GDAnimationBehaviorBaseFactory_staticInit();
}

GDAnimationBehaviorBaseFactory* GDAnimationBehaviorBaseFactory_new(void) {
    GDAnimationBehaviorBaseFactory* this = java_object_alloc(sizeof(GDAnimationBehaviorBaseFactory), "GDAnimationBehaviorBaseFactory");
    GDAnimationBehaviorBaseFactory_init(this);
    return this;
}


GDAnimationBehaviorBaseFactory* GDAnimationBehaviorBaseFactory_getInstance(void) {
    GDAnimationBehaviorBaseFactory_staticInit();
        return (GDAnimationBehaviorBaseFactory_staticInit(), GDAnimationBehaviorBaseFactory_instance);
}


GDAnimationBehaviorBase* GDAnimationBehaviorBaseFactory_create(GDAnimationBehaviorBaseFactory* this) {
        return GDAnimationBehaviorBase_getInstance();
}

