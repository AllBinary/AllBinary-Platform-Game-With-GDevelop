// Generated Code Do Not Modify
#include "org/allbinary/game/layer/form/GDSliderAnimationBehaviorFactory.h"
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#if __has_include("org/allbinary/game/layer/form/GDSliderAnimationBehavior.h")
#include "org/allbinary/game/layer/form/GDSliderAnimationBehavior.h"
#endif


static GDSliderAnimationBehaviorFactory* GDSliderAnimationBehaviorFactory_instance;



void GDSliderAnimationBehaviorFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDSliderAnimationBehaviorFactory_instance = GDSliderAnimationBehaviorFactory_new();
}

void GDSliderAnimationBehaviorFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSliderAnimationBehaviorFactory", "GDAnimationBehaviorBaseFactory");
    java_register_method("GDSliderAnimationBehaviorFactory", "<new>", (void*) GDSliderAnimationBehaviorFactory_new);
    java_register_method("GDSliderAnimationBehaviorFactory", "create", (void*) GDSliderAnimationBehaviorFactory_create);
    java_register_method("GDSliderAnimationBehaviorFactory", "create()", (void*) GDSliderAnimationBehaviorFactory_create);
    java_register_method("GDSliderAnimationBehaviorFactory", "create@1", (void*) GDSliderAnimationBehaviorFactory_create);
}

void GDSliderAnimationBehaviorFactory_init(GDSliderAnimationBehaviorFactory* this) {
    GDSliderAnimationBehaviorFactory_register();
    GDSliderAnimationBehaviorFactory_staticInit();
    GDAnimationBehaviorBaseFactory_init(&this->base);
}

GDSliderAnimationBehaviorFactory* GDSliderAnimationBehaviorFactory_new(void) {
    GDSliderAnimationBehaviorFactory* this = java_object_alloc(sizeof(GDSliderAnimationBehaviorFactory), "GDSliderAnimationBehaviorFactory");
    GDSliderAnimationBehaviorFactory_init(this);
    return this;
}


GDSliderAnimationBehaviorFactory* GDSliderAnimationBehaviorFactory_getInstance(void) {
    GDSliderAnimationBehaviorFactory_staticInit();
        return (GDSliderAnimationBehaviorFactory_staticInit(), GDSliderAnimationBehaviorFactory_instance);
}


GDAnimationBehaviorBase* GDSliderAnimationBehaviorFactory_create(GDSliderAnimationBehaviorFactory* this) {
        return GDSliderAnimationBehavior_new();
}

