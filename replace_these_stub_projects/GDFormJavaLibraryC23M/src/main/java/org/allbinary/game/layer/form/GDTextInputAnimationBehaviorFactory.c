// Generated Code Do Not Modify
#include "org/allbinary/game/layer/form/GDTextInputAnimationBehaviorFactory.h"
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#if __has_include("org/allbinary/game/layer/form/GDTextInputAnimationBehavior.h")
#include "org/allbinary/game/layer/form/GDTextInputAnimationBehavior.h"
#endif


static GDTextInputAnimationBehaviorFactory* GDTextInputAnimationBehaviorFactory_instance;



void GDTextInputAnimationBehaviorFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDTextInputAnimationBehaviorFactory_instance = GDTextInputAnimationBehaviorFactory_new();
}

void GDTextInputAnimationBehaviorFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDTextInputAnimationBehaviorFactory", "GDAnimationBehaviorBaseFactory");
    java_register_method("GDTextInputAnimationBehaviorFactory", "<new>", (void*) GDTextInputAnimationBehaviorFactory_new);
    java_register_method("GDTextInputAnimationBehaviorFactory", "create", (void*) GDTextInputAnimationBehaviorFactory_create);
    java_register_method("GDTextInputAnimationBehaviorFactory", "create()", (void*) GDTextInputAnimationBehaviorFactory_create);
    java_register_method("GDTextInputAnimationBehaviorFactory", "create@1", (void*) GDTextInputAnimationBehaviorFactory_create);
}

void GDTextInputAnimationBehaviorFactory_init(GDTextInputAnimationBehaviorFactory* this) {
    GDTextInputAnimationBehaviorFactory_register();
    GDTextInputAnimationBehaviorFactory_staticInit();
    GDAnimationBehaviorBaseFactory_init(&this->base);
}

GDTextInputAnimationBehaviorFactory* GDTextInputAnimationBehaviorFactory_new(void) {
    GDTextInputAnimationBehaviorFactory* this = java_object_alloc(sizeof(GDTextInputAnimationBehaviorFactory), "GDTextInputAnimationBehaviorFactory");
    GDTextInputAnimationBehaviorFactory_init(this);
    return this;
}


GDTextInputAnimationBehaviorFactory* GDTextInputAnimationBehaviorFactory_getInstance(void) {
    GDTextInputAnimationBehaviorFactory_staticInit();
        return (GDTextInputAnimationBehaviorFactory_staticInit(), GDTextInputAnimationBehaviorFactory_instance);
}


GDAnimationBehaviorBase* GDTextInputAnimationBehaviorFactory_create(GDTextInputAnimationBehaviorFactory* this) {
        return GDTextInputAnimationBehavior_new();
}

