// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDSoftJoystickAnimationBehaviorBaseFactory.h"
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.h"
#endif
#if __has_include("org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h")
#include "org/allbinary/game/layer/GDSoftJoystickAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAnimationBehaviorBase.h")
#include "org/allbinary/game/layer/GDAnimationBehaviorBase.h"
#endif


static GDSoftJoystickAnimationBehaviorBaseFactory* GDSoftJoystickAnimationBehaviorBaseFactory_instance;
JAVA_REFS_OF(GDSoftJoystickAnimationBehaviorBaseFactory, &GDAnimationBehaviorBaseFactory_refs, -1);




static void GDSoftJoystickAnimationBehaviorBaseFactory_staticInitBody(void) {
    GDAnimationBehaviorBaseFactory_staticInit();
    J_S(J_SET(GDSoftJoystickAnimationBehaviorBaseFactory_instance, J_X(GDSoftJoystickAnimationBehaviorBaseFactory_new())));
}

void GDSoftJoystickAnimationBehaviorBaseFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory", GDSoftJoystickAnimationBehaviorBaseFactory_staticInitBody);
}

void GDSoftJoystickAnimationBehaviorBaseFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSoftJoystickAnimationBehaviorBaseFactory", "GDAnimationBehaviorBaseFactory");
    java_register_class_name("GDSoftJoystickAnimationBehaviorBaseFactory", "org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory");
    java_register_method("GDSoftJoystickAnimationBehaviorBaseFactory", "<new>", (void*) GDSoftJoystickAnimationBehaviorBaseFactory_new);
    java_register_method("GDSoftJoystickAnimationBehaviorBaseFactory", "create", (void*) GDSoftJoystickAnimationBehaviorBaseFactory_create);
    java_register_method("GDSoftJoystickAnimationBehaviorBaseFactory", "create()", (void*) GDSoftJoystickAnimationBehaviorBaseFactory_create);
    java_register_method("GDSoftJoystickAnimationBehaviorBaseFactory", "create@1", (void*) GDSoftJoystickAnimationBehaviorBaseFactory_create);
    registered = true;
}

void GDSoftJoystickAnimationBehaviorBaseFactory_init(GDSoftJoystickAnimationBehaviorBaseFactory* this) {
    GDSoftJoystickAnimationBehaviorBaseFactory_register();
    GDSoftJoystickAnimationBehaviorBaseFactory_staticInit();
    GDAnimationBehaviorBaseFactory_init(&this->base);
}

GDSoftJoystickAnimationBehaviorBaseFactory* GDSoftJoystickAnimationBehaviorBaseFactory_new(void) {
    GDSoftJoystickAnimationBehaviorBaseFactory* this = JAVA_NEW(GDSoftJoystickAnimationBehaviorBaseFactory);
    GDSoftJoystickAnimationBehaviorBaseFactory_init(this);
    return this;
}


GDAnimationBehaviorBaseFactory* GDSoftJoystickAnimationBehaviorBaseFactory_getInstance(void) {
    GDSoftJoystickAnimationBehaviorBaseFactory_staticInit();
        return J_X(J_LS(GDSoftJoystickAnimationBehaviorBaseFactory_staticInit(), GDSoftJoystickAnimationBehaviorBaseFactory_instance));
}


GDAnimationBehaviorBase* GDSoftJoystickAnimationBehaviorBaseFactory_create(GDSoftJoystickAnimationBehaviorBaseFactory* this) {
        return J_X(J_X(GDSoftJoystickAnimationBehavior_new()));
}

