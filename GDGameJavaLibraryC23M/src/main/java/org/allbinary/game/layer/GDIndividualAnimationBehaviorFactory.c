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
JAVA_REFS_OF(GDIndividualAnimationBehaviorFactory, &GDAnimationBehaviorBaseFactory_refs, -1);




static void GDIndividualAnimationBehaviorFactory_staticInitBody(void) {
    GDAnimationBehaviorBaseFactory_staticInit();
    J_S(J_SET(GDIndividualAnimationBehaviorFactory_instance, J_X(GDIndividualAnimationBehaviorFactory_new())));
}

void GDIndividualAnimationBehaviorFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory", GDIndividualAnimationBehaviorFactory_staticInitBody);
}

void GDIndividualAnimationBehaviorFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDIndividualAnimationBehaviorFactory", "GDAnimationBehaviorBaseFactory");
    java_register_class_name("GDIndividualAnimationBehaviorFactory", "org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory");
    java_register_method("GDIndividualAnimationBehaviorFactory", "<new>", (void*) GDIndividualAnimationBehaviorFactory_new);
    java_register_method("GDIndividualAnimationBehaviorFactory", "create", (void*) GDIndividualAnimationBehaviorFactory_create);
    java_register_method("GDIndividualAnimationBehaviorFactory", "create()", (void*) GDIndividualAnimationBehaviorFactory_create);
    java_register_method("GDIndividualAnimationBehaviorFactory", "create@1", (void*) GDIndividualAnimationBehaviorFactory_create);
    registered = true;
}

void GDIndividualAnimationBehaviorFactory_init(GDIndividualAnimationBehaviorFactory* this) {
    GDIndividualAnimationBehaviorFactory_register();
    GDIndividualAnimationBehaviorFactory_staticInit();
    GDAnimationBehaviorBaseFactory_init(&this->base);
}

GDIndividualAnimationBehaviorFactory* GDIndividualAnimationBehaviorFactory_new(void) {
    GDIndividualAnimationBehaviorFactory* this = JAVA_NEW(GDIndividualAnimationBehaviorFactory);
    GDIndividualAnimationBehaviorFactory_init(this);
    return this;
}


GDAnimationBehaviorBaseFactory* GDIndividualAnimationBehaviorFactory_getInstance(void) {
    GDIndividualAnimationBehaviorFactory_staticInit();
        return J_X(J_LS(GDIndividualAnimationBehaviorFactory_staticInit(), GDIndividualAnimationBehaviorFactory_instance));
}


GDAnimationBehaviorBase* GDIndividualAnimationBehaviorFactory_create(GDIndividualAnimationBehaviorFactory* this) {
        return J_X(J_X(GDIndividualAnimationBehavior_new()));
}

