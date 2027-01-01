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
JAVA_REFS_OF(GDRotationBehaviorFactory, &GDAnimationBehaviorBaseFactory_refs, -1);




static void GDRotationBehaviorFactory_staticInitBody(void) {
    GDAnimationBehaviorBaseFactory_staticInit();
    J_S(J_SET(GDRotationBehaviorFactory_instance, J_X(GDRotationBehaviorFactory_new())));
}

void GDRotationBehaviorFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDRotationBehaviorFactory", GDRotationBehaviorFactory_staticInitBody);
}

void GDRotationBehaviorFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRotationBehaviorFactory", "GDAnimationBehaviorBaseFactory");
    java_register_class_name("GDRotationBehaviorFactory", "org.allbinary.game.layer.GDRotationBehaviorFactory");
    java_register_method("GDRotationBehaviorFactory", "<new>", (void*) GDRotationBehaviorFactory_new);
    java_register_method("GDRotationBehaviorFactory", "create", (void*) GDRotationBehaviorFactory_create);
    java_register_method("GDRotationBehaviorFactory", "create()", (void*) GDRotationBehaviorFactory_create);
    java_register_method("GDRotationBehaviorFactory", "create@1", (void*) GDRotationBehaviorFactory_create);
    registered = true;
}

void GDRotationBehaviorFactory_init(GDRotationBehaviorFactory* this) {
    GDRotationBehaviorFactory_register();
    GDRotationBehaviorFactory_staticInit();
    GDAnimationBehaviorBaseFactory_init(&this->base);
}

GDRotationBehaviorFactory* GDRotationBehaviorFactory_new(void) {
    GDRotationBehaviorFactory* this = JAVA_NEW(GDRotationBehaviorFactory);
    GDRotationBehaviorFactory_init(this);
    return this;
}


GDAnimationBehaviorBaseFactory* GDRotationBehaviorFactory_getInstance(void) {
    GDRotationBehaviorFactory_staticInit();
        return J_X(J_LS(GDRotationBehaviorFactory_staticInit(), GDRotationBehaviorFactory_instance));
}


GDAnimationBehaviorBase* GDRotationBehaviorFactory_create(GDRotationBehaviorFactory* this) {
        return J_X(J_X(GDRotationBehavior_new()));
}

