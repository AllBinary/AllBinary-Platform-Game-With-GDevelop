// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDSingleAnimationBehaviorFactory.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDSingleAnimationBehavior.h")
#include "org/allbinary/game/layer/GDSingleAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif


static GDSingleAnimationBehaviorFactory* GDSingleAnimationBehaviorFactory_instance;



void GDSingleAnimationBehaviorFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDSingleAnimationBehaviorFactory_instance = GDSingleAnimationBehaviorFactory_new();
}

void GDSingleAnimationBehaviorFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSingleAnimationBehaviorFactory", "GDAnimationBehaviorBaseFactory");
    java_register_method("GDSingleAnimationBehaviorFactory", "<new>", (void*) GDSingleAnimationBehaviorFactory_new);
    java_register_method("GDSingleAnimationBehaviorFactory", "create", (void*) GDSingleAnimationBehaviorFactory_create);
    java_register_method("GDSingleAnimationBehaviorFactory", "create()", (void*) GDSingleAnimationBehaviorFactory_create);
    java_register_method("GDSingleAnimationBehaviorFactory", "create@1", (void*) GDSingleAnimationBehaviorFactory_create);
}

void GDSingleAnimationBehaviorFactory_init(GDSingleAnimationBehaviorFactory* this) {
    GDSingleAnimationBehaviorFactory_register();
    GDSingleAnimationBehaviorFactory_staticInit();
    GDAnimationBehaviorBaseFactory_init(&this->base);
}

GDSingleAnimationBehaviorFactory* GDSingleAnimationBehaviorFactory_new(void) {
    GDSingleAnimationBehaviorFactory* this = java_object_alloc(sizeof(GDSingleAnimationBehaviorFactory), "GDSingleAnimationBehaviorFactory");
    GDSingleAnimationBehaviorFactory_init(this);
    return this;
}


GDAnimationBehaviorBaseFactory* GDSingleAnimationBehaviorFactory_getInstance(void) {
    GDSingleAnimationBehaviorFactory_staticInit();
        return (GDSingleAnimationBehaviorFactory_staticInit(), GDSingleAnimationBehaviorFactory_instance);
}


GDAnimationBehaviorBase* GDSingleAnimationBehaviorFactory_create(GDSingleAnimationBehaviorFactory* this) {
        return GDSingleAnimationBehavior_new();
}

