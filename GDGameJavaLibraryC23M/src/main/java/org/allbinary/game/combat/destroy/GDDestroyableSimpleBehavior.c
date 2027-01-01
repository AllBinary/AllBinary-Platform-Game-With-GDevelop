// Generated Code Do Not Modify
#include "org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.h"
#include "org/allbinary/game/layer/CollidableCompositeLayer.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#if __has_include("org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h")
#include "org/allbinary/game/combat/destroy/DestroyableSimpleBehavior.h"
#endif


JAVA_REFS_OF(GDDestroyableSimpleBehavior, &DestroyableSimpleBehavior_refs, JAVA_FIELD_OFFSET(GDDestroyableSimpleBehavior, logUtil), -1);




static void GDDestroyableSimpleBehavior_staticInitBody(void) {
    DestroyableSimpleBehavior_staticInit();
}

void GDDestroyableSimpleBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior", GDDestroyableSimpleBehavior_staticInitBody);
}

void GDDestroyableSimpleBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDDestroyableSimpleBehavior", "DestroyableSimpleBehavior");
    java_register_class_name("GDDestroyableSimpleBehavior", "org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior");
    java_register_method("GDDestroyableSimpleBehavior", "setDestroyed", (void*) GDDestroyableSimpleBehavior_setDestroyed);
    java_register_method("GDDestroyableSimpleBehavior", "setDestroyed(boolean|)", (void*) GDDestroyableSimpleBehavior_setDestroyed);
    java_register_method("GDDestroyableSimpleBehavior", "setDestroyed@2", (void*) GDDestroyableSimpleBehavior_setDestroyed);
    registered = true;
}

static void GDDestroyableSimpleBehavior_initFields(GDDestroyableSimpleBehavior* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
}


void GDDestroyableSimpleBehavior_init(GDDestroyableSimpleBehavior* this, CollidableCompositeLayer* ownerLayer) {
    GDDestroyableSimpleBehavior_register();
    GDDestroyableSimpleBehavior_staticInit();
        J_S(DestroyableSimpleBehavior_init(&this->base, ownerLayer));
        GDDestroyableSimpleBehavior_initFields(this);
}

GDDestroyableSimpleBehavior* GDDestroyableSimpleBehavior_new(CollidableCompositeLayer* ownerLayer) {
    GDDestroyableSimpleBehavior* this = JAVA_NEW(GDDestroyableSimpleBehavior);
    GDDestroyableSimpleBehavior_init(this, ownerLayer);
    return this;
}


void GDDestroyableSimpleBehavior_setDestroyed(GDDestroyableSimpleBehavior* this, bool destroyed) {
        J_S(DestroyableSimpleBehavior_setDestroyed((&this->base), destroyed));
}

