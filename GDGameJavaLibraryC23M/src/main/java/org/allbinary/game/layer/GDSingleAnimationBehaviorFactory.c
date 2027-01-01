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
JAVA_REFS_OF(GDSingleAnimationBehaviorFactory, &GDAnimationBehaviorBaseFactory_refs, -1);




static void GDSingleAnimationBehaviorFactory_staticInitBody(void) {
    GDAnimationBehaviorBaseFactory_staticInit();
    J_S(J_SET(GDSingleAnimationBehaviorFactory_instance, J_X(GDSingleAnimationBehaviorFactory_new())));
}

void GDSingleAnimationBehaviorFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDSingleAnimationBehaviorFactory", GDSingleAnimationBehaviorFactory_staticInitBody);
}

void GDSingleAnimationBehaviorFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSingleAnimationBehaviorFactory", "GDAnimationBehaviorBaseFactory");
    java_register_class_name("GDSingleAnimationBehaviorFactory", "org.allbinary.game.layer.GDSingleAnimationBehaviorFactory");
    java_register_method("GDSingleAnimationBehaviorFactory", "<new>", (void*) GDSingleAnimationBehaviorFactory_new);
    java_register_method("GDSingleAnimationBehaviorFactory", "create", (void*) GDSingleAnimationBehaviorFactory_create);
    java_register_method("GDSingleAnimationBehaviorFactory", "create()", (void*) GDSingleAnimationBehaviorFactory_create);
    java_register_method("GDSingleAnimationBehaviorFactory", "create@1", (void*) GDSingleAnimationBehaviorFactory_create);
    registered = true;
}

void GDSingleAnimationBehaviorFactory_init(GDSingleAnimationBehaviorFactory* this) {
    GDSingleAnimationBehaviorFactory_register();
    GDSingleAnimationBehaviorFactory_staticInit();
    GDAnimationBehaviorBaseFactory_init(&this->base);
}

GDSingleAnimationBehaviorFactory* GDSingleAnimationBehaviorFactory_new(void) {
    GDSingleAnimationBehaviorFactory* this = JAVA_NEW(GDSingleAnimationBehaviorFactory);
    GDSingleAnimationBehaviorFactory_init(this);
    return this;
}


GDAnimationBehaviorBaseFactory* GDSingleAnimationBehaviorFactory_getInstance(void) {
    GDSingleAnimationBehaviorFactory_staticInit();
        return J_X(J_LS(GDSingleAnimationBehaviorFactory_staticInit(), GDSingleAnimationBehaviorFactory_instance));
}


GDAnimationBehaviorBase* GDSingleAnimationBehaviorFactory_create(GDSingleAnimationBehaviorFactory* this) {
        return J_X(J_X(GDSingleAnimationBehavior_new()));
}

