// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif


static GDAnimationBehaviorBaseFactory* GDAnimationBehaviorBaseFactory_instance;
JAVA_REFS_OF(GDAnimationBehaviorBaseFactory, nullptr, -1);




static void GDAnimationBehaviorBaseFactory_staticInitBody(void) {
    J_S(J_SET(GDAnimationBehaviorBaseFactory_instance, J_X(GDAnimationBehaviorBaseFactory_new())));
}

void GDAnimationBehaviorBaseFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDAnimationBehaviorBaseFactory", GDAnimationBehaviorBaseFactory_staticInitBody);
}

void GDAnimationBehaviorBaseFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDAnimationBehaviorBaseFactory", nullptr);
    java_register_class_name("GDAnimationBehaviorBaseFactory", "org.allbinary.game.layer.GDAnimationBehaviorBaseFactory");
    java_register_method("GDAnimationBehaviorBaseFactory", "<new>", (void*) GDAnimationBehaviorBaseFactory_new);
    java_register_method("GDAnimationBehaviorBaseFactory", "create", (void*) GDAnimationBehaviorBaseFactory_create);
    java_register_method("GDAnimationBehaviorBaseFactory", "create()", (void*) GDAnimationBehaviorBaseFactory_create);
    java_register_method("GDAnimationBehaviorBaseFactory", "create@1", (void*) GDAnimationBehaviorBaseFactory_create);
    registered = true;
}

void GDAnimationBehaviorBaseFactory_init(GDAnimationBehaviorBaseFactory* this) {
    GDAnimationBehaviorBaseFactory_register();
    GDAnimationBehaviorBaseFactory_staticInit();
}

GDAnimationBehaviorBaseFactory* GDAnimationBehaviorBaseFactory_new(void) {
    GDAnimationBehaviorBaseFactory* this = JAVA_NEW(GDAnimationBehaviorBaseFactory);
    GDAnimationBehaviorBaseFactory_init(this);
    return this;
}


GDAnimationBehaviorBaseFactory* GDAnimationBehaviorBaseFactory_getInstance(void) {
    GDAnimationBehaviorBaseFactory_staticInit();
        return J_X(J_LS(GDAnimationBehaviorBaseFactory_staticInit(), GDAnimationBehaviorBaseFactory_instance));
}


GDAnimationBehaviorBase* GDAnimationBehaviorBaseFactory_create(GDAnimationBehaviorBaseFactory* this) {
        return J_X(J_X(GDAnimationBehaviorBase_getInstance()));
}

