// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDIndividualAnimationBehaviorFactory.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDIndividualAnimationBehavior.h")
#include "org/allbinary/game/layer/GDIndividualAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif


static GDIndividualAnimationBehaviorFactory* GDIndividualAnimationBehaviorFactory_instance;



void GDIndividualAnimationBehaviorFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDIndividualAnimationBehaviorFactory_instance = GDIndividualAnimationBehaviorFactory_new();
}

void GDIndividualAnimationBehaviorFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDIndividualAnimationBehaviorFactory", "GDAnimationBehaviorBaseFactory");
    java_register_method("GDIndividualAnimationBehaviorFactory", "<new>", (void*) GDIndividualAnimationBehaviorFactory_new);
    java_register_method("GDIndividualAnimationBehaviorFactory", "create", (void*) GDIndividualAnimationBehaviorFactory_create);
    java_register_method("GDIndividualAnimationBehaviorFactory", "create()", (void*) GDIndividualAnimationBehaviorFactory_create);
    java_register_method("GDIndividualAnimationBehaviorFactory", "create@1", (void*) GDIndividualAnimationBehaviorFactory_create);
}

void GDIndividualAnimationBehaviorFactory_init(GDIndividualAnimationBehaviorFactory* this) {
    GDIndividualAnimationBehaviorFactory_register();
    GDIndividualAnimationBehaviorFactory_staticInit();
    GDAnimationBehaviorBaseFactory_init(&this->base);
}

GDIndividualAnimationBehaviorFactory* GDIndividualAnimationBehaviorFactory_new(void) {
    GDIndividualAnimationBehaviorFactory* this = java_object_alloc(sizeof(GDIndividualAnimationBehaviorFactory), "GDIndividualAnimationBehaviorFactory");
    GDIndividualAnimationBehaviorFactory_init(this);
    return this;
}


GDAnimationBehaviorBaseFactory* GDIndividualAnimationBehaviorFactory_getInstance(void) {
    GDIndividualAnimationBehaviorFactory_staticInit();
        return (GDIndividualAnimationBehaviorFactory_staticInit(), GDIndividualAnimationBehaviorFactory_instance);
}


GDAnimationBehaviorBase* GDIndividualAnimationBehaviorFactory_create(GDIndividualAnimationBehaviorFactory* this) {
        return GDIndividualAnimationBehavior_new();
}

